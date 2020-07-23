from django.contrib import admin

from usersApp import models

@admin.register(models.CustomUser)
class UserAdmin(admin.ModelAdmin):
    fields = ('email', 'username', 'password', 'first_name','last_name','is_active', 'is_superuser','is_authority', 'is_staff','is_general_user','last_login')
    list_display = ('email', 'username', 'is_active', 'is_superuser','is_authority', 'is_staff','is_general_user')
    list_filter = ('is_active', 'is_staff', 'is_authority', 'is_general_user', )
    search_fields = ('email', 'username')
    ordering = ('username',)
