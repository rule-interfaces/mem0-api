public import Mem0

extension Mem0.API {
    @frozen
    public enum Laws {}
}

extension Mem0.API.Laws {
    public static func reads(_ call: Mem0.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Mem0.API.router)
    }
}
