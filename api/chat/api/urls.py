from django.urls import path

from . import views

urlpatterns = [
    path(
        '',
        views.MessageListView.as_view(),
        name='message-list'
    ),
    path(
        'conv-list/',
        views.ThreadList.as_view(),
        name='conversation-list'
    ),
    path(
        'conv/<int:pk>/',
        views.ThreadDetail.as_view(),
        name='conversation-detail'
    ),

]
