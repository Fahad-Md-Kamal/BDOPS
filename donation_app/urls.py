from django.urls import path


from . import views

urlpatterns = [
    # donation/
    path(
        '',
        views.DonationSessionView.as_view(),
        name='donation-detail'
    ),

    # donation/list-create/
    path(
        'list-create/',
        views.DonationListApiView.as_view(),
        name='donation-list-create'
    ),
]
