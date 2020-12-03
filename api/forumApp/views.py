from rest_framework import generics
from forumApp.models import BlogPost
from django_filters.rest_framework import DjangoFilterBackend
from rest_framework.filters import SearchFilter
from . import serializers

from rest_framework.permissions import (
    IsAuthenticated, IsAuthenticatedOrReadOnly)


class BlogListAPIView(generics.ListAPIView):
    '''
    Responsible for representing blog list view
    '''
    serializer_class = serializers.BlogListSerializer
    permission_classes = [IsAuthenticatedOrReadOnly]
    filter_backends = [DjangoFilterBackend, SearchFilter]
    search_fields = ['title', 'content']
    filterset_fields = ['is_approved']

    def get_serializer_class(self):
        if self.request.user.is_staff:
            return serializers.BlogAdminListSerializer
        return serializers.BlogListSerializer

    def get_queryset(self):
        if self.request.user.is_staff:
            return BlogPost.objects.all()
        return BlogPost.objects.filter(is_approved=True)


class BlogCreateAPIView(generics.CreateAPIView):
    '''
    Responsible for creating blog
    '''
    serializer_class = serializers.BlogPostUserSerializer
    queryset = BlogPost.objects.all()
    permission_classes = [IsAuthenticated]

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
