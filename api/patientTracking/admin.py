from django.contrib import admin

from .models import PatientInfo, WarnedArea


@admin.register(PatientInfo)
class PatientInfoAdmin(admin.ModelAdmin):
    list_display = ('name', 'date_of_birth', 'identified_positive',
                    'stored_by', 'is_still_positive')
    list_filter = ('name', 'date_of_birth', 'identified_positive',
                   'stored_by', 'is_still_positive')
    search_fields = ('name', 'date_of_birth', 'identified_positive',
                     'stored_by', 'is_still_positive')
    ordering = ('timestamp',)


@admin.register(WarnedArea)
class WarnedAreaAdmin(admin.ModelAdmin):
    list_display = ('patient', 'lat', 'lng',)
    list_filter = ('patient', 'lat', 'lng',)
    search_fields = ('patient', 'lat', 'lng',)
    ordering = ('timestamp',)
