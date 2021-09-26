from django.db import models
from django.contrib.auth import get_user_model
from config.abstract_model import BaseAbstractModel

from casesApp.models import RaisedCase

User = get_user_model()


class Assignment(BaseAbstractModel):
    '''
    Create Assignment for User
    '''
    issue_case = models.ForeignKey(RaisedCase,
                                   on_delete=models.DO_NOTHING,
                                   blank=True, null=True)
    assign_to = models.ForeignKey(
        User,
        on_delete=models.DO_NOTHING,
        related_name='assigned_staff'
    )
    created_by = models.ForeignKey(
        User,
        on_delete=models.DO_NOTHING,
        related_name='created_authority'
    )

    @property
    def assigned_to(self):
        return User.objects.get(id=self.assign_to.pk)

    @property
    def total_tasks(self):
        return Task.objects.filter(assignment=self.id).count()

    def __str__(self):
        return str(self.id)


class Task(BaseAbstractModel):
    '''
    Responsible for Storing and Providing Tasks data
    '''
    assignment = models.ForeignKey(
        Assignment,
        on_delete=models.DO_NOTHING,
        related_name='assignment_tasks'
    )
    task_name = models.CharField(max_length=300)
    is_done = models.BooleanField(default=False)

    def __str__(self):
        return self.task_name
