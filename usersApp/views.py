from django.shortcuts import render
from django.contrib.auth import get_user_model
from rest_framework import viewsets, response
from rest_framework import generics, mixins

from . import models
from . import serializers

User = get_user_model()


class UserRegisterApiView(generics.CreateAPIView):
    queryset = User.objects.all()
    serializer_class = serializers.UserCreateSerializer

class UserListApiView(generics.ListAPIView):
    queryset = User.objects.all()
    serializer_class = serializers.UserListSerializer

class UserDetailApiView(generics.RetrieveUpdateAPIView):
    queryset = User.objects.all()
    serializer_class = serializers.UserDetailSerializer





























# TODO: Create a password recovery serializer from user model and append UserViewset

# class UserViewset(viewsets.ModelViewSet):
#     queryset = models.CustomUser.objects.all()

#     def list(self, request, *args, **kwargs):
#         users = models.CustomUser.objects.all()
#         serializer = serializers.UserListSerializer(users, many=True, context={'request': request})
#         return response.Response(serializer.data)
    
#     def get_serializer_class(self):
#         if self.request.user.is_staff:
#             return serializers.UserAdminDetailSerializers
#         return serializers.UserCommonDetailSerializers
