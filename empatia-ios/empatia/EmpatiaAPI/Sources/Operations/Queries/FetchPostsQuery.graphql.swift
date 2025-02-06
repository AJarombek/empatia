// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI

public class FetchPostsQuery: GraphQLQuery {
  public static let operationName: String = "FetchPosts"
  public static let operationDocument: ApolloAPI.OperationDocument = .init(
    definition: .init(
      #"query FetchPosts { posts { __typename id title username content uri creation_date modification_date deleted } }"#
    ))

  public init() {}

  public struct Data: EmpatiaAPI.SelectionSet {
    public let __data: DataDict
    public init(_dataDict: DataDict) { __data = _dataDict }

    public static var __parentType: any ApolloAPI.ParentType { EmpatiaAPI.Objects.Query }
    public static var __selections: [ApolloAPI.Selection] { [
      .field("posts", [Post?]?.self),
    ] }

    public var posts: [Post?]? { __data["posts"] }

    /// Post
    ///
    /// Parent Type: `Post`
    public struct Post: EmpatiaAPI.SelectionSet {
      public let __data: DataDict
      public init(_dataDict: DataDict) { __data = _dataDict }

      public static var __parentType: any ApolloAPI.ParentType { EmpatiaAPI.Objects.Post }
      public static var __selections: [ApolloAPI.Selection] { [
        .field("__typename", String.self),
        .field("id", EmpatiaAPI.ID.self),
        .field("title", String.self),
        .field("username", String.self),
        .field("content", String?.self),
        .field("uri", String.self),
        .field("creation_date", String.self),
        .field("modification_date", String?.self),
        .field("deleted", Bool?.self),
      ] }

      public var id: EmpatiaAPI.ID { __data["id"] }
      public var title: String { __data["title"] }
      public var username: String { __data["username"] }
      public var content: String? { __data["content"] }
      public var uri: String { __data["uri"] }
      public var creation_date: String { __data["creation_date"] }
      public var modification_date: String? { __data["modification_date"] }
      public var deleted: Bool? { __data["deleted"] }
    }
  }
}
