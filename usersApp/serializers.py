from django.contrib.auth.hashers import make_password
from rest_framework import serializers
from .models import CustomUser


class UserAdminDetailSerializers(serializers.HyperlinkedModelSerializer):
    """
    Responsible for serializing user's detail data
    """
    password = serializers.CharField(write_only=True, required=False)

    class Meta:
        model = CustomUser
        fields = (
            'id', 
            'username',
            'nid',
            'email',
            'password',
            'first_name',
            'last_name',
            'is_active', 
            'is_staff', 
            'is_authority',
            'is_general_user')

    def update(self, instance, validated_data):
        instance.username = validated_data.get('username', instance.username)
        instance.first_name = validated_data.get('first_name', instance.first_name)
        instance.last_name = validated_data.get('last_name', instance.last_name)
        instance.is_active = validated_data.get('is_active', instance.is_active)
        instance.is_staff = validated_data.get('is_staff', instance.is_staff)
        instance.is_authority = validated_data.get('is_authority', instance.is_authority)
        instance.is_general_user = validated_data.get('is_general_user', instance.is_general_user)
        instance.save()
        return instance

class UserCommonDetailSerializers(UserAdminDetailSerializers):
    """
    Responsible for serializing user's detail data
    """
    first_name = serializers.CharField(required=False)
    last_name = serializers.CharField(required=False)
    is_active = serializers.BooleanField(read_only=True)
    is_staff = serializers.BooleanField(read_only=True)
    is_authority = serializers.BooleanField(read_only=True)
    is_general_user = serializers.BooleanField(read_only=True)

    class Meta:
        model = CustomUser
        fields = (
            'id', 
            'username',
            'nid',
            'email', 
            'first_name',
            'last_name', 
            'password',
            'is_active', 
            'is_staff', 
            'is_authority',
            'is_general_user')

    def create(self, validated_data):
        user = User.objects.create_user(
            username=validated_data['username'],
            email=validated_data['email'], 
            password=validated_data['password'])
        return user

    def update(self, instance, validated_data):
        instance.username = validated_data.get('username', instance.username)
        instance.first_name = validated_data.get('first_name', instance.first_name)
        instance.last_name = validated_data.get('last_name', instance.last_name)
        instance.save()
        return instance
    

class UserListSerializer(UserAdminDetailSerializers):
    """
    Responsible for serializing user's list
    """

    class Meta:
        model = CustomUser
        fields = ('url', 'id', 'username', 'email','nid', 'password')
