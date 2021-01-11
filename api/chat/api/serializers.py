from rest_framework import serializers

from chat.models import Message, Thread
from userApp.serializers import UserListSerializer


class MessageSerializer(serializers.ModelSerializer):

    sender = UserListSerializer()

    class Meta:
        model = Message
        fields = ('id',
                  'message',
                  'thread',
                  'posted_on',
                  'sender',)


class ThreadSerializer(serializers.ModelSerializer):
    users = UserListSerializer(many=True, required=False)

    class Meta:
        model = Thread
        fields = ('name', 'thread_type', 'users')
