from rest_framework import generics
from rest_framework.filters import SearchFilter
from django_filters.rest_framework import DjangoFilterBackend
from django.contrib.auth import get_user_model

from chat.api.serializers import MessageSerializer, ThreadSerializer
from chat.models import Message, Thread

User = get_user_model()


class MessageListView(generics.ListAPIView):
    '''
    Responsible for showing all messages of a conversation
    '''
    serializer_class = MessageSerializer
    queryset = Message.objects.all()

    filter_backends = [SearchFilter, DjangoFilterBackend]
    filter_fields = ['thread']


class ThreadDetail(generics.RetrieveAPIView):
    '''
    Able to show detail of a particular coversation
    '''
    serializer_class = ThreadSerializer
    queryset = Thread.objects.all()


class ThreadList(generics.ListAPIView):
    '''
    Able to show all conversations or requested user's conversations only
    '''
    serializer_class = ThreadSerializer

    def get_queryset(self):
        ''' 
        Checks 'OWN' param in url and shows requested users conversations else all
        '''
        user = self.request.user

        # Get Requested User's Threads
        requested_users_thread = self.request.query_params.get('own')
        if requested_users_thread:
            return Thread.objects.by_user(self.request.user)

        # Get All Threads for Admin purpose
        else:
            return Thread.objects.all()
