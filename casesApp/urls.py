from django.urls import path


from . import views

urlpatterns = [
    path(
        '',
        views.CaseCreateListApiView.as_view(),
        name='cases-list'
    ),
    path(
        'detail/<int:pk>/',
        views.CaseDetailApiView.as_view(),
        name='detail-case'
    ),
    path(
        'check-image/',
        views.ImageCheckApiView.as_view(),
        name='check-image'
    ),
]
