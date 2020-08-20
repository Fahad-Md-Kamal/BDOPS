from django.db import models
from django.contrib.auth import get_user_model


from forumApp.models import BlogPost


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
    parent = models.ForeignKey('Comment',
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
