const state = {
  binaries: [],
  activeBinary: null,
  functions: [],
  selected: new Set(),
  assemblyCache: new Map(),
  pseudocodeCache: new Map(),
  activeAssemblyEntry: null,
  assemblyRequest: 0,
  results: [],
  activeResult: 0,
  activeJobId: null,
  jobRunning: false,
  configDrafts: new Map(),
  pollTimer: null,
};

const $ = (id) => document.getElementById(id);
const escapeHtml = (text = "") => String(text)
  .replaceAll("&", "&amp;").replaceAll("<", "&lt;")
  .replaceAll(">", "&gt;").replaceAll('"', "&quot;");

function toast(message, error = false) {
  const el = $("toast");
  el.textContent = message;
  el.className = `toast show${error ? " error" : ""}`;
  clearTimeout(el.timer);
  el.timer = setTimeout(() => el.className = "toast", 3600);
}

async function api(url, options = {}) {
  const response = await fetch(url, options);
  const data = await response.json().catch(() => ({}));
  if (!response.ok) {
    const error = new Error(data.error || `HTTP ${response.status}`);
    error.data = data;
    error.status = response.status;
    throw error;
  }
  return data;
}

function formatBytes(bytes) {
  if (bytes < 1024) return `${bytes} B`;
  if (bytes < 1024 ** 2) return `${(bytes / 1024).toFixed(1)} KB`;
  return `${(bytes / 1024 ** 2).toFixed(1)} MB`;
}

async function checkHealth() {
  try {
    const data = await api("/api/health");
    $("health").className = `health ${data.ghidra ? "ok" : "bad"}`;
    $("health").lastElementChild.textContent = data.ghidra ? "Ghidra ready" : "Ghidra missing";
    $("server").value = data.default_server;
    $("modelName").value = data.default_model;
    $("compiler").value = data.default_compiler;
    $("compilerFlags").value = data.default_flags;
    $("configurationMode").value =
      data.default_configuration_mode === "known" ? "known" : "unknown";
    updateConfigurationControls();
  } catch (error) {
    $("health").className = "health bad";
    $("health").lastElementChild.textContent = "Backend offline";
  }
}

function mergeBinaries(items) {
  for (const item of items) {
    const index = state.binaries.findIndex((x) => x.id === item.id);
    if (index >= 0) state.binaries[index] = item;
    else state.binaries.push(item);
  }
  renderBinaries();
  if (!state.activeBinary && items.length) selectBinary(items[0].id);
}

function renderBinaries() {
  $("binaryCount").textContent = state.binaries.length;
  if (!state.binaries.length) {
    $("binaryList").innerHTML = '<div class="empty-list">No targets loaded</div>';
    return;
  }
  $("binaryList").innerHTML = state.binaries.map((item) => `
    <div class="binary-item ${state.activeBinary?.id === item.id ? "active" : ""}" data-id="${item.id}">
      <span class="binary-cube">◆</span>
      <span><b title="${escapeHtml(item.display_path)}">${escapeHtml(item.name)}</b><small>${escapeHtml(item.display_path)}</small></span>
      <span class="binary-size">${formatBytes(item.size)}</span>
    </div>`).join("");
  document.querySelectorAll(".binary-item").forEach((el) => {
    el.addEventListener("click", () => selectBinary(el.dataset.id));
  });
}

async function selectBinary(id) {
  if (state.jobRunning) {
    if (state.activeBinary?.id !== id) {
      toast("Cancel the current decompilation before switching binaries", true);
    }
    return;
  }
  state.activeBinary = state.binaries.find((x) => x.id === id);
  state.functions = [];
  state.selected.clear();
  state.results = [];
  state.configDrafts.clear();
  state.activeJobId = null;
  state.activeAssemblyEntry = null;
  state.assemblyRequest += 1;
  renderAssemblyPlaceholder();
  renderResultOptions();
  $("codeOutput").value = "";
  updateCodeHighlight("");
  renderCodeLineNumbers("");
  $("codeMetric").textContent = "—";
  renderBinaries();
  renderFunctions();
  setStatus("Ghidra is analyzing the binary and discovering function boundaries…", 0, true, "ANALYZE");
  $("functionHint").textContent = "Ghidra analysis running";
  try {
    const data = await api(`/api/binaries/${id}/functions`);
    state.functions = data.functions;
    state.activeBinary = {...state.activeBinary, ...data.binary};
    $("functionHint").textContent = `${state.functions.length} functions by Ghidra`;
    renderFunctions();
    renderBinaries();
    setStatus(`Discovered ${state.functions.length} Ghidra functions`, 0, false, "READY");
  } catch (error) {
    $("functionHint").textContent = "function discovery failed";
    renderFunctions(error.message);
    setStatus(error.message, 0, false, "ERROR");
    toast(error.message, true);
  }
}

function filteredFunctions() {
  const query = $("functionSearch").value.trim().toLowerCase();
  const functions = (query ? state.functions.filter((fn) =>
    fn.name.toLowerCase().includes(query) || fn.entry_hex.toLowerCase().includes(query)
  ) : [...state.functions]);
  const mode = $("functionSort").value;
  functions.sort((left, right) => {
    if (mode === "name") {
      return left.name.localeCompare(right.name) || left.entry - right.entry;
    }
    if (mode === "size-desc") {
      return right.size - left.size || left.entry - right.entry;
    }
    if (mode === "size-asc") {
      return left.size - right.size || left.entry - right.entry;
    }
    return left.entry - right.entry || left.name.localeCompare(right.name);
  });
  return functions;
}

function renderFunctions(error = "") {
  const functions = filteredFunctions();
  $("visibleCount").textContent = functions.length;
  $("selectedCount").textContent = `${state.selected.size} selected`;
  $("selectAll").checked = functions.length > 0 && functions.every((fn) => state.selected.has(fn.entry));
  $("runButton").disabled = state.selected.size === 0 || state.jobRunning;
  $("runCaption").textContent = state.jobRunning
    ? "Decompilation in progress"
    : state.selected.size
      ? `${state.selected.size} functions ready`
      : "Select a function";
  if (error) {
    $("functionList").innerHTML = `<div class="empty-list tall">${escapeHtml(error)}</div>`;
    return;
  }
  if (!functions.length) {
    $("functionList").innerHTML = '<div class="empty-list tall">Ghidra functions will appear here</div>';
    return;
  }
  $("functionList").innerHTML = functions.map((fn) => `
    <label class="function-item ${state.selected.has(fn.entry) ? "selected" : ""} ${state.activeAssemblyEntry === fn.entry ? "previewing" : ""}">
      <input type="checkbox" data-entry="${fn.entry}" ${state.selected.has(fn.entry) ? "checked" : ""}>
      <span class="function-main">
        <span class="function-name">${escapeHtml(fn.name)}${fn.is_thunk ? '<i class="thunk">THUNK</i>' : ""}</span>
        <span class="function-meta">${fn.entry_hex} · ${fn.size} bytes · ${fn.range_count} range${fn.range_count > 1 ? "s" : ""}</span>
      </span>
      <code>${fn.size}B</code>
    </label>`).join("");
  document.querySelectorAll(".function-item input").forEach((input) => {
    input.addEventListener("change", () => {
      const entry = Number(input.dataset.entry);
      input.checked ? state.selected.add(entry) : state.selected.delete(entry);
      if (input.checked) {
        showFunctionView(entry);
      } else if (state.activeAssemblyEntry === entry) {
        const fallback = [...state.selected].at(-1);
        fallback == null ? renderAssemblyPlaceholder() : showFunctionView(fallback);
      }
      renderFunctions();
    });
  });
}

function assemblyCacheKey(entry) {
  return `${state.activeBinary?.id || ""}:${entry}`;
}

function pseudocodeCacheKey(entry) {
  return `${state.activeBinary?.id || ""}:${entry}`;
}

function showFunctionView(entry) {
  if ($("rightViewMode").value === "ghidra") {
    showGhidraPseudocode(entry);
  } else {
    showAssembly(entry);
  }
}

function setDiffLegendVisible(visible) {
  document.querySelectorAll(".diff-legend > span").forEach((item) => {
    item.hidden = !visible;
  });
}

function renderAssemblyPlaceholder() {
  state.activeAssemblyEntry = null;
  setDiffLegendVisible(false);
  $("assemblyLineCount").textContent = "0 LINES";
  $("currentFunction").textContent = "NO FUNCTION SELECTED";
  $("assemblyKicker").textContent = "SELECTED ASSEMBLY";
  $("assemblyTitle").textContent = "Target assembly";
  $("diffHead").className = "diff-head assembly-head";
  $("targetHead").textContent = "Select a function to inspect its assembly";
  $("recompiledHead").textContent = "";
  $("diffOutput").innerHTML = `
    <div class="diff-placeholder">
      <div class="diff-glyph">⌁</div>
      <b>Select a function</b>
      <span>Its target assembly will appear here immediately</span>
    </div>`;
}

function renderAssembly(fn, assembly) {
  state.activeAssemblyEntry = fn.entry;
  setDiffLegendVisible(false);
  const lineCount = assembly ? assembly.split("\n").length : 0;
  $("assemblyLineCount").textContent = `${lineCount} ${lineCount === 1 ? "LINE" : "LINES"}`;
  $("currentFunction").textContent = `${fn.name} · ${fn.entry_hex}`;
  $("assemblyKicker").textContent = "SELECTED ASSEMBLY";
  $("assemblyTitle").textContent = "Target assembly";
  $("diffHead").className = "diff-head assembly-head";
  $("targetHead").textContent = `${fn.name} · ${fn.entry_hex}`;
  $("recompiledHead").textContent = "";
  $("diffOutput").innerHTML = `
    <div class="assembly-output">${assembly.split("\n").map((line, index) => `
      <div class="assembly-line">
        <span>${index + 1}</span><code>${escapeHtml(line)}</code>
      </div>`).join("")}</div>`;
  renderFunctions();
}

async function showAssembly(entry) {
  if (!state.activeBinary) return;
  const binaryId = state.activeBinary.id;
  const fn = state.functions.find((item) => item.entry === entry);
  if (!fn) return;

  state.activeAssemblyEntry = entry;
  setDiffLegendVisible(false);
  const requestId = ++state.assemblyRequest;
  $("assemblyLineCount").textContent = "… LINES";
  $("currentFunction").textContent = `${fn.name} · ${fn.entry_hex}`;
  $("assemblyKicker").textContent = "SELECTED ASSEMBLY";
  $("assemblyTitle").textContent = "Extracting assembly…";
  $("diffHead").className = "diff-head assembly-head";
  $("targetHead").textContent = `${fn.name} · ${fn.entry_hex}`;
  $("recompiledHead").textContent = "";
  $("diffOutput").innerHTML = '<div class="diff-placeholder"><div class="loader"></div><b>Extracting assembly</b><span>Using the function boundaries discovered by Ghidra</span></div>';
  renderFunctions();

  const key = assemblyCacheKey(entry);
  try {
    let assembly = state.assemblyCache.get(key);
    if (assembly == null) {
      const data = await api(`/api/binaries/${binaryId}/functions/${entry}/assembly`);
      assembly = data.assembly;
      state.assemblyCache.set(key, assembly);
    }
    if (requestId !== state.assemblyRequest || state.activeBinary?.id !== binaryId) return;
    renderAssembly(fn, assembly);
  } catch (error) {
    if (requestId !== state.assemblyRequest) return;
    $("assemblyTitle").textContent = "Assembly extraction failed";
    $("diffOutput").innerHTML = `<div class="diff-placeholder error-state"><div class="diff-glyph">!</div><b>Assembly extraction failed</b><span>${escapeHtml(error.message)}</span></div>`;
    toast(error.message, true);
  }
}

function renderGhidraPseudocode(fn, pseudocode) {
  state.activeAssemblyEntry = fn.entry;
  setDiffLegendVisible(false);
  const lines = pseudocode ? pseudocode.split("\n") : [];
  $("assemblyLineCount").textContent = `${lines.length} ${lines.length === 1 ? "LINE" : "LINES"}`;
  $("currentFunction").textContent = `${fn.name} · ${fn.entry_hex}`;
  $("assemblyKicker").textContent = "GHIDRA DECOMPILER";
  $("assemblyTitle").textContent = "Pseudocode";
  $("diffHead").className = "diff-head assembly-head";
  $("targetHead").textContent = `${fn.name} · ${fn.entry_hex}`;
  $("recompiledHead").textContent = "";
  $("diffOutput").innerHTML = `<div class="pseudocode-output">${lines.map((line, index) => `
    <div class="pseudocode-line">
      <span>${index + 1}</span><code>${escapeHtml(line)}</code>
    </div>`).join("")}</div>`;
  renderFunctions();
}

async function showGhidraPseudocode(entry) {
  if (!state.activeBinary) return;
  const binaryId = state.activeBinary.id;
  const fn = state.functions.find((item) => item.entry === entry);
  if (!fn) return;

  state.activeAssemblyEntry = entry;
  setDiffLegendVisible(false);
  const requestId = ++state.assemblyRequest;
  $("assemblyLineCount").textContent = "… LINES";
  $("currentFunction").textContent = `${fn.name} · ${fn.entry_hex}`;
  $("assemblyKicker").textContent = "GHIDRA DECOMPILER";
  $("assemblyTitle").textContent = "Decompiling…";
  $("diffHead").className = "diff-head assembly-head";
  $("targetHead").textContent = `${fn.name} · ${fn.entry_hex}`;
  $("recompiledHead").textContent = "";
  $("diffOutput").innerHTML = '<div class="diff-placeholder"><div class="loader"></div><b>Generating Ghidra pseudocode</b><span>The first request for a function may take a moment</span></div>';
  renderFunctions();

  const key = pseudocodeCacheKey(entry);
  try {
    let pseudocode = state.pseudocodeCache.get(key);
    if (pseudocode == null) {
      const data = await api(`/api/binaries/${binaryId}/functions/${entry}/pseudocode`);
      pseudocode = data.pseudocode;
      state.pseudocodeCache.set(key, pseudocode);
    }
    if (
      requestId !== state.assemblyRequest
      || state.activeBinary?.id !== binaryId
      || $("rightViewMode").value !== "ghidra"
    ) return;
    renderGhidraPseudocode(fn, pseudocode);
  } catch (error) {
    if (requestId !== state.assemblyRequest) return;
    $("assemblyTitle").textContent = "Ghidra decompilation failed";
    $("diffOutput").innerHTML = `<div class="diff-placeholder error-state"><div class="diff-glyph">!</div><b>Pseudocode generation failed</b><span>${escapeHtml(error.message)}</span></div>`;
    toast(error.message, true);
  }
}

async function uploadFiles(fileList) {
  if (!fileList?.length) return;
  const form = new FormData();
  [...fileList].forEach((file) => {
    form.append("files", file, file.webkitRelativePath || file.name);
  });
  setStatus(`Loading ${fileList.length} files…`, 0, true, "UPLOAD");
  try {
    const data = await api("/api/binaries/upload", {method: "POST", body: form});
    mergeBinaries(data.binaries);
    toast(`Loaded ${data.binaries.length} ELF binaries`);
  } catch (error) {
    setStatus(error.message, 0, false, "ERROR");
    toast(error.message, true);
  }
}

async function loadLocalPath() {
  const path = $("localPath").value.trim();
  if (!path) return toast("Enter a local path", true);
  setStatus("Scanning the local path…", 0, true, "SCAN");
  try {
    const data = await api("/api/binaries/path", {
      method: "POST", headers: {"Content-Type": "application/json"}, body: JSON.stringify({path})
    });
    mergeBinaries(data.binaries);
    toast(`Found ${data.binaries.length} ELF binaries`);
  } catch (error) {
    setStatus(error.message, 0, false, "ERROR");
    toast(error.message, true);
  }
}

function setStatus(text, progress = 0, running = false, label = "") {
  $("statusText").textContent = text;
  $("progressBar").style.width = `${progress}%`;
  $("progressText").textContent = label || (progress ? `${progress}%` : "READY");
  $("statusStrip").classList.toggle("running", running);
}

function setJobRunning(running) {
  state.jobRunning = running;
  $("cancelJob").hidden = !running;
  $("cancelJob").disabled = false;
  $("cancelJob").textContent = "■ Cancel";
  $("statusStrip").classList.toggle("cancellable", running);
  renderFunctions();
}

function updateConfigurationControls() {
  const unknown = $("configurationMode").value === "unknown";
  $("compiler").disabled = unknown;
  $("compilerFlags").disabled = unknown;
  $("compiler").title = unknown ? "In Unknown configuration mode, the model infers this value automatically" : "";
  $("compilerFlags").title = unknown ? "In Unknown configuration mode, the model infers this value automatically" : "";
}

async function runDecompile() {
  if (!state.activeBinary || !state.selected.size) return;
  $("runButton").disabled = true;
  const payload = {
    binary_id: state.activeBinary.id,
    entries: [...state.selected],
    configuration_mode: $("configurationMode").value,
    server: $("server").value,
    model_name: $("modelName").value,
    compiler: $("compiler").value,
    compiler_flags: $("compilerFlags").value,
    n_gpus: Number($("nGpus").value),
    init_repeat: Number($("initRepeat").value),
    init_rounds: Number($("initRounds").value),
    repair_repeat: 1,
    repair_rounds: Number($("repairRounds").value),
    topk: 5,
    temperature: 0.8,
  };
  try {
    const job = await api("/api/jobs", {
      method: "POST", headers: {"Content-Type": "application/json"}, body: JSON.stringify(payload)
    });
    state.activeJobId = job.id;
    setJobRunning(true);
    setStatus(job.message, job.progress, true, "QUEUED");
    pollJob(job.id);
  } catch (error) {
    $("runButton").disabled = false;
    setJobRunning(false);
    setStatus(error.message, 0, false, "ERROR");
    toast(error.message, true);
  }
}

async function pollJob(id) {
  clearTimeout(state.pollTimer);
  try {
    const job = await api(`/api/jobs/${id}`);
    const active = job.status === "queued" || job.status === "running";
    setStatus(job.message, job.progress, active, active ? `${job.progress}%` : job.status.toUpperCase());
    if (job.status === "completed") {
      state.results = job.results;
      state.activeResult = 0;
      state.configDrafts.clear();
      renderResultOptions();
      renderResult();
      $("runButton").disabled = false;
      setJobRunning(false);
      toast(job.skipped?.length ? `Completed with ${job.skipped.length} functions skipped` : job.message);
      return;
    }
    if (job.status === "failed") {
      $("runButton").disabled = false;
      setJobRunning(false);
      toast(job.error || "Decompilation failed", true);
      return;
    }
    if (job.status === "cancelled") {
      $("runButton").disabled = false;
      setJobRunning(false);
      setStatus(job.message || "Decompilation cancelled", job.progress, false, "CANCELLED");
      toast(job.message || "Decompilation cancelled");
      return;
    }
    state.pollTimer = setTimeout(() => pollJob(id), 1200);
  } catch (error) {
    $("runButton").disabled = false;
    setJobRunning(false);
    setStatus(error.message, 0, false, "ERROR");
    toast(error.message, true);
  }
}

function renderResultOptions() {
  const select = $("resultSelect");
  select.disabled = !state.results.length;
  select.innerHTML = state.results.map((item, index) =>
    `<option value="${index}">${escapeHtml(item.name)} · ${item.entry_hex}</option>`
  ).join("");
  $("copyCode").disabled = !state.results.length;
  $("recompileCode").disabled = !state.results.length;
}

function highlightC(code) {
  let html = escapeHtml(code);
  const protectedTokens = [];
  html = html.replace(/(&quot;(?:\\.|(?!(?:&quot;)).)*&quot;|'(?:\\.|[^'])*'|\/\*[\s\S]*?\*\/|\/\/[^\n]*)/g, (m) => {
    const kind = m.startsWith("/") ? "tok-comment" : "tok-string";
    protectedTokens.push(`<span class="${kind}">${m}</span>`);
    return String.fromCharCode(0xE100 + protectedTokens.length - 1);
  });
  html = html.replace(/\b(void|char|short|int|long|float|double|signed|unsigned|size_t|struct|enum|const)\b/g, '<span class="tok-type">$1</span>');
  html = html.replace(/\b(if|else|for|while|do|switch|case|break|continue|goto|return|static|sizeof|default)\b/g, '<span class="tok-keyword">$1</span>');
  html = html.replace(/\b(0x[\da-fA-F]+|\d+(?:\.\d+)?)\b/g, '<span class="tok-number">$1</span>');
  html = html.replace(/\b(func\d+)(?=\s*\()/g, '<span class="tok-fn">$1</span>');
  return html.replace(/[\uE100-\uF8FF]/g, (marker) =>
    protectedTokens[marker.charCodeAt(0) - 0xE100]
  );
}

function parseResultConfiguration(configText) {
  const prefix = "// Config: ";
  if (!configText?.startsWith(prefix)) return null;
  const separator = " || ";
  const body = configText.slice(prefix.length);
  const index = body.indexOf(separator);
  if (index < 0) return null;
  return {
    compiler: body.slice(0, index).trim(),
    flags: body.slice(index + separator.length).trim(),
  };
}

function loadResultConfiguration(item) {
  const config = state.configDrafts.get(item.id)
    || parseResultConfiguration(item.config);
  if (!config?.compiler) return;
  $("compiler").value = config.compiler;
  $("compilerFlags").value = config.flags;
  updateConfigurationControls();
}

function saveCurrentConfigurationDraft() {
  const item = state.results[state.activeResult];
  if (!item) return;
  state.configDrafts.set(item.id, {
    compiler: $("compiler").value.trim(),
    flags: $("compilerFlags").value.trim(),
  });
}

function renderResult() {
  const item = state.results[state.activeResult];
  if (!item) return;
  hideCompileError();
  loadResultConfiguration(item);
  state.activeAssemblyEntry = item.entry;
  const code = item.draft_code ?? item.code ?? "";
  $("codeOutput").value = code;
  renderCodeLineNumbers(code);
  updateCodeHighlight(code);
  $("recompileCode").disabled = false;
  $("recompileCode").textContent = "Recompile & Compare";
  $("codeMetric").textContent = item.distance == null ? "NO CANDIDATE" : `DIST ${item.distance.toFixed(4)}`;
  $("codeMetric").classList.toggle("solved", item.solved);
  if ($("rightViewMode").value === "ghidra") {
    showGhidraPseudocode(item.entry);
  } else {
    renderUnifiedDiff(item);
  }
}

function renderUnifiedDiff(item) {
  state.activeAssemblyEntry = item.entry;
  setDiffLegendVisible(true);
  $("currentFunction").textContent = `${item.name} · ${item.entry_hex}`;
  $("assemblyKicker").textContent = "ASSEMBLY DIFFERENCE";
  $("assemblyTitle").textContent = "Target vs Recompiled";
  $("diffHead").className = "diff-head assembly-head";
  $("targetHead").textContent = "Unified diff · + Target / - Recompiled";
  $("recompiledHead").textContent = "";
  const targetLines = item.target_asm ? item.target_asm.split("\n").length : 0;
  const predictedLines = item.predicted_asm ? item.predicted_asm.split("\n").length : 0;
  $("assemblyLineCount").textContent = predictedLines
    ? `${targetLines} / ${predictedLines} LINES`
    : `${targetLines} ${targetLines === 1 ? "LINE" : "LINES"}`;
  if (!item.unified_rows?.length) {
    if (item.predicted_asm != null && item.distance != null) {
      $("diffOutput").innerHTML = '<div class="diff-placeholder"><div class="diff-glyph">✓</div><b>Assembly matches exactly</b><span>There are no differences between the target and recompiled candidate</span></div>';
      return;
    }
    $("diffOutput").innerHTML = '<div class="diff-placeholder"><div class="diff-glyph">∅</div><b>Candidate compilation failed</b><span>No recompiled assembly is available for comparison</span></div>';
    return;
  }
  $("diffOutput").innerHTML = `<div class="unified-diff">${item.unified_rows.map((row) =>
    `<div class="unified-line ${row.kind}">${escapeHtml(row.text)}</div>`
  ).join("")}</div>`;
}

function renderCodeLineNumbers(code) {
  const count = Math.max(1, String(code).split("\n").length);
  $("codeLines").innerHTML = Array.from(
    {length: count},
    (_, index) => `<span>${index + 1}</span>`,
  ).join("");
}

function updateCodeHighlight(code = $("codeOutput").value) {
  const highlighted = highlightC(code);
  $("codeHighlight").querySelector("code").innerHTML =
    highlighted + (String(code).endsWith("\n") ? " " : "");
}

async function cancelDecompile() {
  if (!state.activeJobId || !state.jobRunning) return;
  const button = $("cancelJob");
  button.disabled = true;
  button.textContent = "Cancelling…";
  try {
    const job = await api(`/api/jobs/${state.activeJobId}/cancel`, {
      method: "POST",
    });
    clearTimeout(state.pollTimer);
    setJobRunning(false);
    $("runButton").disabled = false;
    setStatus(job.message, job.progress, false, "CANCELLED");
    toast(job.message);
  } catch (error) {
    button.disabled = false;
    button.textContent = "■ Cancel";
    toast(error.message, true);
  }
}

function hideCompileError() {
  $("compileError").hidden = true;
  $("compileErrorText").textContent = "";
}

function showCompileError(error) {
  const diagnostics = error.data?.diagnostics || {};
  const sections = [];
  if (diagnostics.command) {
    sections.push(`$ ${diagnostics.command}`);
  }
  if (diagnostics.stderr) {
    sections.push(diagnostics.stderr);
  }
  if (diagnostics.stdout) {
    sections.push(`stdout:\n${diagnostics.stdout}`);
  }
  if (!sections.length) {
    sections.push(error.data?.detail || error.message);
  }
  $("compileErrorStage").textContent = diagnostics.stage || "compile";
  $("compileErrorText").textContent = sections.join("\n\n");
  $("compileError").hidden = false;
}

async function recompileEditedCode() {
  const item = state.results[state.activeResult];
  if (!item || !state.activeJobId) return;
  const code = $("codeOutput").value;
  const button = $("recompileCode");
  button.disabled = true;
  button.textContent = "Compiling…";
  setStatus("Recompiling the edited code and calculating the assembly difference…", 0, true, "COMPILE");
  try {
    const updated = await api(`/api/jobs/${state.activeJobId}/recompile`, {
      method: "POST",
      headers: {"Content-Type": "application/json"},
      body: JSON.stringify({
        result_id: item.id,
        code,
        compiler: $("compiler").value.trim(),
        compiler_flags: $("compilerFlags").value.trim(),
      }),
    });
    Object.assign(item, updated);
    delete item.draft_code;
    state.configDrafts.delete(item.id);
    hideCompileError();
    renderResult();
    setStatus(
      `Recompiled ${item.name}; distance ${item.distance.toFixed(4)}`,
      100,
      false,
      "UPDATED",
    );
    toast("The edited code was recompiled and the assembly difference was updated");
  } catch (error) {
    button.disabled = false;
    button.textContent = "Recompile & Compare";
    showCompileError(error);
    setStatus(error.message, 0, false, "ERROR");
    toast(error.message, true);
  }
}

$("pickBinary").addEventListener("click", () => $("binaryInput").click());
$("pickFolder").addEventListener("click", () => $("folderInput").click());
$("binaryInput").addEventListener("change", (e) => uploadFiles(e.target.files));
$("folderInput").addEventListener("change", (e) => uploadFiles(e.target.files));
$("loadPath").addEventListener("click", loadLocalPath);
$("localPath").addEventListener("keydown", (e) => { if (e.key === "Enter") loadLocalPath(); });
$("functionSearch").addEventListener("input", () => renderFunctions());
$("functionSort").addEventListener("change", () => renderFunctions());
$("selectAll").addEventListener("change", (event) => {
  const visible = filteredFunctions();
  visible.forEach((fn) => event.target.checked ? state.selected.add(fn.entry) : state.selected.delete(fn.entry));
  if (event.target.checked && visible.length) showFunctionView(visible[0].entry);
  if (!event.target.checked && !state.selected.size) renderAssemblyPlaceholder();
  renderFunctions();
});
$("runButton").addEventListener("click", runDecompile);
$("cancelJob").addEventListener("click", cancelDecompile);
$("settingsToggle").addEventListener("click", () => $("settingsPanel").classList.toggle("open"));
$("configurationMode").addEventListener("change", updateConfigurationControls);
$("compiler").addEventListener("input", saveCurrentConfigurationDraft);
$("compilerFlags").addEventListener("input", saveCurrentConfigurationDraft);
$("resultSelect").addEventListener("change", (event) => {
  state.activeResult = Number(event.target.value);
  renderResult();
});
$("rightViewMode").addEventListener("change", () => {
  localStorage.setItem("pdec-right-view", $("rightViewMode").value);
  state.assemblyRequest += 1;
  const result = state.results[state.activeResult];
  if (result) {
    if ($("rightViewMode").value === "ghidra") showGhidraPseudocode(result.entry);
    else renderUnifiedDiff(result);
    return;
  }
  const entry = state.activeAssemblyEntry ?? [...state.selected].at(-1);
  entry == null ? renderAssemblyPlaceholder() : showFunctionView(entry);
});
$("recompileCode").addEventListener("click", recompileEditedCode);
$("codeOutput").addEventListener("input", () => {
  const item = state.results[state.activeResult];
  const code = $("codeOutput").value;
  if (item) item.draft_code = code;
  renderCodeLineNumbers(code);
  updateCodeHighlight(code);
  $("recompileCode").disabled = !item;
  $("codeMetric").textContent = "EDITED";
  $("codeMetric").classList.remove("solved");
  hideCompileError();
});
$("codeOutput").addEventListener("scroll", () => {
  $("codeLines").scrollTop = $("codeOutput").scrollTop;
  $("codeHighlight").scrollTop = $("codeOutput").scrollTop;
  $("codeHighlight").scrollLeft = $("codeOutput").scrollLeft;
});
document.querySelector(".code-pane .editor").addEventListener("wheel", (event) => {
  if (event.ctrlKey) return;
  const editor = $("codeOutput");
  const horizontal = event.shiftKey ? event.deltaY : event.deltaX;
  const vertical = event.shiftKey ? 0 : event.deltaY;
  if (!horizontal && !vertical) return;
  editor.scrollLeft += horizontal;
  editor.scrollTop += vertical;
  event.preventDefault();
}, {passive: false});
$("codeOutput").addEventListener("keydown", (event) => {
  if (event.key !== "Tab") return;
  event.preventDefault();
  const editor = event.currentTarget;
  const start = editor.selectionStart;
  const end = editor.selectionEnd;
  editor.setRangeText("    ", start, end, "end");
  editor.dispatchEvent(new Event("input", {bubbles: true}));
});
$("copyCode").addEventListener("click", async () => {
  const code = $("codeOutput").value;
  if (!code) return;
  await navigator.clipboard.writeText(code);
  toast("Code copied");
});
$("closeCompileError").addEventListener("click", hideCompileError);
$("copyCompileError").addEventListener("click", async () => {
  const text = $("compileErrorText").textContent;
  if (!text) return;
  await navigator.clipboard.writeText(text);
  toast("Compiler error copied");
});

function beginResize(handle, onMove) {
  const move = (event) => onMove(event);
  const stop = () => {
    document.removeEventListener("pointermove", move);
    document.removeEventListener("pointerup", stop);
    document.body.classList.remove("resizing");
    handle.classList.remove("active");
  };
  document.body.classList.add("resizing");
  handle.classList.add("active");
  document.addEventListener("pointermove", move);
  document.addEventListener("pointerup", stop);
}

$("sidebarResizer").addEventListener("pointerdown", (event) => {
  event.preventDefault();
  beginResize($("sidebarResizer"), (moveEvent) => {
    const width = Math.max(240, Math.min(520, moveEvent.clientX));
    document.documentElement.style.setProperty("--sidebar-width", `${width}px`);
    localStorage.setItem("pdec-sidebar-width", String(width));
  });
});

$("splitResizer").addEventListener("pointerdown", (event) => {
  event.preventDefault();
  const bounds = $("splitView").getBoundingClientRect();
  beginResize($("splitResizer"), (moveEvent) => {
    const width = Math.max(320, Math.min(bounds.width - 360, moveEvent.clientX - bounds.left));
    document.documentElement.style.setProperty("--code-pane-width", `${width}px`);
    localStorage.setItem("pdec-code-pane-width", String(width));
  });
});

function setSidebarHidden(hidden) {
  document.querySelector(".workspace").classList.toggle("sidebar-hidden", hidden);
  $("sidebarToggle").classList.toggle("active", hidden);
  $("sidebarToggle").title = hidden ? "Show sidebar" : "Hide sidebar";
  $("sidebarToggle").querySelector("b").textContent = hidden ? "Show sidebar" : "Sidebar";
  localStorage.setItem("pdec-sidebar-hidden", hidden ? "1" : "0");
}

function setSectionCollapsed(sectionName, collapsed) {
  const section = document.querySelector(`.${sectionName}`);
  const button = document.querySelector(`[data-collapse="${sectionName}"]`);
  if (!section || !button) return;
  section.classList.toggle("collapsed", collapsed);
  button.setAttribute("aria-expanded", String(!collapsed));
  button.title = `${collapsed ? "Expand" : "Collapse"} ${
    sectionName === "source-section" ? "target loader" : "binaries"
  }`;
  localStorage.setItem(`pdec-collapse-${sectionName}`, collapsed ? "1" : "0");
}

$("sidebarToggle").addEventListener("click", () => {
  setSidebarHidden(!document.querySelector(".workspace").classList.contains("sidebar-hidden"));
});

document.querySelectorAll("[data-collapse]").forEach((button) => {
  button.addEventListener("click", () => {
    const sectionName = button.dataset.collapse;
    const section = document.querySelector(`.${sectionName}`);
    setSectionCollapsed(sectionName, !section.classList.contains("collapsed"));
  });
});

$("sidebarResizer").addEventListener("dblclick", () => {
  document.documentElement.style.removeProperty("--sidebar-width");
  localStorage.removeItem("pdec-sidebar-width");
});

$("splitResizer").addEventListener("dblclick", () => {
  document.documentElement.style.removeProperty("--code-pane-width");
  localStorage.removeItem("pdec-code-pane-width");
});

const savedSidebarWidth = Number(localStorage.getItem("pdec-sidebar-width"));
const savedCodePaneWidth = Number(localStorage.getItem("pdec-code-pane-width"));
if (savedSidebarWidth >= 240 && savedSidebarWidth <= 520) {
  document.documentElement.style.setProperty("--sidebar-width", `${savedSidebarWidth}px`);
}
if (savedCodePaneWidth >= 320) {
  document.documentElement.style.setProperty("--code-pane-width", `${savedCodePaneWidth}px`);
}
$("rightViewMode").value = localStorage.getItem("pdec-right-view") === "ghidra"
  ? "ghidra"
  : "assembly";
setSidebarHidden(localStorage.getItem("pdec-sidebar-hidden") === "1");
setSectionCollapsed(
  "source-section",
  localStorage.getItem("pdec-collapse-source-section") === "1",
);
setSectionCollapsed(
  "binary-section",
  localStorage.getItem("pdec-collapse-binary-section") === "1",
);
updateConfigurationControls();

checkHealth();
