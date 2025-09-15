import re
import os

BB_LABEL_RE = re.compile(r'^\.[A-Za-z0-9_]+:$')
def find_bb_labels(text: str):
    labels = []
    for line in text.splitlines():
        line_stripped = line.strip()
        if BB_LABEL_RE.match(line_stripped):
            labels.append(line_stripped[:-1])
    return labels

class BlockFP:
    def __init__(self, asm: str, loc_info: list = None):
        self.bb_labels = set(find_bb_labels(asm))
        if loc_info == None:
            loc_info = [None] * len(asm.split("\n"))
        self.fingerprint, self.locations = self.gen(asm, loc_info)
    
    def used_bb_label(self, line: str):
        line = line.replace("\t", " ").replace(":", "")
        contents = line.split(" ")
        for c in contents:
            if c in self.bb_labels:
                return True
        return False
    
    def gen(self, asm: str, loc_info: list):
        lines = asm.split("\n")
        fp   = []
        locs = []
        for line, loc in zip(lines, loc_info):
            if self.used_bb_label(line):
                fp.append(line)
                locs.append(loc)
                fp.append("\t...")
                locs.append(None)
        return fp, locs





