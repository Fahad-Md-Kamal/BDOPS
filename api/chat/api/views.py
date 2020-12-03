from rest_framework import generics
from rest_framework.filters import SearchFilter
from django_filters.rest_framework import DjangoFilterBackend
from django.contrib.auth import get_user_model

from chat.api.serializers import MessageSerializer
from chat.models import Message

User = get_user_model()


class MessageListView(generics.ListAPIView):
    serializer_class = MessageSerializer
    queryset = Message.objects.all()

    filter_backends = [SearchFilter, DjangoFilterBackend]
    filter_fields = ['thread']

    # def get_queryset(self):
    #     requested_user = self.request.user
    #     other_user_id = self.request.query_params.get('user_id')
    #     other_user = User.objects.get(id=other_user_id)
    #     thread = Thread.objects.get_thread_by_users(
    #         user1=requested_user,
    #         user2=other_user
    #     )
    #     print(thread)
    #     return Message.objects.filter(thread__id=thread.id)


# class ThreadDetail(generics.RetrieveAPIView):
#     serializer_class = ThreadSerializer
#     queryset = Thread.objects.all()
