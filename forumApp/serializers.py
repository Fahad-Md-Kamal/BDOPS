from django.utils.timezone import now

from rest_framework import serializers

from userApp.serializers import UserListSerializer
from forumApp.commentApp.serializers import CommentDetailSerializer

from forumApp.models import BlogPost


class BlogPostUserSerializer(serializers.HyperlinkedModelSerializer):
    '''
    Will be serializing blog post data
    '''
    author = UserListSerializer(read_only=True)
    content = serializers.CharField(required=False)
    content_image = serializers.ImageField(required=False, allow_null=True)
    comments = CommentDetailSerializer(required=False, many=True)

    class Meta:
        model = BlogPost
        fields = ('url',
                  'id',
                  'title',
                  'content',
                  'content_image',
                  'author',
                  'total_comments',
                  'comments',
                  'timestamp',)

    def validate(self, data):
        if data.get('content') is None and data.get('content_image') is None:
            raise serializers.ValidationError(
                {'message': 'No-content or Content image were provided'})
        return data


class BlogPostAdminSerializer(BlogPostUserSerializer):
    '''
    Will be serializing blog post's data for Admin
    '''
    author = UserListSerializer(read_only=True)
    posted_since = serializers.SerializerMethodField()

    class Meta:
        model = BlogPost
        fields = ('url',
                  'id',
                  'title',
                  'content',
                  'content_image',
                  'is_approved',
                  'updated_on',
                  'posted_since',
                  'author',
                  'total_comments',
                  'comments',
                  'timestamp',)

    def get_posted_since(self, obj):
        return (now() - obj.timestamp).days


class BlogListSerializer(BlogPostUserSerializer):
    '''
    Will be serializing blog post's data for Admin
    '''
    author = UserListSerializer(read_only=True)

    class Meta:
        model = BlogPost
        fields = ('url',
                  'id',
                  'title',
                  'content',
                  'content_image',
                  'total_comments',
                  'author',
                  'updated_on',
                  'timestamp',)
