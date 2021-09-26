
from rest_framework import generics
from .models import PatientInfo, WarnedArea
from .serializers import PatientInfoSerializer, WarnedAreaSerializer

# TODO: Only Staff users can input this data.


class PatientInfoListApiView(generics.ListAPIView):
    '''
    Responsible for PatientInfoApiView
    '''
    serializer_class = PatientInfoSerializer
    queryset = PatientInfo.objects.all()


class PatientInfoCreateApiView(generics.CreateAPIView):
    '''
    Responsible for PatientInfoApiView
    '''
    serializer_class = PatientInfoSerializer
    queryset = PatientInfo.objects.all()

    def perform_create(self, serializer):
        serializer.save(stored_by=self.request.user)


class PatientInfoRetrieveApiView(generics.RetrieveUpdateDestroyAPIView):
    '''
    Responsible for PatientInfoApiView
    '''
    serializer_class = PatientInfoSerializer
    queryset = PatientInfo.objects.all()


class WarnedAreaCreateView(generics.ListCreateAPIView):
    '''
    Responsible for storing Warned area information
    '''
    serializer_class = WarnedAreaSerializer
    queryset = WarnedArea.objects.all()


class WarnedAreaListView(generics.ListAPIView):
    '''
    Responsible for showing Warned areas list
    '''
    serializer_class = WarnedAreaSerializer
    queryset = WarnedArea.objects.all()


class WarnedAreaRetrieveView(generics.RetrieveUpdateDestroyAPIView):
    '''
    Responsible for showing Warned areas detail
    '''
    serializer_class = WarnedAreaSerializer
    queryset = WarnedArea.objects.all()
