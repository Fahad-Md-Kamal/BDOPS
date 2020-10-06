
from rest_framework import generics

from .models import DetectedImage
from . import serializers


class ImageCheckApiView(generics.CreateAPIView):
    queryset = DetectedImage.objects.all()
    serializer_class = serializers.ImageCheckerSerializer

    def get_serializer_context(self):
        return {'request': self.request}
