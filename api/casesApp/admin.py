from django.contrib import admin

from .models import DetectedImage, RaisedCase


@admin.register(DetectedImage)
class DetectedImageAdmin(admin.ModelAdmin):
    list_display = ('user', )
    list_filter = ('user', )
    search_fields = ('user',)
    ordering = ('-timestamp',)


@admin.register(RaisedCase)
class RaisedCaseAdmin(admin.ModelAdmin):
    list_display = ('user', 'is_solved')
    list_filter = ('user', 'is_solved')
    search_fields = ('user',)
    ordering = ('-timestamp',)
