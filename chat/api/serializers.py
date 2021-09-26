from rest_framework import serializers

from chat.models import Message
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
