// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI

public class FetchPostsQuery: GraphQLQuery {
  public static let operationName: String = "FetchPosts"
  public static let operationDocument: ApolloAPI.OperationDocument = .init(
    definition: .init(
      #"query FetchPosts($username: String, $first: Int, $after: String) { posts(username: $username, first: $first, after: $after) { __typename edges { __typename node { __typename id title content uri username creationDate modificationDate deleted } cursor } pageInfo { __typename hasNextPage endCursor } } }"#
    ))

  public var username: GraphQLNullable<String>
  public var first: GraphQLNullable<Int>
  public var after: GraphQLNullable<String>

  public init(
    username: GraphQLNullable<String>,
    first: GraphQLNullable<Int>,
    after: GraphQLNullable<String>
  ) {
    self.username = username
    self.first = first
    self.after = after
  }

  public var __variables: Variables? { [
    "username": username,
    "first": first,
    "after": after
  ] }

  public struct Data: EmpatiaAPI.SelectionSet {
    public let __data: DataDict
    public init(_dataDict: DataDict) { __data = _dataDict }

    public static var __parentType: any ApolloAPI.ParentType { EmpatiaAPI.Objects.Query }
    public static var __selections: [ApolloAPI.Selection] { [
      .field("posts", Posts.self, arguments: [
        "username": .variable("username"),
        "first": .variable("first"),
        "after": .variable("after")
      ]),
    ] }

    public var posts: Posts { __data["posts"] }

    /// Posts
    ///
    /// Parent Type: `PostConnection`
    public struct Posts: EmpatiaAPI.SelectionSet {
      public let __data: DataDict
      public init(_dataDict: DataDict) { __data = _dataDict }

      public static var __parentType: any ApolloAPI.ParentType { EmpatiaAPI.Objects.PostConnection }
      public static var __selections: [ApolloAPI.Selection] { [
        .field("__typename", String.self),
        .field("edges", [Edge].self),
        .field("pageInfo", PageInfo.self),
      ] }

      public var edges: [Edge] { __data["edges"] }
      public var pageInfo: PageInfo { __data["pageInfo"] }

      /// Posts.Edge
      ///
      /// Parent Type: `PostEdge`
      public struct Edge: EmpatiaAPI.SelectionSet {
        public let __data: DataDict
        public init(_dataDict: DataDict) { __data = _dataDict }

        public static var __parentType: any ApolloAPI.ParentType { EmpatiaAPI.Objects.PostEdge }
        public static var __selections: [ApolloAPI.Selection] { [
          .field("__typename", String.self),
          .field("node", Node.self),
          .field("cursor", String.self),
        ] }

        public var node: Node { __data["node"] }
        public var cursor: String { __data["cursor"] }

        /// Posts.Edge.Node
        ///
        /// Parent Type: `Post`
        public struct Node: EmpatiaAPI.SelectionSet {
          public let __data: DataDict
          public init(_dataDict: DataDict) { __data = _dataDict }

          public static var __parentType: any ApolloAPI.ParentType { EmpatiaAPI.Objects.Post }
          public static var __selections: [ApolloAPI.Selection] { [
            .field("__typename", String.self),
            .field("id", EmpatiaAPI.ID.self),
            .field("title", String.self),
            .field("content", String?.self),
            .field("uri", String.self),
            .field("username", String.self),
            .field("creationDate", String.self),
            .field("modificationDate", String?.self),
            .field("deleted", Bool?.self),
          ] }

          public var id: EmpatiaAPI.ID { __data["id"] }
          public var title: String { __data["title"] }
          public var content: String? { __data["content"] }
          public var uri: String { __data["uri"] }
          public var username: String { __data["username"] }
          public var creationDate: String { __data["creationDate"] }
          public var modificationDate: String? { __data["modificationDate"] }
          public var deleted: Bool? { __data["deleted"] }
        }
      }

      /// Posts.PageInfo
      ///
      /// Parent Type: `PageInfo`
      public struct PageInfo: EmpatiaAPI.SelectionSet {
        public let __data: DataDict
        public init(_dataDict: DataDict) { __data = _dataDict }

        public static var __parentType: any ApolloAPI.ParentType { EmpatiaAPI.Objects.PageInfo }
        public static var __selections: [ApolloAPI.Selection] { [
          .field("__typename", String.self),
          .field("hasNextPage", Bool.self),
          .field("endCursor", String?.self),
        ] }

        public var hasNextPage: Bool { __data["hasNextPage"] }
        public var endCursor: String? { __data["endCursor"] }
      }
    }
  }
}
