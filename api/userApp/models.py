import os
import datetime
import uuid
from django.db import models
from django.contrib.auth.models import (AbstractBaseUser, PermissionsMixin)
from PIL import Image

from . import user_manager


class FileManager:

    @staticmethod
    def photo_path(instance, filename):
        basefilename, file_extension = os.path.splitext(filename)
        date = datetime.datetime.today()
        uid = uuid.uuid4()
        if isinstance(instance, User):
            return f'profile_pic/{instance.email}/{uid}-{date}{file_extension}'


class User(AbstractBaseUser, PermissionsMixin):
    """
    Responsible for handleing App user's data
    """
    email = models.EmailField(max_length=255, unique=True)
    nid = models.CharField(max_length=30, unique=True)
    username = models.CharField(max_length=20, blank=True, null=True)
    date_of_birth = models.DateTimeField(blank=True, null=True)
    first_name = models.CharField(max_length=50, blank=True, null=True)
    last_name = models.CharField(max_length=50, blank=True, null=True)
    image = models.FileField(
        upload_to=FileManager.photo_path, null=True, blank=True)
    is_active = models.BooleanField(default=False)
    is_superuser = models.BooleanField(default=False)
    is_staff = models.BooleanField(default=False)
    is_authority = models.BooleanField(default=False)
    is_specialist = models.BooleanField(default=False)
    is_general_user = models.BooleanField(default=False)

    timestamps = models.DateTimeField(auto_now_add=True)
    update = models.DateTimeField(auto_now=True)

    objects = user_manager.UserManager()

    USERNAME_FIELD = 'email'
    REQUIRED_FIELDS = ['nid']

    def __str__(self):
        return self.email

    @property
    def joined_on(self):
        return self.timestamps.strftime("%d %B %Y")

    @property
    def updated_on(self):
        return self.update.strftime("%d %B %Y")

    # def save(self, *args, **kwargs):
    #     super(User, self).save(*args, **kwargs)
    #     if self.image:
    #         img = Image.open(self.image)
    #         img.thumbnail((200, 200), Image.ANTIALIAS)
    #         fh = storage.open(self.image.name, 'w')
    #         format = 'png'
    #         img.save(fh, format)
    #         fh.close()

    # def save(self, *args, **kwargs):
    #     super(User, self).save(*args, **kwargs)

    #     if self.image:
    #         img = Image.open(self.image)
    #         if img.height > 200 or img.width > 200:
    #             output_size = 200, 200
    #             img.thumbnail(output_size, Image.ANTIALIAS)
    #             print(f'Width: {img.width}')
    #             print(f'Height: {img.height}')
    #             fh = storage.open(self.image.name, 'w')
    #             img.save(self.image.name, 'png')
    #             fh.close()
