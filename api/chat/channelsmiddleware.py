from rest_framework_simplejwt.tokens import UntypedToken
from rest_framework_simplejwt.exceptions import InvalidToken, TokenError
from jwt import decode as jwt_decode
from django.conf import settings
from urllib.parse import parse_qs


class TokenAuthMiddleware:
    """
    Custom token auth middleware
    """

    def __init__(self, inner):
        # Store the ASGI application we were passed
        self.inner = inner

    def __call__(self, scope):

        # Get the token
        token = parse_qs(scope["query_string"].decode("utf8"))["token"][0]

        # Try to authenticate the user
        try:
            # This will automatically validate the token and
            # raise an error if token is invalid
            UntypedToken(token)
        except (InvalidToken, TokenError) as e:
            # Token is invalid
            print(e)
            return None
        else:
            #  Then token is valid, decode it
            decoded_data = jwt_decode(
                token, settings.SECRET_KEY, algorithms=["HS256"])
            print(decoded_data)

        # Return the inner application directly and let it run everything else
        return self.inner(dict(scope, user=decoded_data['user_id']))


# class TokenAuthMiddleware:
#     """
#     Custom token auth middleware
#     """

#     def __init__(self, inner):
#         # Store the ASGI application we were passed
#         self.inner = inner

#     def __call__(self, scope):

#         # Close old database connections to prevent
#         # usage of timed out connections
#         close_old_connections()

#         # Get the token
#         token = parse_qs(scope["query_string"].decode("utf8"))["token"][0]

#         # Try to authenticate the user
#         try:
#             # This will automatically validate the token and
#             # raise an error if token is invalid
#             UntypedToken(token)
#         except (InvalidToken, TokenError) as e:
#             # Token is invalid
#             print(e)
#             return None
#         else:
#             #  Then token is valid, decode it
#             decoded_data = jwt_decode(
#                 token, settings.SECRET_KEY, algorithms=["HS256"])
#             print(decoded_data)
#             # Will return a dictionary like -
#             # {
#             #     "token_type": "access",
#             #     "exp": 1568770772,
#             #     "jti": "5c15e80d65b04c20ad34d77b6703251b",
#             #     "user_id": 6
#             # }

#             #####  This returns a coroutines object which is not proper
#             Get the user using ID
#             user = self.get_user(decoded_data["user_id"])
#             user = database_sync_to_async(
#                 get_user_model().objects.get(
#                     id=decoded_data["user_id"]
#                 ))

#             print(user.email)

#         # Return the inner application
#           directly and let it run everything else
#         return self.inner(dict(scope, user=decoded_data['user_id']))

#     @database_sync_to_async
#     def get_user(self, user_id):
#         user = get_user_model().objects.get(id=user_id)
#         print(user.email)
#         return user


# ##########  For using token authentication ##########
# from channels.auth import AuthMiddlewareStack
# from channels.db import database_sync_to_async
# from django.contrib.auth.models import AnonymousUser

# from rest_framework.authtoken.models import Token
# from urllib.parse import parse_qs


# @database_sync_to_async
# def get_user(scope):
#     try:
#         token_key = parse_qs(
#                    scope["query_string"].decode("utf8"))["token"][0]
#         token = Token.objects.get(key=token_key)
#         return token.user
#     except Token.DoesNotExist:
#         return AnonymousUser()
#     except KeyError:
#         return AnonymousUser()


# class TokenAuthMiddleware:

#     def __init__(self, inner):
#         self.inner = inner

#     def __call__(self, scope):
#         return TokenAuthMiddlewareInstance(scope, self)


# class TokenAuthMiddlewareInstance:
#     def __init__(self, scope, middleware):
#         self.scope = dict(scope)
#         self.inner = middleware.inner

#     async def __call__(self, receive, send):
#         self.scope['user'] = await get_user(self.scope)
#         inner = self.inner(self.scope)
#         return await inner(receive, send)
