from django.urls import path


from . import views

urlpatterns = [
    path(
        '',
        views.ImageCheckApiView.as_view(),
        name='check-image'
    ),
]
