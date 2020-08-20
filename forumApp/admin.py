from django.contrib import admin

from .models import BlogPost
from forumApp.commentApp.models import Comment


@admin.register(BlogPost)
class BlogPostAdmin(admin.ModelAdmin):
    list_display = ('title', 'author', 'is_approved')
    list_filter = ('author', 'is_approved',)
    search_fields = ('content', 'title')
    ordering = ('timestamp',)


@admin.register(Comment)
class BlogCommentAdmin(admin.ModelAdmin):
    list_display = ('author',)
    list_filter = ('author',)
    search_fields = ('content',)
    ordering = ('timestamp',)
