from django.contrib.auth.hashers import make_password
from rest_framework import serializers
from CoreApp.models import (User, Address)


class AddressDetailSerilaizer(serializers.HyperlinkedModelSerializer):
    """
    Will Serialize addresses
    """
    class Meta:
        model = Address
        fields = ('url','id','house_no','road','post_office',
            'city','state','country','contact_no')

class AddressAdminSerilaizer(serializers.HyperlinkedModelSerializer):
    """
    Will Serialize addresses
    """
    class Meta:
        model = Address
        fields = ('url','id','house_no','road','post_office',
            'city','state','country','contact_no', 'user')


class UserListSerializer(serializers.HyperlinkedModelSerializer):
    """
    Will Serialize users List view Information 
    """
    class Meta:
        model = User
        fields = ('url', 'id', 'username','email',)


class UserDetailSerializer(UserListSerializer):
    """
    Will Serialize users Detail Information for create and update
    """
    password = serializers.CharField(write_only=True)
    password2 = serializers.CharField(write_only=True)
    first_name = serializers.CharField(required=False)
    last_name = serializers.CharField(required=False)
    addresses = AddressDetailSerilaizer(read_only=True, many=True)

    class Meta:
        model = User
        fields = ('url', 'id', 'username','first_name',
            'last_name','email','password','password2', 'addresses')

    # Responsible for creating users
    def create(self, validated_data):
        if validated_data['password'] != validated_data['password2']:
            raise serializers.ValidationError({'password':'Passwords miss-matched'})
        user = User.objects.create_user(username=validated_data['username'],
            email=validated_data['email'], password=validated_data['password'])
        return user

    # Responsible for updating users 
    def update(self, instance, validated_data):
        addresses_data = validated_data.pop('addresses')
        instance.username = validated_data.get('username', instance.username)
        instance.first_name = validated_data.get('first_name', instance.first_name)
        instance.last_name = validated_data.get('last_name', instance.last_name)
        instance.save()
        return instance


class UserAdminSerializer(UserListSerializer):
    """
    Will Serialize users Detail Information for create and update
    """
    addresses = AddressDetailSerilaizer(read_only=True, many=True)

    class Meta:
        model = User
        fields = ('url', 'id', 'username','first_name',
            'last_name','email', 'addresses')
