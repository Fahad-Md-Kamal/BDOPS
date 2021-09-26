from django.urls import path

from patientTracking import views

app_name = 'patientTracking'

urlpatterns = [
    path(
        'create/',
        views.PatientInfoCreateApiView.as_view(),
        name='store-patient-data'
    ),
    path(
        'list/',
        views.PatientInfoListApiView.as_view(),
        name='patient-list'
    ),
    path(
        'detail/<int:pk>/',
        views.PatientInfoRetrieveApiView.as_view(),
        name='patient-detail'
    ),
    path(
        'warned-area/create/',
        views.WarnedAreaCreateView.as_view(),
        name='store-warned-area'
    ),
    path(
        'warned-area/list/',
        views.WarnedAreaListView.as_view(),
        name='warned-area-list'
    ),
    path(
        'warned-area/detail/<int:pk>/',
        views.WarnedAreaRetrieveView.as_view(),
        name='warned-area-detail'
    ),
]
