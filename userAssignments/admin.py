from django.contrib import admin

from .models import Assignment, Task


@admin.register(Assignment)
class AssignmentAdmin(admin.ModelAdmin):
    list_display = ('issue_case',)
    list_filter = ('issue_case',
                   'assigned_to',)
    search_fields = ('issue_case',
                     'assigned_to',)
    ordering = ('timestamp',)


@admin.register(Task)
class TaskAdmin(admin.ModelAdmin):
    list_display = ('task_name',
                    'assignment',)
    list_filter = ('assignment',)
    search_fields = ('task_name',)
    ordering = ('timestamp',)
