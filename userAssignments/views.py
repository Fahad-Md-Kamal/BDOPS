from rest_framework import generics
from django.db.models import Prefetch

from .serializers import (AssignmentListSerializer,
                          TaskListSerializer)
from .models import Assignment, Task
from django.contrib.auth import get_user_model

User = get_user_model()


class AssgnmentListApiView(generics.ListAPIView):
    queryset = Assignment.objects.all()
    serializer_class = AssignmentListSerializer


class CreateTaskView(generics.CreateAPIView):
    queryset = Task.objects.prefetch_related(
        Prefetch('assigne_to',
                 queryset=User.objects.filter(is_staff=True)))
    serializer_class = TaskListSerializer
