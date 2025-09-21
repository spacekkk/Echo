; ModuleID = 'examples/sum_n_squared//ref.c'
source_filename = "examples/sum_n_squared//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize readnone uwtable
define dso_local i32 @sum_n_squared(i32 noundef %0) local_unnamed_addr #0 {
  %2 = call i32 @llvm.smin.i32(i32 %0, i32 0)
  %3 = sub i32 %0, %2
  %4 = mul i32 %0, -2
  %5 = or i32 %4, 1
  %6 = xor i32 %2, -1
  %7 = add i32 %6, %0
  %8 = zext i32 %7 to i33
  %9 = zext i32 %3 to i33
  %10 = mul i33 %8, %9
  %11 = lshr i33 %10, 1
  %12 = trunc i33 %11 to i32
  %13 = mul i32 %5, %12
  %14 = add i32 %0, -2
  %15 = sub i32 %14, %2
  %16 = zext i32 %15 to i33
  %17 = mul i33 %8, %16
  %18 = mul i33 %17, %9
  %19 = lshr i33 %18, 1
  %20 = trunc i33 %19 to i32
  %21 = mul i32 %20, 1431655766
  %22 = mul i32 %0, %0
  %23 = mul i32 %22, %3
  %24 = add i32 %23, %13
  %25 = add i32 %24, %21
  ret i32 %25
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare i32 @llvm.smin.i32(i32, i32) #1


!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{!"Ubuntu clang version 14.0.0-1ubuntu1.1"}
