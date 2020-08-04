from django.contrib.auth import get_user_model
from rest_framework import serializers

from usersApp.serializers import UserListSerializer

from coreApp.models import Comment


class CommentCreateSerializer(serializers.HyperlinkedModelSerializer):
    '''
    Responsible for serializing Comments
    '''
    author = UserListSerializer(many=False, read_only=True)

    class Meta:
        model = Comment
        fields = (  'url', 
                    'id', 
                    'author', 
                    'blog',
                    'parent',
                    'content')


class CommentChildSerializer(serializers.HyperlinkedModelSerializer):
    '''
    Responsible for serializing Comments
    '''
    # author = UserListSerializer(many=False, read_only=True)

    class Meta:
        model = Comment
        fields = (  'url', 
                    'id', 
                    'content',
                    'blog',
                    'author', 
                    'blog',)


class CommentDetailSerializer(serializers.HyperlinkedModelSerializer):
    '''
    Responsible for serializing Comments
    '''
    author = UserListSerializer(many=False, read_only=True)
    replies = serializers.SerializerMethodField()

    class Meta:
        model = Comment
        fields = (  'url', 
                    'id', 
                    'author', 
                    'content',
                    'blog', 
                    'replies' )

    def get_replies(self, obj):
        request             = self.context.get('request')
        comments = CommentChildSerializer(obj.children(), many=True, context={'request':request}).data
        return comments
    