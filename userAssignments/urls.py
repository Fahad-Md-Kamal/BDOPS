from django.urls import path
from userAssignments import views


urlpatterns = [
    path(
        'list',
        views.AssgnmentListApiView.as_view(),
        name='assignment-list'
    ),
    path(
        '<int:pk>/',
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
