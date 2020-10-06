from django.contrib import admin

from .models import DetectedImage


@admin.register(DetectedImage)
class DetectedImageAdmin(admin.ModelAdmin):
    list_display = ('user', 'is_detected')
    list_filter = ('user', 'is_detected')
    search_fields = ('user',)
    ordering = ('-timestamp',)
