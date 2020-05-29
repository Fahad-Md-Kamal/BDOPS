from django.contrib.auth.hashers import make_password
from rest_framework import serializers
from CoreApp.models import (User, City, 
    State, Country, 
    Address, Contact)


class UserSerializer(serializers.HyperlinkedModelSerializer):

    password2 = serializers.CharField(write_only=True)

    class Meta:
        model = User
        fields = ('url',
            'pk',
            'username',
            'email',
            'password', 
            'password2')

    def create(self, validated_data):
        if validated_data['password'] != validated_data['password2']:
            raise serializers.ValidationError({'password':'Passwords miss-matched'})

        user = User.objects.create_user(validated_data['username'], validated_data['email'],
             validated_data['password'])
        return user
