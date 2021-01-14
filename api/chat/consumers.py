import json
from asgiref.sync import async_to_sync
from channels.generic.websocket import WebsocketConsumer
from chat.models import Thread, Message

from django.contrib.auth import get_user_model

User = get_user_model()


class ChatConsumer(WebsocketConsumer):

    def connect(self):
        print(self.scope)
        print(self.scope['url_route']['kwargs']['room_name'])
        if(not self.scope['user'] is User):
            my_id = self.scope['user']
            self.me = User.objects.get(id=my_id)
        else:
            self.me = self.scope['user']

        self.thread_obj = Thread.objects.get_or_create_personal_thread(
            self.me, other_user)
        self.room_name = f'presonal_thread_{self.thread_obj.id}'

        async_to_sync(self.channel_layer.group_add)(
            self.room_name,
            self.channel_name
        )

        self.accept()
        print(f'[{self.channel_name}] - You are connected')

    def disconnect(self, close_code):
        print(f'[{self.channel_name}] - Disonnected')
        async_to_sync(self.channel_layer.group_discard)(
            self.room_name,
            self.channel_name
        )

    def receive(self, text_data):
        text_data_json = json.loads(text_data)
        command = text_data_json['command']

        if command == 'fetch_messages':
            self.fetch_messages(text_data_json)
        else:
            message = text_data_json['message']
            print(f'[{self.channel_name}] - Recieved message - {message}')

            new_message = self.store_message(message=message)
            async_to_sync(self.channel_layer.group_send)(
                self.room_name,
                {
                    'type': 'chat_message',
                    'sender_id': new_message.sender.id,
                    'message': new_message.message,
                    'timestamp': new_message.posted_on,
                }
            )

    def chat_message(self, event):
        print(f'[{self.channel_name}] - Message sent - {event["message"]}')
        message = event['message']
        print(message)
        self.send(text_data=json.dumps({
            'command': 'new_message',
            'sender_id': event['sender_id'],
            'message': message,
            'timestamp': event['timestamp']
        }))

    def store_message(self, message):
        return Message.objects.create(sender=self.me,
                                      thread=self.thread_obj,
                                      message=message)

    def send_message(self, message):
        self.send(text_data=json.dumps(message))
