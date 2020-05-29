from django.shortcuts import render
from django.contrib.auth import get_user_model
from django.contrib.auth.hashers import make_password
from rest_framework.viewsets import ModelViewSet


from CoreApp import models
from . import serializers

User = get_user_model()

class UserViewset(ModelViewSet):
    serializer_class = serializers.UserSerializer
    queryset = models.User.objects.all()

    # def perform_create(self, serializer):
    #     email = serializer.data['email']
    #     username = serializer.data['username']
    #     password = serializer.data['password']
    #     user = models.User.objects.create_user( email= email, username=username, passowrd= make_password(password) )
    #     return serializer.save(user)
        