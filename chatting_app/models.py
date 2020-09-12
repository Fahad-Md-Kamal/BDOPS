from django.db import models
from django.conf import settings
from config.abstract_model import BaseAbstractModel
from django.contrib.auth import get_user_model
from .managers import ThreadManager


class Thread(BaseAbstractModel):
    THREAD_TYPE = (
        ('personal', 'Personal'),
        ('group', 'Group'))
    name = models.CharField(max_length=50, null=True, blank=True)
    thread_type = models.CharField(
        max_length=15,
        choices=THREAD_TYPE,
        default='personal')
    users = models.ManyToManyField(
        get_user_model(),
        related_name='Thread_user')

    objects = ThreadManager()

    def __str__(self) -> str:
        if self.thread_type == 'personal' and self.users.count() == 2:
            return f'{self.users.first()} and {self.users.last()}'
        return f'{self.name}'


class ChatMessage(BaseAbstractModel):
    thread = models.ForeignKey(
        Thread, on_delete=models.CASCADE)
    sender = models.ForeignKey(
        settings.AUTH_USER_MODEL,
        on_delete=models.CASCADE)
    message = models.TextField()

    def __str__(self) -> str:
        return f'From <Thread - {self.thread}>'
