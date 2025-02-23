// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI

public class GetUserQuery: GraphQLQuery {
  public static let operationName: String = "GetUser"
  public static let operationDocument: ApolloAPI.OperationDocument = .init(
    definition: .init(
      #"query GetUser($username: String!) { user(username: $username) { __typename username firstName lastName location email phone avatarUri } }"#
    ))

  public var username: String

  public init(username: String) {
    self.username = username
  }

  public var __variables: Variables? { ["username": username] }

  public struct Data: EmpatiaAPI.SelectionSet {
    public let __data: DataDict
    public init(_dataDict: DataDict) { __data = _dataDict }

    public static var __parentType: any ApolloAPI.ParentType { EmpatiaAPI.Objects.Query }
    public static var __selections: [ApolloAPI.Selection] { [
      .field("user", User?.self, arguments: ["username": .variable("username")]),
    ] }

    public var user: User? { __data["user"] }

    /// User
    ///
    /// Parent Type: `User`
    public struct User: EmpatiaAPI.SelectionSet {
      public let __data: DataDict
      public init(_dataDict: DataDict) { __data = _dataDict }

      public static var __parentType: any ApolloAPI.ParentType { EmpatiaAPI.Objects.User }
      public static var __selections: [ApolloAPI.Selection] { [
        .field("__typename", String.self),
        .field("username", String.self),
        .field("firstName", String.self),
        .field("lastName", String?.self),
        .field("location", String?.self),
        .field("email", String.self),
        .field("phone", String?.self),
        .field("avatarUri", String?.self),
      ] }

      public var username: String { __data["username"] }
      public var firstName: String { __data["firstName"] }
      public var lastName: String? { __data["lastName"] }
      public var location: String? { __data["location"] }
      public var email: String { __data["email"] }
      public var phone: String? { __data["phone"] }
      public var avatarUri: String? { __data["avatarUri"] }
    }
  }
}
