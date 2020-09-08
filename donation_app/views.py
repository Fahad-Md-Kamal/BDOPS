from rest_framework import generics

from .models import Donation
from . import serializers


class DonationSessionView(generics.CreateAPIView):
    queryset = Donation.objects.all()
    serializer_class = serializers.DonationSessionSerializer
