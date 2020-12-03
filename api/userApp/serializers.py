
from rest_framework import serializers
from .models import User, user_manager


class UserAdminDetailSerializers(serializers.HyperlinkedModelSerializer):
    """
    Responsible for serializing user's detail data
    """
    first_name = serializers.CharField(required=False)
    last_name = serializers.CharField(required=False)

    class Meta:
        model = User
        fields = ('url',
                  'id',
                  'image',
                  'username',
                  'nid',
                  'email',
                  'first_name',
                  'last_name',
                  'joined_on',
                  'updated_on',
                  'is_active',
                  'is_staff',
                  'is_authority',
                  'is_specialist',
                  'is_general_user'
                  )

    def update(self, instance, validated_data):
        instance.username = validated_data.get('username', instance.username)
        instance.first_name = validated_data.get(
            'first_name', instance.first_name)
        instance.last_name = validated_data.get(
            'last_name', instance.last_name)
        instance.image = validated_data.get('image', instance.image)
        instance.is_active = validated_data.get(
            'is_active', instance.is_active)
        instance.is_staff = validated_data.get('is_staff', instance.is_staff)
        instance.is_authority = validated_data.get(
            'is_authority', instance.is_authority)
        instance.is_specialist = validated_data.get(
            'is_specialist', instance.is_specialist)
        instance.is_general_user = validated_data.get(
            'is_general_user', instance.is_general_user)
        instance.save()
        return instance


class UserCreateSerializer(UserAdminDetailSerializers):
    """
    Responsible for creating new users
    """
    password = serializers.CharField(write_only=True)

    class Meta:
        model = User
        fields = ('url',
                  'id',
                  'nid',
                  'email',
                  'password')

    def create(self, validated_data):
        # user = User.objects.create_user()
        user = User(**validated_data)
        user.is_general_user = True
        user.set_password(validated_data['password'])
        user.save()
        return user

    def validate(self, data):
        if len(data.get('nid')) < 13:
            raise serializers.ValidationError(
                {'nid': 'NID number should be 13 characters long'})
        if len(data.get('password')) < 6:
            raise serializers.ValidationError(
                {'password': 'Password should be atleast 6 characters long'})
        return data


class UserDetailSerializer(UserAdminDetailSerializers):
    """
    Responsible for serializing user's detail data
    """

    class Meta:
        model = User
        fields = ('url',
                  'id',
                  'image',
                  'username',
                  'nid',
                  'email',
                  'first_name',
                  'last_name',
                  'joined_on',
                  'updated_on',
                  'is_active',
                  'is_staff',
                  'is_authority',
                  'is_specialist',
                  'is_general_user')
        read_only_fields = [
            'nid',
            'email',
            'is_active',
            'is_staff',
            'is_authority',
            'is_specialist',
            'is_general_user',
        ]

    def update(self, instance, validated_data):
        instance.username = validated_data.get('username', instance.username)
        instance.first_name = validated_data.get(
            'first_name', instance.first_name)
        instance.last_name = validated_data.get(
            'last_name', instance.last_name)
        instance.image = validated_data.get('image', instance.image)
        instance.save()
        return instance


class UserListSerializer(UserAdminDetailSerializers):
    """
    Responsible for serializing user's list
    """
    class Meta:
        model = User
        fields = ('url',
                  'id',
                  'image',
                  'email',
                  'nid',
                  'joined_on',
                  'updated_on',)
