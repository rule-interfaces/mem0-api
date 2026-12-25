#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110
    public import Mem0

    extension Mem0 {
        public static func client(token: Mem0.Token, over client: HTTP.Client) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            client
                .origin(IETF.RFC.`3986`.URI(unchecked: "https://api.mem0.ai"))
                .header(IETF.RFC.`9110`.Field(name: Mem0.Token.field, value: try .init(token.credentials)))
                .header(IETF.RFC.`9110`.Field(name: .init(unchecked: "Accept"), value: .init(unchecked: "application/json")))
        }
    }
#endif
