from django.shortcuts import render
from rest_framework import viewsets

from . import models
from . import serializers


class UserViewset(viewsets.ModelViewSet):
    queryset = models.User.objects.all()
    serializer_class = serializers.UserDetailSerializers


    # def list(self, request, *args, **kwargs):
    #     users = models.User.objects.all()
    #     # This will be using serializers class for user list
    #     # serializers
    #     pass
