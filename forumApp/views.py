from django.shortcuts import render
from rest_framework import generics
from coreApp.models import BlogPost
from . import serializers


class BlogListAPIView(generics.ListAPIView):
    '''
    Responsible for representing blog list view
    '''
    serializer_class = serializers.BlogPostUserSerializer
    queryset = BlogPost.objects.all()

class BlogCreateAPIView(generics.CreateAPIView):
    '''
    Responsible for creating blog
    '''
    serializer_class = serializers.BlogPostUserSerializer
    queryset = BlogPost.objects.all()

    def perform_create(self, serializer):
        serializer.save(author=self.request.user)



class BlogRetrieveUpdateDestroyAPIView(generics.RetrieveUpdateDestroyAPIView):
    '''
    Responsible for retrieve/ update / delete blogs
    '''
    queryset = BlogPost.objects.all()

    def get_serializer_class(self):
        if self.request.user.is_staff:
            return serializers.BlogPostAdminSerializer
        return serializers.BlogPostUserSerializer
