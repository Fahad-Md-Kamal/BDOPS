from django.shortcuts import render


def index(request):
    return render(request, 'chat/index.html')


def room(request, room_user_id):
    return render(request, 'chat/room.html', {
        'room_name': room_user_id
    })
