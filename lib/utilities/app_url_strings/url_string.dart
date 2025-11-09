class MyAppUrlString{

  static String hostName = "https://workbench.ssntpl.com";
  // static String hostName = "https://5d25-223-177-178-9.ngrok-free.app";
  static String host = "$hostName/api";


  static String postLoginUrl = "$host/login";
  static String getAllCards = "$host/user/cards";
  static String postUpdateCard = "$host/update/cards";
  static String postLogoutUrl = "$host/logout";
  static String commentUrl = "$host/comment";
  static String dueDate = "$host/card/duedate";
  static String getTeams = "$host/user/teams";
  

  // GraphQL 
  static String graphql = '$hostName/graphql';


  
}