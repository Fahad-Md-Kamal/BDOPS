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
    author = models.ForeignKey(
        get_user_model(),
        on_delete=models.DO_NOTHING,
        related_name='blog_author'
    )

    title = models.CharField(max_length=100)
    content = models.TextField(max_length=600, blank=True, null=True)
    content_image = models.FileField(
        upload_to=FileManager.photo_path, null=True, blank=True)
    is_approved = models.BooleanField(default=False)

    timestamp = models.DateTimeField(auto_now_add=True)
    updated = models.DateTimeField(auto_now=True)

    @property
    def comments(self):
        return Comment.objects.filter(blog=self.id,
                                      parent_comment__isnull=True)

    @property
    def posted_on(self):
        return self.timestamp.strftime("%d %B %Y")

    @property
    def total_comments(self):
        return Comment.objects.filter(blog=self.id).count()

    @property
    def updated_on(self):
        return self.updated.strftime("%d %B %Y")

    def save(self, *args, **kwargs):
        super(BlogPost, self).save(*args, **kwargs)
        if self.content_image:
            img = Image.open(self.content_image.path)
            if img.height > 600 or img.width > 450:
                output_size = (600, 450)
                img.thumbnail(output_size)
                img.save(self.content_image.path)

    def __str__(self):
        return self.title[:20]

    class Meta:
        ordering = ('-timestamp',)


class Comment(models.Model):
    '''
    Manage Comments for the Blog posts
    '''
    author = models.ForeignKey(get_user_model(),
                               on_delete=models.DO_NOTHING,
                               related_name='blog_commentor')
    blog = models.ForeignKey(BlogPost,
                             on_delete=models.CASCADE,
                             related_name='blog_comment')
    parent_comment = models.ForeignKey('Comment',
                                       on_delete=models.CASCADE,
                                       related_name='comment_replies',
                                       null=True,
                                       blank=True)
    content = models.TextField(max_length=300, blank=True, null=True)

    updated = models.DateTimeField(auto_now=True)
    timestamp = models.DateTimeField(auto_now_add=True)

    @property
    def replies(self):
        return Comment.objects.filter(parent_comment=self.id)

    @property
    def total_replies(self):
        return Comment.objects.filter(parent_comment=self.id).count()

    @property
    def posted_on(self):
        return self.timestamp.strftime("%d %B %Y")

    @property
    def updated_on(self):
        return self.updated.strftime("%d %B %Y")

    def __str__(self):
        return self.content[:15]

    class Meta:
        ordering = ('-timestamp',)
