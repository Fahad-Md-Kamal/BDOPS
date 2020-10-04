from django.contrib import admin

from .models import RawImage


@admin.register(RawImage)
class RawImageAdmin(admin.ModelAdmin):
    list_display = ('user',)
    list_filter = ('user',)
    search_fields = ('user',)
    ordering = ('-timestamp',)
