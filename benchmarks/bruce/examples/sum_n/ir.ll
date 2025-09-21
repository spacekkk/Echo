; ModuleID = 'examples/sum_n//ref.c'
source_filename = "examples/sum_n//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize readnone uwtable
define dso_local i32 @sum_n(i32 noundef %0) local_unnamed_addr #0 {
  %2 = call i32 @llvm.smin.i32(i32 %0, i32 0)
  %3 = sub i32 %0, %2
  %4 = xor i32 %2, -1
  %5 = add i32 %4, %0
  %6 = zext i32 %5 to i33
  %7 = zext i32 %3 to i33
  %8 = mul i33 %6, %7
  %9 = lshr i33 %8, 1
  %10 = trunc i33 %9 to i32
  %11 = mul i32 %3, %0
  %12 = sub i32 %11, %10
  ret i32 %12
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
