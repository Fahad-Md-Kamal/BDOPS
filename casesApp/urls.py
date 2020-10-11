from django.urls import path


from . import views

urlpatterns = [
    path(
        '',
        views.CaseCreateListApiView.as_view(),
        name='cases-list'
    ),
    path(
        'check-image/',
        views.ImageCheckApiView.as_view(),
        name='check-image'
    ),
]
