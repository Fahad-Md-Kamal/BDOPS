from rest_framework import serializers
from . import models


class WarnedAreaSerializer(serializers.ModelSerializer):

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

    warned_areas = WarnedAreaSerializer(many=True, read_only=True)

    class Meta:
        model = models.PatientInfo
        fields = ('id',
                  'name',
                  'date_of_birth',
                  'lat',
                  'lng',
                  'stored_by',
                  'is_still_positive',
                  'posted_on',
                  'updated_on',
                  'timestamp',
                  'updated',
                  'warned_areas')
