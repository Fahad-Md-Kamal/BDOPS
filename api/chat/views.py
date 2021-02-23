from django.shortcuts import render, get_object_or_404
from django.contrib.auth import get_user_model

User = get_user_model()


def index(request):
    # For testing but is unused now
    context = {}
    context["users"] = User.objects.all()
    return render(request, 'chat/index.html', context=context)


def room(request, my_id, room_user_id, token):
    # Responsible for redirecting to the chat page

    return render(request, 'chat/room.html', {
        'room_name': room_user_id,
        'token': token,
        'me': get_object_or_404(User, id=my_id),
        'other_user': get_object_or_404(User, id=room_user_id)
    })
