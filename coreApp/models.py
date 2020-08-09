import os, datetime, uuid
from django.db import models
from django.contrib.auth.models import (AbstractBaseUser, PermissionsMixin)
from django.contrib.auth import get_user_model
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

        elif isinstance(instance, BlogPost):
            print(file_extension)
            return f'blog_pic/{instance.author.email}/{uid}-{date}{file_extension}'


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
    image = models.FileField(upload_to=FileManager.photo_path, null=True, blank=True)
    is_active = models.BooleanField(default=False)
    is_superuser = models.BooleanField(default=False)
    is_staff = models.BooleanField(default=False)
    is_authority = models.BooleanField(default=False)
    is_specialist = models.BooleanField(default=False)
    is_general_user = models.BooleanField(default=False)

    timestamps = models.DateTimeField(auto_now_add=True)
    update_on = models.DateTimeField(auto_now=True)

    objects = user_manager.UserManager()

    USERNAME_FIELD = 'email'
    REQUIRED_FIELDS = ['nid']
    
    def __str__(self):
        return self.email

    def save(self, *args, **kwargs):
        super(User, self).save(*args, **kwargs)
        if self.image:
            img = Image.open(self.image.path)
            if img.height > 200 or img.width > 200:
                output_size = (200, 200)
                img.thumbnail(output_size)
                img.save(self.image.path)


class BlogPost(models.Model):
    '''
    Manage Blog Posts of the user
    '''
    author = models.ForeignKey(get_user_model(), 
                on_delete=models.DO_NOTHING, 
                related_name='blog_author')

    title = models.CharField(max_length=100)
    content = models.TextField(max_length=600, blank=True, null=True)
    content_image = models.FileField(upload_to= FileManager.photo_path, null=True, blank=True)
    is_approved = models.BooleanField(default=False)
    
    updated_on = models.DateTimeField(auto_now_add=True)
    timestamp = models.DateTimeField(auto_now_add=True)

    def save(self, *args, **kwargs):
        super(BlogPost, self).save(*args, **kwargs)
        if self.content_image:
            img = Image.open(self.content_image.path)
            if img.height > 600 or img.width > 450:
                output_size = (600, 450)
                img.thumbnail(output_size)
                img.save(self.content_image.path)
    
    class Meta:
        unique_together = ( 'author', 
                            'content', 
                            'content_image')
    
    def __str__(self):
        return self.title[:20]


# class CommentManager(models.Manager):
#     def count_child(self):
#         qs = super(CommentManager, self).filter(parent=self)
#         return qs


class Comment(models.Model):
    '''
    Manage Comments for the Blog posts
    '''
    author = models.ForeignKey( get_user_model(), 
                                on_delete=models.DO_NOTHING, 
                                related_name='blog_commentor')
    blog = models.ForeignKey(   BlogPost, 
                                on_delete=models.CASCADE, 
                                related_name='blog_comment')
    parent = models.ForeignKey( 'Comment', 
                                on_delete=models.CASCADE, 
                                related_name='parent_comment', 
                                null=True, 
                                blank=True)
    content = models.TextField(max_length=300, blank=True, null=True)

    updated = models.DateTimeField(auto_now=True)
    timestamp = models.DateTimeField(auto_now_add=True)

    def children(self):
        return Comment.objects.filter(parent=self)

    def __str__(self):
        return self.content[:15]
