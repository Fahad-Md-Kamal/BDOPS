from django.urls import path, include

from forumApp import views


urlpatterns = [
    # forum/blog/list/
    path(
        'blog/list/',
        views.BlogListAPIView.as_view(),
        name='blogpost-list'
    ),

    # forum/blog/write/
    path(
        'blog/write/',
        views.BlogCreateAPIView.as_view(),
        name='write-blog'
    ),

    # forum/blog/{id}/
    path(
        'blog/<int:pk>/',
        views.BlogRetrieveUpdateDestroyAPIView.as_view(),
        name='blogpost-detail'
    ),

    # forum/blog/comment/
    path(
        'blog/comment/',
        include('forumApp.commentApp.urls')
    ),
]
