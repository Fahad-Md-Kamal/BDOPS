import os
import datetime
import uuid
from django.db import models
from django.contrib.auth import get_user_model
from config import abstract_model

User = get_user_model()


class FileManager:

    @staticmethod
    def photo_path(instance, filename):
        basefilename, file_extension = os.path.splitext(filename)
        date = datetime.datetime.today()
        uid = uuid.uuid4()
        return f'Chekced_Images/{instance.user.email}/{uid}-{date}{file_extension}'


class DetectedImage(abstract_model.BaseAbstractModel):
    user = models.ForeignKey(
        User,
        on_delete=models.DO_NOTHING,
        related_name='checked_images'
    )
    image = models.ImageField(upload_to=FileManager.photo_path,
                              null=True,
                              blank=True)
    is_detected = models.BooleanField(default=False, blank=True, null=True,)

    def __str__(self):
        return f'{self.user}\'s checked image on {self.posted_on}'
