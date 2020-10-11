
from rest_framework import generics

from .models import DetectedImage, RaisedCase
from . import serializers


class ImageCheckApiView(generics.CreateAPIView):
    queryset = DetectedImage.objects.all()
    serializer_class = serializers.ImageCheckerSerializer

    def get_serializer_context(self):
        return {'request': self.request}


class CaseCreateListApiView(generics.ListCreateAPIView):
    queryset = RaisedCase.objects.all()
    serializer_class = serializers.CasesSerializer

    def perform_create(self, serializer):
        serializer.save(user=self.request.user)
