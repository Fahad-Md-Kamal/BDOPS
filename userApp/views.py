from django.contrib.auth import get_user_model
from rest_framework import generics
from rest_framework.permissions import IsAuthenticated
from rest_framework.filters import SearchFilter
from django_filters.rest_framework import DjangoFilterBackend

from . import serializers

User = get_user_model()


class UserListAPIView(generics.ListAPIView):
    ''' Responsible for showing users list '''
    queryset = User.objects.all()
    serializer_class = serializers.UserListSerializer
    permission_classes = [IsAuthenticated]
    filter_backends = [SearchFilter, DjangoFilterBackend]
    filter_fields = ['is_staff',
                     'is_authority',
                     'is_general_user',
                     'is_specialist']
    search_fields = ['email', 'nid']


class UserDetailAPIView(generics.RetrieveUpdateDestroyAPIView):
    ''' Responsible for showing/updating/deleting user's detail '''
    queryset = User.objects.all()

    def get_serializer_class(self):
        if self.request.user.is_staff:
            return serializers.UserAdminDetailSerializers
        return serializers.UserDetailSerializer


class UserRegisterApiView(generics.CreateAPIView):
    ''' Responsible for registering new User '''
    queryset = User.objects.all()
    serializer_class = serializers.UserCreateSerializer


# TODO: Create a password recovery serializer from user model
# and append UserViewset
