; ModuleID = 'examples/n_m_sum//ref.c'
source_filename = "examples/n_m_sum//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize readnone uwtable
define dso_local i32 @n_m_sum(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 {
  %3 = call i32 @llvm.smax.i32(i32 %1, i32 %0)
  %4 = sub i32 %3, %0
  %5 = xor i32 %0, -1
  %6 = add i32 %3, %5
  %7 = zext i32 %6 to i33
  %8 = zext i32 %4 to i33
  %9 = mul i33 %7, %8
  %10 = lshr i33 %9, 1
  %11 = trunc i33 %10 to i32
  %12 = mul i32 %4, %0
  %13 = add i32 %12, %11
  ret i32 %13
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare i32 @llvm.smax.i32(i32, i32) #1


!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{!"Ubuntu clang version 14.0.0-1ubuntu1.1"}
