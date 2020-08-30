from django.contrib import admin

from .models import Assignment, Task


@admin.register(Assignment)
class AssignmentAdmin(admin.ModelAdmin):
    list_display = ('case',)
    list_filter = ('case',)
    search_fields = ('case',)
    ordering = ('timestamp',)


@admin.register(Task)
class TaskAdmin(admin.ModelAdmin):
    list_display = ('task_name',
                    'assignment',
                    'assigne_to',)
    list_filter = ('assigne_to',
                   'assignment')
    search_fields = ('task_name',)
    ordering = ('timestamp',)
