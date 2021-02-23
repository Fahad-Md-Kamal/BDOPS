from django.db import models

from config.abstract_model import BaseAbstractModel


class Donation(BaseAbstractModel):
    ''' Responsible for Storing Donation Data '''
    donated_by = models.CharField(max_length=50)
    amount = models.IntegerField()

    def __str__(self):
        return f'{self.donated_by} - {self.amount}'
