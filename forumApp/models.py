import os
import datetime
import uuid
from django.db import models
from django.contrib.auth import get_user_model
from PIL import Image


class FileManager:

    @staticmethod
    def photo_path(instance, filename):
        basefilename, file_extension = os.path.splitext(filename)
        date = datetime.datetime.today()
        uid = uuid.uuid4()

        if isinstance(instance, BlogPost):
            print(file_extension)
            return f'blog_pic/{instance.author.email}/{uid}-{date}\
                {file_extension}'


class BlogPost(models.Model):
    '''
    Manage Blog Posts of the user
    '''
    author = models.ForeignKey(get_user_model(),
                               on_delete=models.DO_NOTHING,
                               related_name='blog_author')

    title = models.CharField(max_length=100)
    content = models.TextField(max_length=600, blank=True, null=True)
    content_image = models.FileField(
        upload_to=FileManager.photo_path, null=True, blank=True)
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
        unique_together = (
            'author',
            'content',
            'content_image'
        )

    def __str__(self):
        return self.title[:20]
