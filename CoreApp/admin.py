from django.contrib import admin
from . import models

@admin.register(models.User)
class UserAdmin(admin.ModelAdmin):
    fields = ('email', 'username', 'password', 'first_name','last_name','is_active', 'is_superuser','is_supervisor', 'is_staff','is_patient','last_login')
    list_display = ('email', 'username', 'is_active', 'is_superuser','is_supervisor', 'is_staff','is_patient')
    list_filter = ('is_active', 'is_staff', 'is_supervisor', 'is_patient', )
    search_fields = ('email', 'username')
    ordering = ('username',)


@admin.register(models.Address)
class AddressAdmin(admin.ModelAdmin):
    list_display = ( 'user' , 'contact_no', 'house_no',)
    list_filter = ('road', 'post_office', 'city', 'state', 'country',)
    search_fields = ('contact_no', )
    ordering = ('created_on',)
