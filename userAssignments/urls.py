from django.urls import path

from userAssignments import views


urlpatterns = [
    path('', views.AssgnmentListApiView.as_view(), name='assignment-list'),
    path('task/create/', views.CreateTaskView.as_view(), name='task-list')
]
