from django.db import models
from django.contrib.auth.models import (AbstractBaseUser, PermissionsMixin)

from .managers import UserManager

class User(AbstractBaseUser, PermissionsMixin):
    """
    Responsible for handleing App user's data
    """
    username = models.CharField(max_length=20,unique=True)
    email = models.EmailField(max_length=50, unique=True)
    first_name = models.CharField(max_length=50)
    last_name = models.CharField(max_length=50)
    
    is_active = models.BooleanField(default=False)
    is_superuser = models.BooleanField(default=False)
    is_staff = models.BooleanField(default=False)
    is_authority = models.BooleanField(default=False)
    is_general_user = models.BooleanField(default=False)

    timestamps = models.DateTimeField(auto_now_add=True)
    update_on = models.DateTimeField(auto_now=True)


    USERNAME_FIELD = 'email'
    REQUIRED_FIELDS = ['username']

    objects = UserManager()
    
    def __str__(self):
        return self.username

