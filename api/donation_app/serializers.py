from rest_framework import serializers
import stripe

from .models import Donation


class DonationSessionSerializer(serializers.ModelSerializer):
    ''' Responsible for creating session for Stripe Donation '''
    client_session = serializers.SerializerMethodField()

    class Meta:
        model = Donation
        fields = ('id',
                  'donated_by',
                  'amount',
                  'client_session',)

    def create(self, validated_data):
        return validated_data

    def get_client_session(self, validated_data):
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

        return session


class DonationDetailSerializer(serializers.ModelSerializer):
    ''' Responsible for serialize Donation Detail Data '''
    class Meta:
        model = Donation
        fields = ('id',
                  'timestamp',
                  'updated',
                  'donated_by',
                  'amount',
                  'posted_on',)
