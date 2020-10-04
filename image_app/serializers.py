# from PIL import Image
# import numpy as np
from rest_framework import serializers

from .models import RawImage
from userApp.serializers import UserListSerializer
# from .utils import detect


class ImageCheckerSerializer(serializers.ModelSerializer):

    user = UserListSerializer(required=False, read_only=True)
    is_detected = serializers.BooleanField(read_only=True)

    class Meta:
        model = RawImage
        fields = ('image',
                  'user',
                  'is_detected')

    # def create(self, validated_data):
    #     image = validated_data['image']
        # Open the image with pillow pkg
        # print(validated_data)

        # pil_img = Image.open(image)

        # # Convert the image into numpy array
        # img_arr = np.array(pil_img)

        # # Check for larva
        # checked_image = detect(img_arr)

        # # Return to original image
        # im_pil = Image.fromarray(checked_image)

        # detected_image = RawImage(image=im_pil, user=self.request.user)
        # detected_image.save()
        # return validated_data
