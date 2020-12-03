from rest_framework import serializers

from userApp.serializers import UserListSerializer

from forumApp.models import Comment


class CommentCreateSerializer(serializers.ModelSerializer):
    '''
    Responsible for serializing Comments
    '''
    author = UserListSerializer(many=False, read_only=True)

    class Meta:
        model = Comment
        fields = ('url',
                  'id',
                  'author',
                  'blog',
                  'parent_comment',
                  'content')


class CommentChildSerializer(serializers.HyperlinkedModelSerializer):
    '''
    Responsible for serializing Comments
    '''
    author = UserListSerializer(many=False, read_only=True)

    class Meta:
        model = Comment
        fields = ('url',
                  'id',
                  'content',
                  'blog',
                  'parent_comment',
                  'author',
                  'blog',
                  'posted_on',)


class CommentDetailSerializer(serializers.HyperlinkedModelSerializer):
    '''
    Responsible for serializing Comments
    '''
    author = UserListSerializer(many=False, read_only=True)
    replies = CommentChildSerializer(many=True, required=False)

    class Meta:
        model = Comment
        fields = ('url',
                  'id',
                  'content',
                  'blog',
                  'parent_comment',
                  'author',
                  'total_replies',
                  'posted_on',
                  'replies',)
