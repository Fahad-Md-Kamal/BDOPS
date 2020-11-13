from django.urls import path

from patientTracking import views

app_name = 'patientTracking'

urlpatterns = [
    path(
        'list/',
        views.PatientInfoApiView.as_view(),
        name='patient-list'
    ),
]
