enum DatabaseFields { users, chats, messages, products, bids, notifications, userComment }

enum ChatFilters { notDeletedUsers, users, lastInteractionTime, viewerUsers, lastMessageDate, deletedTime }

enum MessageFilters { notDeletedUsers, isDeleted, lastInteractionTime, messageDate }

enum BidFilters {
  acceptionDate,
  deletionDate,
  swapDate,
  givenProductId,
  receivedProductId,
  fromUserId,
  toUserId,
  users,
  creationDate,
  finishedUsers
}

enum CommentFilters { userId }

enum ProductFilters { authorId, deletionDate, category, date, likeCount, viewCount, bidCount, swapDate }

enum NotificationFilters { userIds, notificationDate, itemId, notificationType, content }

enum UserFilters {
  likedProducts,
  deviceToken,
  experience,
  star,
  commentCount,
  date,
  verifiedDate,
  verifiedId,
  authorId,
  totalSwapCount
}

extension DatabaseConstantsValue on DatabaseFields {
  String get rawValue {
    switch (this) {
      case DatabaseFields.users:
        return 'users';
      case DatabaseFields.chats:
        return 'chats';
      case DatabaseFields.messages:
        return 'messages';
      case DatabaseFields.products:
        return 'products';
      case DatabaseFields.bids:
        return 'bids';
      case DatabaseFields.notifications:
        return 'notifications';
      case DatabaseFields.userComment:
        return 'userComment';
    }
  }
}

extension CommentFilterValue on CommentFilters {
  String get rawValue {
    switch (this) {
      case CommentFilters.userId:
        return 'userId';
    }
  }
}

extension ChatFiltersValue on ChatFilters {
  String get rawValue {
    switch (this) {
      case ChatFilters.notDeletedUsers:
        return 'notDeletedUsers';
      case ChatFilters.users:
        return 'users';
      case ChatFilters.lastInteractionTime:
        return 'lastInteractionTime';
      case ChatFilters.viewerUsers:
        return 'viewerUsers';
      case ChatFilters.lastMessageDate:
        return 'lastMessageDate';
      case ChatFilters.deletedTime:
        return 'deletedTime';
    }
  }
}

extension MessageFiltersValue on MessageFilters {
  String get rawValue {
    switch (this) {
      case MessageFilters.notDeletedUsers:
        return 'notDeletedUsers';
      case MessageFilters.isDeleted:
        return 'isDeleted';
      case MessageFilters.lastInteractionTime:
        return 'lastInteractionTime';
      case MessageFilters.messageDate:
        return 'messageDate';
    }
  }
}

extension BidFiltersValue on BidFilters {
  String get rawValue {
    switch (this) {
      case BidFilters.acceptionDate:
        return 'acceptionDate';
      case BidFilters.givenProductId:
        return 'givenProductId';
      case BidFilters.receivedProductId:
        return 'receivedProductId';
      case BidFilters.fromUserId:
        return 'fromUserId';
      case BidFilters.toUserId:
        return 'toUserId';
      case BidFilters.users:
        return 'users';
      case BidFilters.deletionDate:
        return 'deletionDate';
      case BidFilters.creationDate:
        return 'creationDate';
      case BidFilters.swapDate:
        return 'swapDate';
      case BidFilters.finishedUsers:
        return 'finishedUsers';
    }
  }
}

extension ProductFiltersValue on ProductFilters {
  String get rawValue {
    switch (this) {
      case ProductFilters.authorId:
        return 'authorId';
      case ProductFilters.deletionDate:
        return 'deletionDate';
      case ProductFilters.category:
        return 'category';
      case ProductFilters.date:
        return 'date';
      case ProductFilters.likeCount:
        return 'likeCount';
      case ProductFilters.viewCount:
        return 'viewCount';
      case ProductFilters.bidCount:
        return 'bidCount';
      case ProductFilters.swapDate:
        return 'swapDate';
    }
  }
}

extension NotificationFiltersValue on NotificationFilters {
  String get rawValue {
    switch (this) {
      case NotificationFilters.userIds:
        return 'userIds';
      case NotificationFilters.notificationDate:
        return 'notificationDate';
      case NotificationFilters.itemId:
        return 'itemId';
      case NotificationFilters.notificationType:
        return 'notificationType';
      case NotificationFilters.content:
        return 'content';
    }
  }
}

extension UserFiltersValue on UserFilters {
  String get rawValue {
    switch (this) {
      case UserFilters.likedProducts:
        return 'likedProducts';
      case UserFilters.deviceToken:
        return 'deviceToken';
      case UserFilters.experience:
        return 'experience';
      case UserFilters.star:
        return 'star';
      case UserFilters.commentCount:
        return 'commentCount';
      case UserFilters.date:
        return 'date';
      case UserFilters.verifiedDate:
        return 'verifiedDate';
      case UserFilters.verifiedId:
        return 'verifiedId';
      case UserFilters.authorId:
        return 'authorId';
      case UserFilters.totalSwapCount:
        return 'totalSwapCount';
    }
  }
}
