from django.urls import path, include

from forumApp import views


urlpatterns = [
    path(
        'blog/list/',
        views.BlogListAPIView.as_view(),
        name='blogpost-list'
    ),
    path(
        'blog/write/',
        views.BlogCreateAPIView.as_view(),
        name='write-blog'
    ),
    path(
        'blog/<int:pk>/',
        views.BlogRetrieveUpdateDestroyAPIView.as_view(),
        name='blogpost-detail'
    ),
    path(
        'blog/comment/',
        include('forumApp.commentApp.urls')
    ),
]
