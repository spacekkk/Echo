; ModuleID = 'examples/mem_move//ref.c'
source_filename = "examples/mem_move//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nounwind optsize uwtable
define dso_local void @mem_move(i8* noundef writeonly %0, i8* noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = icmp ult i8* %0, %1
  br i1 %4, label %30, label %5

5:                                                ; preds = %3
  %6 = sext i32 %2 to i64
  %7 = getelementptr inbounds i8, i8* %1, i64 %6
  %8 = icmp ugt i8* %7, %0
  br i1 %8, label %9, label %30

9:                                                ; preds = %5
  %10 = tail call noalias i8* @malloc(i64 noundef %6) #4
  %11 = call i32 @llvm.smax.i32(i32 %2, i32 0)
  %12 = zext i32 %11 to i64
  br label %13

13:                                               ; preds = %16, %9
  %14 = phi i64 [ %20, %16 ], [ 0, %9 ]
  %15 = icmp eq i64 %14, %12
  br i1 %15, label %21, label %16

16:                                               ; preds = %13
  %17 = getelementptr inbounds i8, i8* %1, i64 %14
  %18 = load i8, i8* %17, align 1, !tbaa !5
  %19 = getelementptr inbounds i8, i8* %10, i64 %14
  store i8 %18, i8* %19, align 1, !tbaa !5
  %20 = add nuw nsw i64 %14, 1
  br label %13, !llvm.loop !8

21:                                               ; preds = %13, %25
  %22 = phi i64 [ %29, %25 ], [ 0, %13 ]
  %23 = icmp eq i64 %22, %12
  br i1 %23, label %24, label %25

24:                                               ; preds = %21
  tail call void @free(i8* noundef %10) #4
  br label %41

25:                                               ; preds = %21
  %26 = getelementptr inbounds i8, i8* %10, i64 %22
  %27 = load i8, i8* %26, align 1, !tbaa !5
  %28 = getelementptr inbounds i8, i8* %0, i64 %22
  store i8 %27, i8* %28, align 1, !tbaa !5
  %29 = add nuw nsw i64 %22, 1
  br label %21, !llvm.loop !10

30:                                               ; preds = %5, %3
  %31 = call i32 @llvm.smax.i32(i32 %2, i32 0)
  %32 = zext i32 %31 to i64
  br label %33

33:                                               ; preds = %36, %30
  %34 = phi i64 [ %40, %36 ], [ 0, %30 ]
  %35 = icmp eq i64 %34, %32
  br i1 %35, label %41, label %36

36:                                               ; preds = %33
  %37 = getelementptr inbounds i8, i8* %1, i64 %34
  %38 = load i8, i8* %37, align 1, !tbaa !5
  %39 = getelementptr inbounds i8, i8* %0, i64 %34
  store i8 %38, i8* %39, align 1, !tbaa !5
  %40 = add nuw nsw i64 %34, 1
  br label %33, !llvm.loop !11

41:                                               ; preds = %33, %24
  ret void
}

; Function Attrs: inaccessiblememonly minsize mustprogress nofree nounwind optsize willreturn
declare noalias noundef i8* @malloc(i64 noundef) local_unnamed_addr #1

; Function Attrs: inaccessiblemem_or_argmemonly minsize mustprogress nounwind optsize willreturn
declare void @free(i8* nocapture noundef) local_unnamed_addr #2

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare i32 @llvm.smax.i32(i32, i32) #3


!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{!"Ubuntu clang version 14.0.0-1ubuntu1.1"}
!5 = !{!6, !6, i64 0}
!6 = !{!"omnipotent char", !7, i64 0}
!7 = !{!"Simple C/C++ TBAA"}
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.mustprogress"}
!10 = distinct !{!10, !9}
!11 = distinct !{!11, !9}
