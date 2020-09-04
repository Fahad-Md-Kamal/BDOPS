from django.contrib.auth import get_user_model
from rest_framework import serializers

from userApp.serializers import UserListSerializer
from .models import Assignment, Task

User = get_user_model()


class TaskDetailSerializer(serializers.ModelSerializer):
    '''
    Will be serializing Task's data
    '''

    class Meta:
        model = Task
        fields = '__all__'

    # def update(self, instance, validated_data):
    #     instance.assignment = validated_data.get(
    #         'assignment', instance.assignment
    #     )

    #     instance.task_name = validated_data.get(
    #         'task_name', instance.task_name
    #     )
    #     instance.is_done = validated_data.get(
    #         'is_done', instance.is_done
    #     )
    #     instance.save()
    #     return instance


class AssignmentDetailSerializer(serializers.ModelSerializer):
    '''
    Responsible for serilizing User Assignments
    '''
    created_by = UserListSerializer(read_only=True)
    assigned_to = UserListSerializer(read_only=True)
    assign_to = serializers.PrimaryKeyRelatedField(
        queryset=User.objects.filter(is_staff=True, is_active=True))
    assignment_tasks = TaskDetailSerializer(many=True, required=False)

    class Meta:
        model = Assignment
        fields = ('id',
                  'issue_case',
                  'assign_to',
                  'assigned_to',
                  'created_by',
                  'posted_on',
                  'timestamp',
                  'updated_on',
                  'updated',
                  'total_tasks',
                  'assignment_tasks',)

    def update(self, instance, validated_data):
        tasks_data = validated_data.pop('assignment_tasks')
        tasks = list((instance.assignment_tasks).all())

        instance.assign_to = validated_data.get(
            'assign_to', instance.assign_to)

        for task_data in tasks_data:
            task = tasks.pop(0)
            task.is_done = task_data.get('is_done', task.is_done)
            task.task_name = task_data.get('task_name', task.task_name)
            task.save()

        return instance
