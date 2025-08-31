abstract class HeadlineEvent {}

class HeadlineFetchEvent extends HeadlineEvent {}

class HeadlineSearchEvent extends HeadlineEvent {
  String query;

  HeadlineSearchEvent({required this.query});
}