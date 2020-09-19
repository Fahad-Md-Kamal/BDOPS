from django.contrib import admin
from django.contrib.auth.models import Group
from django.contrib.auth.admin import UserAdmin as BaseUserAdmin

from . import models, forms


class UserAdmin(BaseUserAdmin):
    form = forms.UserChangeForm
    add_form = forms.UserCreationForm
    fieldsets = (
        ('Uniqe Fields', {'fields': ['email', 'nid', 'password']}),
        ('Personal Info', {'fields': ('first_name',
                                      'last_name',
                                      'date_of_birth',
                                      'image')}),
        ('Permissions', {'fields': ('is_active',
                                    'is_superuser',
                                    'is_staff',
                                    'is_authority',
                                    'is_specialist',
                                    'is_general_user')}),
        ('Read Only Fields', {'fields': ('timestamps', 'updated_on')})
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
    list_display = ('email', 'nid', 'is_active', 'is_superuser',
                    'is_staff', 'is_authority', 'is_general_user')
    readonly_fields = ('timestamps', 'updated_on')
    search_fields = ('nid', 'email')
    list_filter = ('is_active', 'is_superuser', 'is_staff', 'is_specialist',
                   'is_authority', 'is_general_user')
    filter_horizontal = ()


admin.site.register(models.User, UserAdmin)
admin.site.unregister(Group)
