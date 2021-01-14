from django.shortcuts import render, get_object_or_404
from django.contrib.auth import get_user_model
from rest_framework.generics import CreateAPIView, RetrieveDestroyAPIView

from chat.models import Thread, Message

User = get_user_model()


def index(request):
    context = {}
    context["users"] = User.objects.all()
    return render(request, 'chat/index.html', context=context)


def room(request, room_name):
    return render(request, 'chat/room.html', {
        'room_name': room_name,
        # 'token': token,
        # 'me': get_object_or_404(User, id=my_id),
        # 'other_user': get_object_or_404(User, id=room_user_id)
    })


class CreateThread(CreateAPIView):
    queryset = Thread.objects.all()

    def get_queryset(self):
        user1 = self.request.user
        user2 = get_object_or_404(
            User, id=self.request.query_params.get('other'),)
        return Thread.objects.get_or_create_personal_thread(user1=user1, user2=user2)
