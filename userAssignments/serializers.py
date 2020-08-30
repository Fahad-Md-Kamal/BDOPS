from django.contrib.auth import get_user_model
from rest_framework import serializers

from userApp.serializers import UserListSerializer

from .models import Assignment, Task

User = get_user_model()


class AssignmentListSerializer(serializers.ModelSerializer):
    '''
    Responsible for serilizing User Assignments
    '''
    class Meta:
        model = Assignment
        fields = ('id',
                  'posted_on',
                  'timestamp',
                  'updated_on',
                  'updated',)


class TaskListSerializer(serializers.ModelSerializer):
    '''
    Will be serializing Task's data
    '''

    created_by = UserListSerializer(read_only=True)
    assigne_to = serializers.PrimaryKeyRelatedField(
        queryset=User.objects.filter(is_staff=True, is_active=True))

    class Meta:
        model = Task
        fields = ('assignment',
                  'assigne_to',
                  'task_name',
                  'is_done',
                  'created_by',)
