from django.shortcuts import render
from rest_framework import viewsets, response

from . import models
from . import serializers

# TODO: Create a password recovery serializer from user model and append UserViewset

class UserViewset(viewsets.ModelViewSet):
    queryset = models.CustomUser.objects.all()

    def list(self, request, *args, **kwargs):
        users = models.CustomUser.objects.all()
        serializer = serializers.UserListSerializer(users, many=True, context={'request': request})
        return response.Response(serializer.data)
    
    def get_serializer_class(self):
        if self.request.user.is_staff:
            return serializers.UserAdminDetailSerializers
        return serializers.UserCommonDetailSerializers
