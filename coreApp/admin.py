from django import forms
from django.contrib import admin
from django.contrib.auth.models import Group
from django.contrib.auth.admin import UserAdmin as BaseUserAdmin
from django.contrib.auth.forms import ReadOnlyPasswordHashField

from coreApp import models, forms

class UserAdmin(BaseUserAdmin):
    form = forms.UserChangeForm
    add_form = forms.UserCreationForm
    fieldsets = (
        ('Uniqe Fields', {'fields': ['email','nid', 'password']}),
        ('Personal Info', {'fields': ('first_name', 'last_name', 'date_of_birth','profile_pic')}),
        ('Permissions', {'fields': ('is_superuser', 'is_staff', 'is_authority', 'is_general_user')}),
        ('Read Only Fields', {'fields': ('timestamps', 'update_on')})
    )
    add_fieldsets = (
        ('Add New User', {
            'classes': ('wide', 'extrapretty'),
            'fields': ('email',
                        'nid',
                        'password1', 
                        'password2'),
            }),
    )
    list_display = ( 'email' , 'nid', 'is_active','is_superuser', 'is_staff', 'is_authority', 'is_general_user')
    readonly_fields = ('timestamps', 'update_on')
    search_fields = ('nid','email')
    list_filter = ('is_active','is_superuser', 'is_staff', 'is_authority', 'is_general_user')
    filter_horizontal = ()


admin.site.register(models.User, UserAdmin)
admin.site.unregister(Group)


@admin.register(models.BlogPost)
class BlogPostAdmin(admin.ModelAdmin):
    list_display = ( 'title','author', 'is_approved' )
    list_filter = ( 'author', 'is_approved',)
    search_fields = ('content','title')
    ordering = ('timestamp',)

@admin.register(models.Comment)
class BlogPostAdmin(admin.ModelAdmin):
    list_display = ( 'author',)
    list_filter = ( 'author',)
    search_fields = ('content',)
    ordering = ('timestamp',)