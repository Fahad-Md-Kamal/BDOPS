from django.contrib import admin
from . import models

@admin.register(models.User)
class UserAdmin(admin.ModelAdmin):
    fields = ('email', 'username', 'first_name','last_name','is_active', 'is_superuser','is_supervisor', 'is_staff','is_patient','last_login')
    list_display = ('email', 'username', 'is_active', 'is_superuser','is_supervisor', 'is_staff','is_patient')
    list_filter = ('is_active', 'is_staff', 'is_supervisor', 'is_patient', )
    search_fields = ('email', 'username')
    ordering = ('username',)


