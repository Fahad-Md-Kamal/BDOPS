from django.db import models
from django.contrib.auth.models import (AbstractBaseUser, PermissionsMixin)
from django.utils.translation import  gettext_lazy as _

from .CustomManagers import CutomUserManager


class CommonAtt(models.Model):
    created_on = models.DateTimeField(auto_now_add=True)
    updated_on = models.DateTimeField(auto_now=True)

    class Meta:
        abstract = True


class User(AbstractBaseUser, PermissionsMixin):
    """
    Custom User model for store and retrive user's data
    """
    username = models.CharField(_("user name"), max_length=50, unique=True)
    email = models.EmailField(_("email address"), unique=True)
    first_name = models.CharField(max_length=50)
    last_name = models.CharField(max_length=50)
    is_active = models.BooleanField(default=False)
    is_supervisor = models.BooleanField(default=False)
    is_staff = models.BooleanField(default=False)
    is_patient = models.BooleanField(default=False)
    joined_on = models.DateTimeField(auto_now=True)
    updated_on = models.DateTimeField(auto_now_add=True)

    USERNAME_FIELD = 'email'
    REQUIRED_FIELDS = ['username']

    objects = CutomUserManager()

    def __str__(self):
        return self.email


class Address(CommonAtt):
    """
    Will allow users to insert multiple addresses
    """
    house_no = models.CharField(max_length=50)
    road = models.CharField(max_length=100)
    post_office = models.CharField(max_length=100)
    city = models.CharField(max_length=50)
    state = models.CharField(max_length=50)
    country = models.CharField(max_length=50)
    contact_no = models.CharField(max_length=20)
    user = models.ForeignKey('User', 
        on_delete=models.CASCADE, 
        related_name='addresses')  

    def __str__(self):
        return f'{self.user.email}-{self.contact_no}'

    class Meta:
        unique_together = ['user', 
            'house_no', 'road', 
            'post_office', 'city', 
            'state', 'country']

    
