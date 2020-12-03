from rest_framework import generics

from forumApp.commentApp import serializers
from forumApp.models import Comment


class CommentCreateAPIView(generics.CreateAPIView):
    '''
    Responsible for creating and showing list of comments.
    '''
    serializer_class = serializers.CommentCreateSerializer
    queryset = Comment.objects.all()

    def perform_create(self, serializer):
        serializer.save(author=self.request.user)


class CommentListAPIView(generics.ListAPIView):
    '''
    Responsible for creating and showing list of comments.
    '''
    serializer_class = serializers.CommentCreateSerializer
    queryset = Comment.objects.all()


class CommentDetailAPIView(generics.RetrieveUpdateDestroyAPIView):
    '''
    Responsible for creating and showing list of comments.
    '''
    serializer_class = serializers.CommentDetailSerializer
    queryset = Comment.objects.all()
