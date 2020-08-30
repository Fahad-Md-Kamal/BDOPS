from django.db import models
from django.contrib.auth import get_user_model
from config.abstract_model import BaseAbstractModel

User = get_user_model()


class Assignment(BaseAbstractModel):
    '''
    Create Assignment for User
    '''
    # TODO: This needs to be auto created when the Issue
    # instance is created using django signals
    case = models.IntegerField(default=1)

    @property
    def tasks(self):
        return Task.objects.filter(id=self.id)

    @property
    def total_tasks(self):
        return Task.objects.filter(id=self.id).count()

    def __str__(self):
        return str(self.id)


class Task(BaseAbstractModel):
    '''
    Responsible for Storing and Providing Tasks data
    '''
    assignment = models.ForeignKey(Assignment,
                                   on_delete=models.DO_NOTHING,
                                   related_name='+')
    assigne_to = models.ForeignKey(User,
                                   on_delete=models.DO_NOTHING,
                                   related_name='+')

    task_name = models.CharField(max_length=300)
    is_done = models.BooleanField(default=False)

    created_by = models.ForeignKey(User,
                                   on_delete=models.DO_NOTHING,
                                   related_name='created_by')

    def __str__(self):
        return self.task_name
