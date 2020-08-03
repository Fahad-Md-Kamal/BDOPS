from django.contrib.auth import get_user_model
from rest_framework import serializers

from usersApp.serializers import UserListSerializer

from coreApp.models import BlogPost


class BlogPostUserSerializer(serializers.HyperlinkedModelSerializer):
    '''
    Will be serializing blog post data
    '''
    author = UserListSerializer(read_only=True)
    content_image = serializers.CharField(required=False)
    content_image = serializers.ImageField(required=False, allow_null=True)

    class Meta:
        model = BlogPost
        fields = (  
                    'url',
                    'id', 
                    'content', 
                    'content_image', 
                    'author')

        read_only_fields = ('id',)

    def validate(self, data):
        if data.get('content') is None and data.get('content_image') is None:
            raise serializers.ValidationError({'message':'No-content or Content image were provided'})
        return data

class BlogPostAdminSerializer(BlogPostUserSerializer):
    '''
    Will be serializing blog post's data for Admin
    '''
    author = UserListSerializer(read_only=True)
    class Meta:
        model = BlogPost
        fields = (  'url',
                    'id', 
                    'content', 
                    'content_image',
                    'is_approved', 
                    'author')
    