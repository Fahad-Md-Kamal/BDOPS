from rest_framework import generics
from django.contrib.auth import get_user_model

from . import serializers
from .models import Assignment, Task

User = get_user_model()


class AssgnmenCreateApiView(generics.CreateAPIView):
    queryset = Assignment.objects.all()
    serializer_class = serializers.AssignmentDetailSerializer

    def perform_create(self, serializer):
        serializer.save(created_by=self.request.user)


class AssgnmentListApiView(generics.ListAPIView):
    queryset = Assignment.objects.all()
    serializer_class = serializers.AssignmentDetailSerializer


class AssgnmentDetailApiView(generics.RetrieveUpdateDestroyAPIView):
    queryset = Assignment.objects.all()
    serializer_class = serializers.AssignmentDetailSerializer


class TaskCreateView(generics.ListCreateAPIView):
    queryset = Task.objects.all()
    serializer_class = serializers.TaskDetailSerializer


class TaskDetailView(generics.RetrieveUpdateDestroyAPIView):
    queryset = Task.objects.all()
    serializer_class = serializers.TaskDetailSerializer
