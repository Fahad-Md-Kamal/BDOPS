import os
import datetime
import uuid
from django.db import models
from django.contrib.auth import get_user_model
from config import abstract_model
from PIL import Image
from io import BytesIO
from django.core.files.base import ContentFile
import cv2
import numpy as np


CASCADE_TRAINED_DATA = cv2.CascadeClassifier(
    f'{os.path.abspath(os.path.dirname(__file__))}/cascade/cascade.xml')


User = get_user_model()


class FileManager:

    @staticmethod
    def photo_path(instance, filename):
        basefilename, file_extension = os.path.splitext(filename)
        date = datetime.datetime.today()
        uid = uuid.uuid4()
        return f'Chekced_Images/{instance.user.email}/{uid}-{date}{file_extension}'


class RawImage(abstract_model.BaseAbstractModel):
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

    def save(self, *args, **kwargs):

        # Open Image
        pil_img = Image.open(self.image)

        # convert image to array
        converted_colored_image = np.array(pil_img)

        # check the image
        img_grey = cv2.cvtColor(converted_colored_image, cv2.COLOR_BGR2GRAY)
        larva = CASCADE_TRAINED_DATA.detectMultiScale(img_grey, 1.01, 7)
        for (x, y, w, h) in larva:
            image = cv2.rectangle(converted_colored_image, (x, y), (x+w, y+h), (255, 0, 0), 2)

        # convert the image from the array
        detected_img = Image.fromarray(image)

        # Save image
        buffer = BytesIO()
        detected_img.save(buffer, format='png')
        image_png = buffer.getvalue()

        self.image.save(str(self.image), ContentFile(image_png), save=False)

        super().save(*args, **kwargs)
