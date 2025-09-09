enum ErrorFirebaseCodes {
  unexpectedError,
  authSignUpError,
  authSignOutError,
  authLoginError,
  sendResetMailError,
  storageUploadError,
  messageSendError,
  deleteChatError,
  fetchChatError,
  viewMessageError,
  imageCompressError,
  writeBidError,
  getBidsError,
  acceptBidError,
  writeUserError,
  fetchUserError,
  fetchUserCommentError,
  userNotFound,
  bidIsFound,
  notificationError,
  confirmTradeError
}

extension ErrorFirebaseDescription on ErrorFirebaseCodes {
  String get rawValue {
    switch (this) {
      case ErrorFirebaseCodes.unexpectedError:
        return 'unexpectedError';
      case ErrorFirebaseCodes.authSignUpError:
        return 'authSignUpError';
      case ErrorFirebaseCodes.authSignOutError:
        return 'authSignOutError';
      case ErrorFirebaseCodes.authLoginError:
        return 'authLoginError';
      case ErrorFirebaseCodes.sendResetMailError:
        return 'sendResetMailError';
      case ErrorFirebaseCodes.storageUploadError:
        return 'storageUploadError';
      case ErrorFirebaseCodes.messageSendError:
        return 'messageSendError';
      case ErrorFirebaseCodes.deleteChatError:
        return 'deleteChatError';
      case ErrorFirebaseCodes.fetchChatError:
        return 'fetchChatError';
      case ErrorFirebaseCodes.viewMessageError:
        return 'viewMessageError';
      case ErrorFirebaseCodes.imageCompressError:
        return 'imageCompressError';
      case ErrorFirebaseCodes.writeBidError:
        return 'writeBidError';
      case ErrorFirebaseCodes.getBidsError:
        return 'getBidsError';
      case ErrorFirebaseCodes.acceptBidError:
        return 'acceptBidError';
      case ErrorFirebaseCodes.writeUserError:
        return 'writeUserError';
      case ErrorFirebaseCodes.fetchUserError:
        return 'fetchUserError';
      case ErrorFirebaseCodes.userNotFound:
        return 'userNotFound';
      case ErrorFirebaseCodes.bidIsFound:
        return 'bidIsFound';
      case ErrorFirebaseCodes.notificationError:
        return 'notificationError';
      case ErrorFirebaseCodes.confirmTradeError:
        return 'confirmTradeError';
      case ErrorFirebaseCodes.fetchUserCommentError:
        return 'fetchUserCommentError';
    }
  }
}
