import 'package:devlog/globals/global.dart';
import 'package:devlog/utilities/utils/custom_functions.dart';

class GraphQLString {
  static String getUserDetails() {
    return """
        query User {
          user{
              preferredCards {
                  id
                  slug
                  title
                  card_number
                  rework
                  is_due_date_complete
                  due_date
                  board {
                      name
                      key
                      team {
                          id
                          name
                      }
                      id
                  }
                  pivot {
                      status
                      started_at
                      end_time
                      total_working_time
                      updated_at
                      created_at
                  }
                  list {
                      id
                      name
                  }
                  labels {
                      name
                  }
                  archived_at
                  pos
              }
              teams {
                  name
                  id
              }
          }
      }

      """;
  }

  static String addComment(String comment, String cardId) {
    return """
    mutation CreateComment {
      createComment(
        input: { 
          comment: "$comment", 
          card: { connect: "$cardId" }
        }
      ) {
        created_at
      }
    }
  """;
  }

  static String addDueDate(DateTime dateTime, String cardId) {
    return """
      mutation UpdateCard {
        updateCard(input: { 
        due_date: "${CustomFunctions.convertDateToString(dateTime)}" , id: $cardId}) {
          due_date
        }
      }
    """;
  }

  static String updateStatus =  """
      mutation UpdateCardStatus(
        \$cardId: ID!,
        \$status: Status!,
        \$startTime: DateTime!,
        \$endTime: DateTime,
        \$totalWorkingTime: String!
      ) {
        updateCardStatus(
          input: {
            cards: {
              card_id: \$cardId
              status: \$status
              started_at: \$startTime
              end_time: \$endTime
              total_working_time: \$totalWorkingTime
            }
          }
        ) {
          name
        }
      }
      """;
}