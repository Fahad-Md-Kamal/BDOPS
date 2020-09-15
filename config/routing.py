from django.urls import path
from channels.routing import ProtocolTypeRouter, URLRouter
from chat import consumers, channelsmiddleware


application = ProtocolTypeRouter({
    'websocket': channelsmiddleware.TokenAuthMiddleware(
        URLRouter([
            path('ws/chat/<int:user_id>/', consumers.ChatConsumer)
        ])
    ),
})
