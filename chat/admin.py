from django.contrib import admin

from .models import Message, Thread


@admin.register(Message)
class MessageAdmin(admin.ModelAdmin):
    list_display = ('message',)
    list_filter = ('sender', 'thread', )
    search_fields = ('message',)
    ordering = ('timestamp',)


@admin.register(Thread)
class ThreadAdmin(admin.ModelAdmin):
    list_display = ('thread_type',)
    list_filter = ('thread_type', )
    search_fields = ('thread_type',)
    ordering = ('timestamp',)
