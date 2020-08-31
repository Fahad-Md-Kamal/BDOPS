from django.contrib.auth import get_user_model
from rest_framework import serializers

from userApp.serializers import UserListSerializer

from .models import Assignment, Task

User = get_user_model()


class TasksAdminSerializer(serializers.ModelSerializer):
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

    def update(self, instance, validated_data):
        instance.assignment = validated_data.get(
            'assignment', instance.assignment
        )
        instance.assigne_to = validated_data.get(
            'assigne_to', instance.assigne_to
        )
        instance.task_name = validated_data.get(
            'task_name', instance.task_name
        )
        instance.is_done = validated_data.get(
            'is_done', instance.is_done
        )
        instance.save()
        return instance


class TasksStaffSerializer(serializers.ModelSerializer):
    '''
    Will be serializing Task's data
    '''

    created_by = UserListSerializer(read_only=True)

    class Meta:
        model = Task
        fields = ('assignment',
                  'assigne_to',
                  'task_name',
                  'is_done',
                  'created_on',
                  'created_by',)

        read_only_fields = (
            'assignment',
            'assigne_to',
            'task_name',
            'created_by',
        )

    def update(self, instance, validated_data):

        instance.is_done = validated_data.get(
            'is_done', instance.is_done
        )
        instance.save()
        return instance


class AssignmentListSerializer(serializers.ModelSerializer):
    '''
    Responsible for serilizing User Assignments
    '''
    tasks = TasksAdminSerializer(many=True)

    class Meta:
        model = Assignment
        fields = ('id',
                  'posted_on',
                  'timestamp',
                  'updated_on',
                  'updated',
                  'tasks')
