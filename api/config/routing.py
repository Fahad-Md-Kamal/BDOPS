from django.urls import path
from channels.routing import ProtocolTypeRouter, URLRouter
from chat import consumers
from channels.auth import AuthMiddlewareStack
# from chat import channelsmiddleware


# application = ProtocolTypeRouter({
#     # 'websocket': AuthMiddlewareStack(
#     'websocket': channelsmiddleware.TokenAuthMiddleware(
#         URLRouter([
#             path('ws/chat/<int:user_id>/', consumers.ChatConsumer)
#         ])
#     ),
# })
application = ProtocolTypeRouter({
    'websocket': AuthMiddlewareStack(
        # 'websocket': channelsmiddleware.TokenAuthMiddleware(
        URLRouter([
            path('ws/chat/<str:room_name>/', consumers.ChatConsumer)
        ])
    ),
})
