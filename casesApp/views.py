from rest_framework import generics, views
from django.shortcuts import HttpResponse
from django_filters.rest_framework import DjangoFilterBackend
from rest_framework.filters import SearchFilter
from rest_framework.response import Response

from django.template.loader import get_template
import pdfkit
from datetime import date

from .models import DetectedImage, RaisedCase
from . import serializers


class ImageCheckApiView(generics.CreateAPIView):
    ''' Responsible for Checking Suspecious Image '''
    queryset = DetectedImage.objects.all()
    serializer_class = serializers.ImageCheckerSerializer

    def get_serializer_context(self):
        return {'request': self.request}


class CaseCreateListApiView(generics.ListCreateAPIView):
    '''Responsible for showing cases list or creating case'''
    queryset = RaisedCase.objects.all()
    serializer_class = serializers.CasesSerializer
    # permission_classes = [IsAuthenticatedOrReadOnly]
    filter_backends = [DjangoFilterBackend, SearchFilter]
    search_fields = ['id']
    filterset_fields = ['is_solved', 'is_approved']

    def perform_create(self, serializer):
        serializer.save(user=self.request.user)


class CaseDetailApiView(generics.RetrieveUpdateDestroyAPIView):
    ''' Responsible for Retrieving/ Updating / Deleting Cases Detail '''
    queryset = RaisedCase.objects.all()
    serializer_class = serializers.CasesSerializer

    def perform_update(self, serializer):
        serializer.save(user=self.request.user)


class CasesChartData(views.APIView):
    ''' Responsible for generating Chart Data Set '''
    def get(self, request, format=None):
        labels = {}

        queryset = RaisedCase.objects.filter()
        for case in queryset:
            month = case.timestamp.strftime("%B %y")
            labels[month] = labels.setdefault(month, 0) + 1

        return Response(labels)


def generate_report(request):
    ''' Will generate PDF file from the html template '''
    template = get_template('casesApp/cases_report.html')
    cases = RaisedCase.objects.filter(is_approved=True)
    today = date.today()
    formated_date = today.strftime("%B %d, %Y")
    html = template.render({'cases': cases, 'date': formated_date})
    options = {
        'page-size': 'A4',
        'margin-top': '0.75in',
        'margin-right': '0.75in',
        'margin-bottom': '0.75in',
        'margin-left': '0.75in',
        'encoding': 'UTF-8',
    }

    pdf = pdfkit.from_string(html, False, options)
    response = HttpResponse(pdf, content_type='application/pdf')
    response['Content-Disposition'] = 'attachment;\
        filename="bdops-raised-cases.pdf"'
    return response
