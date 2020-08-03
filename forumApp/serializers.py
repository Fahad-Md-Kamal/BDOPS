from django.contrib.auth import get_user_model
from rest_framework import serializers

from usersApp.serializers import UserListSerializer

from coreApp.models import BlogPost


class BlogPostUserSerializer(serializers.HyperlinkedModelSerializer):
    '''
    Will be serializing blog post data
    '''
    author = UserListSerializer(read_only=True)
    content = serializers.CharField(required=False)
    content_image = serializers.ImageField(required=False, max_length=None, allow_empty_file=False, use_url=True)

    class Meta:
        model = BlogPost
        fields = (  
                    'url',
                    'id', 
                    'content', 
                    'content_image', 
                    'author')

    def validate(self, data):
        if not data.get('content') and not data.get('content_image'):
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
    