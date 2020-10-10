from django.urls import path


from . import views

urlpatterns = [
    path(
        'check-image/',
        views.ImageCheckApiView.as_view(),
        name='check-image'
    ),
]
