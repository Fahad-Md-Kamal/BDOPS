from django.shortcuts import render, get_object_or_404
from django.contrib.auth import get_user_model

User = get_user_model()


def index(request):
    return render(request, 'chat/index.html')


def room(request, my_id, room_user_id, token):
    return render(request, 'chat/room.html', {
        'room_name': room_user_id,
        'token': token,
        'me': get_object_or_404(User, id=my_id),
        'other_user': get_object_or_404(User, id=room_user_id)
    })
