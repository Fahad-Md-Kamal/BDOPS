
from rest_framework import generics, views
# from django.shortcuts import render
# from django.views import View
from django_filters.rest_framework import DjangoFilterBackend
from rest_framework.filters import SearchFilter
from rest_framework.response import Response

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


class CasesChartData(views.APIView):

    def get(self, request, format=None):
        labels = {}

        queryset = RaisedCase.objects.filter(is_solved=False)
        for case in queryset:
            month = case.timestamp.strftime("%B %y")
            labels[month] = labels.setdefault(month, 0) + 1

        return Response(labels)


# class ChartView(View):

#     def get(self, request, *args, **kwargs):
#         return render(request, 'casesApp/pie_chart.html',
#                       {'cases': 'Dengue Cases'})


# def casesStatistic(request):
#     labels = {}

#     queryset = RaisedCase.objects.filter(is_solved=False)
#     for case in queryset:
#         month = case.timestamp.strftime("%B %y")
#         labels[month] = labels.setdefault(month, 0) + 1

#     return render(request, 'casesApp/pie_chart.html', {
#         'labels': labels, })
