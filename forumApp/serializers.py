from rest_framework import serializers

from userApp.serializers import UserListSerializer
from forumApp.commentApp.serializers import CommentDetailSerializer

from forumApp.models import BlogPost
from forumApp.commentApp.models import Comment


class BlogPostUserSerializer(serializers.HyperlinkedModelSerializer):
    '''
    Will be serializing blog post data
    '''
    author = UserListSerializer(read_only=True)
    content_image = serializers.CharField(required=False)
    content_image = serializers.ImageField(required=False, allow_null=True)
    comments = serializers.SerializerMethodField()

    class Meta:
        model = BlogPost
        fields = ('url',
                  'id',
                  'title',
                  'content',
                  'content_image',
                  'comments',
                  'author')

    def validate(self, data):
        if data.get('content') is None and data.get('content_image') is None:
            raise serializers.ValidationError(
                {'message': 'No-content or Content image were provided'})
        return data

    def get_comments(self, obj):
        request = self.context.get('request')
        comments = Comment.objects.filter(blog=obj, parent=None)
        data = {
            'total-replays': comments.count(),
            'comments': CommentDetailSerializer(
                comments,
                many=True,
                context={'request': request}
            ).data
        }
        return data


class BlogPostAdminSerializer(BlogPostUserSerializer):
    '''
    Will be serializing blog post's data for Admin
    '''
    author = UserListSerializer(read_only=True)
    comments = serializers.SerializerMethodField()

    class Meta:
        model = BlogPost
        fields = ('url',
                  'id',
                  'title',
                  'content',
                  'content_image',
                  'is_approved',
                  'author',
                  'comments')

    def get_comments(self, obj):
        request = self.context.get('request')
        comments = Comment.objects.filter(blog=obj, parent=None)
        data = {
            'total-replays': Comment.objects.filter(blog=obj).count(),
            'comments': CommentDetailSerializer(
                comments,
                many=True,
                context={'request': request}
            ).data
        }
        return data
