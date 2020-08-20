from django.urls import path

from forumApp.commentApp import views


urlpatterns = [
    path(
        'create/',
        views.CommentCreateAPIView.as_view(),
        name='comment'
    ),
    path(
        'list/',
        views.CommentListAPIView.as_view(),
        name='comment-list'
    ),
    path(
        'detail/<int:pk>/',
        views.CommentDetailAPIView.as_view(),
        name='comment-detail'
    ),
]
