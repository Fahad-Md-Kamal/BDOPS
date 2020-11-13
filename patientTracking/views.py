
from rest_framework import generics
from .models import PatientInfo
from .serializers import PatientInfoSerializer

# TODO: Only Staff users can input this data.


class PatientInfoApiView(generics.ListCreateAPIView):
    '''
    Responsible for PatientInfoApiView
    '''
    serializer_class = PatientInfoSerializer
    queryset = PatientInfo.objects.all()

    def perform_create(self, serializer):
        serializer.save(stored_by=self.request.user)
