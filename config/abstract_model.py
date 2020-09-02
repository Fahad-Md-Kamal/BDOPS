from django.db import models


class BaseAbstractModel(models.Model):

    timestamp = models.DateTimeField(auto_now_add=True)
    updated = models.DateTimeField(auto_now=True)

    @property
    def posted_on(self):
        return self.timestamp.strftime("%d %B %Y")

    @property
    def updated_on(self):
        return self.updated.strftime("%d %B %Y")

    class Meta:
        abstract = True
        ordering = ('-timestamp',)
