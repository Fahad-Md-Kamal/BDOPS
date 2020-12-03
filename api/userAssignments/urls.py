from django.urls import path
from userAssignments import views


urlpatterns = [
    path(
        'create/',
        views.AssgnmenCreateApiView.as_view(),
        name='assignment-create'
    ),
    path(
        'list/',
        views.AssgnmentListApiView.as_view(),
        name='assignment-list'
    ),
    path(
        'detail/<int:pk>/',
        views.AssgnmentDetailApiView.as_view(),
        name='assignment-detail'
    ),
    path(
        'task/create/',
        views.TaskCreateView.as_view(),
        name='create-task'
    ),
    path(
        'task/<int:pk>/',
        views.TaskDetailView.as_view(),
        name='task-detail'
    ),
]
