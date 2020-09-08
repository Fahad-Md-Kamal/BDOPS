from django.urls import path


from . import views

urlpatterns = [
    path(
        '',
        views.DonationSessionView.as_view(),
        name='donation-detail'
    ),

    path(
        'list-create/',
        views.DonationListApiView.as_view(),
        name='donation-list-create'
    ),
]
