from django.urls import path

from . import views

urlpatterns = [
    path(
        '',
        views.MessageListView.as_view(),
        name='message-list'
    ),
]
