from rest_framework import serializers

from userApp.serializers import UserListSerializer

from forumApp.models import Comment


class CommentCreateSerializer(serializers.ModelSerializer):
    '''
    Responsible for serializing Comments
    '''
    author = UserListSerializer(many=False, read_only=True)
    timestamp = serializers.SerializerMethodField()

    class Meta:
        model = Comment
        fields = ('url',
                  'id',
                  'author',
                  'blog',
                  'parent_comment',
                  'content')

    def get_timestamp(self, obj):
        timestampStr = obj.timestamp.strftime("%d %B %Y")
        return timestampStr


class CommentChildSerializer(serializers.HyperlinkedModelSerializer):
    '''
    Responsible for serializing Comments
    '''
    author = UserListSerializer(many=False, read_only=True)
    timestamp = serializers.SerializerMethodField()

    class Meta:
        model = Comment
        fields = ('url',
                  'id',
                  'content',
                  'blog',
                  'parent_comment',
                  'author',
                  'blog',
                  'timestamp',)

    def get_timestamp(self, obj):
        timestampStr = obj.timestamp.strftime("%d %B %Y")
        return timestampStr


class CommentDetailSerializer(serializers.HyperlinkedModelSerializer):
    '''
    Responsible for serializing Comments
    '''
    author = UserListSerializer(many=False, read_only=True)
    replies = CommentChildSerializer(many=True, required=False)
    timestamp = serializers.SerializerMethodField()

    class Meta:
        model = Comment
        fields = ('url',
                  'id',
                  'content',
                  'blog',
                  'parent_comment',
                  'author',
                  'total_replies',
                  'timestamp',
                  'replies',)

    def get_timestamp(self, obj):
        timestampStr = obj.timestamp.strftime("%d %B %Y")
        return timestampStr
