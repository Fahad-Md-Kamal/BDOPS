from django.shortcuts import render
from django.contrib.auth.hashers import make_password
from rest_framework.response import Response
from rest_framework import viewsets, permissions, mixins
from rest_framework.authtoken.views import ObtainAuthToken
from rest_framework.authtoken.models import Token

from CoreApp import models, CustomPermissions
from . import serializers


class UserViewset(viewsets.ModelViewSet):
    queryset = models.User.objects.all()
    permission_classes = [CustomPermissions.IsProfileOwnerOrReadOnly]

    def list(self, request, *args, **kwargs):
        users = models.User.objects.all()
        serializer = serializers.UserListSerializer(users, many=True, context={'request': request})
        return Response(serializer.data)
    
    def get_serializer_class(self):
        if self.request.user.is_staff:
            return serializers.UserAdminSerializer
        return serializers.UserDetailSerializer


class AddressViewSet(viewsets.ModelViewSet):
    queryset = models.Address.objects.all()
    permission_classes = [CustomPermissions.IsObjectOwnerOrReadOnly]
    
    def get_serializer_class(self):
        if self.request.user.is_staff:
            return serializers.AddressAdminSerilaizer
        return serializers.AddressDetailSerilaizer
    
    def perform_create(self, serializer):
        serializer.save(user=self.request.user)


# class UserAuthToken(ObtainAuthToken):
    
#     def post(self, request, *args, **kwargs):
#         serializer = serializers.UserListSerializer(data=request.data, context={'request': request})
#         serializer.is_valid(raise_exception=True)
#         user = serializer.validated_data['user']
#         token, created = Token.objects.get_or_create(user=user)
#         return Response({
#             'token':token.key,
#             'user_id':user.username,
#             'email':user.email
#         })
