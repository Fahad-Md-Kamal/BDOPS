from django.contrib import admin
from . import models

@admin.register(models.User)
class UserAdmin(admin.ModelAdmin):
    fields = ('email', 'username', 'first_name','last_name','is_active', 'is_superuser','is_supervisor', 'is_staff','is_patient','last_login')
    list_display = ('email', 'username', 'is_active', 'is_superuser','is_supervisor', 'is_staff','is_patient')
    list_filter = ('is_active', 'is_staff', 'is_supervisor', 'is_patient', )
    search_fields = ('email', 'username')
    ordering = ('username',)

@admin.register(models.City)
class CityAdmin(admin.ModelAdmin):
    list_display = ('city',)
    list_filter = ('city',)
    search_fields = ('city',)
    ordering = ('city',)

@admin.register(models.State)
class StateAdmin(admin.ModelAdmin):
    list_display = ('state',)
    list_filter = ('state',)
    search_fields = ('state',)
    ordering = ('state',)

@admin.register(models.Country)
class CountryAdmin(admin.ModelAdmin):
    list_display = ('country',)
    list_filter = ('country',)
    search_fields = ('country',)
    ordering = ('country',)

@admin.register(models.Address)
class AddressAdmin(admin.ModelAdmin):
    list_display = ('house_no', 'road', 'post_office')
    list_filter = ('house_no', 'road', 'post_office')
    search_fields = ('house_no', 'road', 'post_office')
    ordering = ('created_on',)

@admin.register(models.Contact)
class ContactAdmin(admin.ModelAdmin):
    list_display = ('contact_no',)
    search_fields = ('contact_no',)


