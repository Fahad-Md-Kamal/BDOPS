from django.contrib.auth.hashers import make_password
from rest_framework import serializers
from .models import (User)


class UserDetailSerializers(serializers.ModelSerializer):
    """
    Responsible for serializing user's detail data
    """
    password = serializers.CharField(write_only=True)

    class Meta:
        model = User
        fields = ('url', 'id', 'username', 'first_name', 
                    'last_name', 'email', 'password')
        