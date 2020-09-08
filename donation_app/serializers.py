from rest_framework import serializers
import stripe

from .models import Donation


class DonationSessionSerializer(serializers.ModelSerializer):

    client_secret = serializers.SerializerMethodField()

    class Meta:
        model = Donation
        fields = ('id',
                  'amount',
                  'client_secret',)

    def create(self, validated_data):
        return validated_data

    def get_client_secret(self, validated_data):
        amount = validated_data['amount']

        session = stripe.checkout.Session.create(
            payment_method_types=['card'],
            line_items=[{
                'price_data': {
                    'currency': 'usd',
                    'product_data': {
                                'name': 'BDOPS',
                    },
                    'unit_amount': amount,
                },
                'quantity': 1,
            }],
            mode='payment',
            success_url="https://success.com/{CHECKOUT_SESSION_ID}",
            cancel_url='https://cancel.com/',
        )

        # intent = stripe.PaymentIntent.create(amount=amount,
        #                                     currency='usd')
        print(session)
        return session
