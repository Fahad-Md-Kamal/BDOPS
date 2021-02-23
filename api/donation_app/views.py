from rest_framework import generics

from .models import Donation
from . import serializers


class DonationSessionView(generics.CreateAPIView):
    ''' Responsible for creating donation request '''
    queryset = Donation.objects.all()
    serializer_class = serializers.DonationSessionSerializer


class DonationListApiView(generics.ListCreateAPIView):
    ''' Responsible for showing donation list or creating donation '''
    queryset = Donation.objects.all()
    serializer_class = serializers.DonationDetailSerializer
