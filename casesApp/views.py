
from rest_framework import generics
from django_filters.rest_framework import DjangoFilterBackend
from rest_framework.filters import SearchFilter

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
    # permission_classes = [IsAuthenticatedOrReadOnly]
    filter_backends = [DjangoFilterBackend, SearchFilter]
    search_fields = ['id']
    filterset_fields = ['is_solved']

    def perform_create(self, serializer):
        serializer.save(user=self.request.user)


class CaseDetailApiView(generics.RetrieveUpdateDestroyAPIView):
    queryset = RaisedCase.objects.all()
    serializer_class = serializers.CasesSerializer

    def perform_update(self, serializer):
        serializer.save(user=self.request.user)
