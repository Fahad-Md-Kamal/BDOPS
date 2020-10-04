
from rest_framework import generics

from .models import RawImage
from . import serializers


class ImageCheckApiView(generics.CreateAPIView):
    queryset = RawImage.objects.all()
    serializer_class = serializers.ImageCheckerSerializer

    def perform_create(self, serializer):
        serializer.save(user=self.request.user)
