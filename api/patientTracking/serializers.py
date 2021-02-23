from rest_framework import serializers
from . import models
from userApp.serializers import UserListSerializer


class WarnedAreaSerializer(serializers.ModelSerializer):
    ''' Responsible for Serializing Warned Areas Data'''
    class Meta:
        model = models.WarnedArea
        fields = ('id',
                  'patient',
                  'lat',
                  'lng',
                  'posted_on',
                  'updated_on',
                  'timestamp',
                  'updated',)


class PatientInfoSerializer(serializers.ModelSerializer):
    ''' Responsible for Serializing Patient Information Data'''

    warned_areas = WarnedAreaSerializer(many=True, read_only=True)
    stored_by = UserListSerializer(many=False, read_only=True)

    class Meta:
        model = models.PatientInfo
        fields = ('id',
                  'name',
                  'date_of_birth',
                  'stored_by',
                  'is_still_positive',
                  'posted_on',
                  'updated_on',
                  'timestamp',
                  'updated',
                  'warned_areas',)
