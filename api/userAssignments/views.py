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
    serializer_class = serializers.AssignmentDetailSerializer

    def get_queryset(self):
        requested_user = self.request.user
        if not requested_user.is_authority and requested_user.is_staff:
            return Assignment.objects.filter(assign_to=self.request.user)
        return Assignment.objects.all()


class AssgnmentDetailApiView(generics.RetrieveUpdateDestroyAPIView):
    queryset = Assignment.objects.all()
    serializer_class = serializers.AssignmentDetailSerializer


class TaskCreateView(generics.ListCreateAPIView):
    queryset = Task.objects.all()
    serializer_class = serializers.TaskDetailSerializer


class TaskDetailView(generics.RetrieveUpdateDestroyAPIView):
    queryset = Task.objects.all()
    serializer_class = serializers.TaskDetailSerializer
