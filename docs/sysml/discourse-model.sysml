package DiscourseModel {

  use case def CreateTopic {
    actor User;

    action openComposer;
    action enterContent;
    action submitTopic;
    action persistPost;
    action renderTopicPage;
  }

  use case def ReplyToPost {
    actor User;

    action openTopic;
    action openComposerForReply;
    action enterReplyContent;
    action submitReply;
    action persistReply;
    action updateTopicView;
  }

  use case def ReplyInNestedView {
    actor User;

    action openNestedView;
    action selectParentPost;
    action openComposerForReply;
    action enterReplyContent;
    action submitReply;
    action persistReply;
    action refreshNestedView;
  }

  use case def LoadPostReplies {
    actor User;

    action openTopic;
    action showReplies;
    action loadFirstPage;
    action loadMoreReplies;
    action loadParentPosts;
  }

  use case def FlagPost {
    actor User;

    action openTopic;
    action expandPostActions;
    action openFlagModal;
    action selectFlagType;
    action fillFlagMessage;
    action submitFlag;
    action persistReviewable;
  }

  use case def TakeActionOnFlag {
    actor Moderator;

    action openTopic;
    action openFlagModal;
    action selectFlagType;
    action chooseTakeAction;
    action hidePost;
    action agreeWithOtherFlags;
    action persistReviewable;
    action openReviewPage;
    action renderApprovedStatus;
  }

  use case def SilenceUserFromFlag {
    actor Moderator;

    action openTopic;
    action openFlagModal;
    action selectFlagType;
    action chooseAgreeAndSilence;
    action fillSilenceReason;
    action setSilenceDuration;
    action submitSilence;
    action persistSilencePenalty;
    action hidePost;
  }

  use case def AuthenticateUser {
    actor User;

    action signIn;
    action establishSession;
  }

  part def WebApp {
    doc /* Browser-rendered UI: composer, topic pages, modals, nested view. */
  }

  part def Application {
    doc /* Rails application: routing, controllers, guardian, session. */
  }

  part def Database {
    doc /* Persists topics, posts, reviewables, penalties. */
  }

  part def ReviewService {
    doc /* Handles flags, reviewables, take-action and approval state. */
  }

  interface def HttpRequest {
    end client : WebApp;
    end server : Application;
  }

  interface def PersistenceCall {
    end caller : Application;
    end store : Database;
  }

  interface def ReviewCall {
    end caller : Application;
    end service : ReviewService;
  }

  flow composerSubmit from WebApp to Application;
  flow postPersistence from Application to Database;
  flow topicRender from Application to WebApp;
  flow flagSubmission from WebApp to Application;
  flow reviewablePersistence from Application to ReviewService;
  flow reviewableRead from ReviewService to Application;
  flow penaltyPersistence from Application to Database;
  flow sessionEstablished from Application to WebApp;

}
