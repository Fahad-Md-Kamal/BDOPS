from rest_framework import generics
from django.contrib.auth import get_user_model

from .serializers import (AssignmentListSerializer,
                          TasksAdminSerializer,
                          TasksStaffSerializer)
from .models import Assignment, Task

User = get_user_model()


class AssgnmentListApiView(generics.ListAPIView):
    queryset = Assignment.objects.all()
    serializer_class = AssignmentListSerializer


class AssgnmentDetailApiView(generics.RetrieveUpdateDestroyAPIView):
    queryset = Assignment.objects.all()
    serializer_class = AssignmentListSerializer


class TaskCreateView(generics.ListCreateAPIView):
    queryset = Task.objects.all()
    serializer_class = TasksAdminSerializer

    def perform_create(self, serializer):
        serializer.save(created_by=self.request.user)


class TaskDetailView(generics.RetrieveUpdateDestroyAPIView):
    queryset = Task.objects.all()

    def get_serializer_class(self):
        if self.request.user.is_authority:
            return TasksAdminSerializer
        return TasksStaffSerializer
