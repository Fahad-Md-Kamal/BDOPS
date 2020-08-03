from django.shortcuts import render
from rest_framework import generics
from coreApp.models import BlogPost
from . import serializers


class BlogListAPIView(generics.ListAPIView):
    '''
    Responsible for reprenting blog list view
    '''
    serializer_class = serializers.BlogPostUserSerializer
    queryset = BlogPost.objects.all()

class BlogCreateAPIView(generics.CreateAPIView):
    '''
    Responsible for reprenting blog list view
    '''
    serializer_class = serializers.BlogPostUserSerializer
    queryset = BlogPost.objects.all()

    def perform_create(self, serializer):
        serializer.save(author=self.request.user)



class BlogRetrieveUpdateDestroyAPIView(generics.RetrieveUpdateDestroyAPIView):
    '''
    Responsible for reprenting blog list view
    '''
    queryset = BlogPost.objects.all()

    def get_serializer_class(self):
        if self.request.user.is_staff:
            return serializers.BlogPostAdminSerializer
        return serializers.BlogPostUserSerializer