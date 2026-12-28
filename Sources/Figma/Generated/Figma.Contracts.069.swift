public import Figma_Types

extension Figma.Path.V1 {
    public struct DeveloperLogs: Sendable {
        package let contract: FigmaContracts.API
    }
}

extension Figma.Path.V1 {
    public var developerLogs: Figma.Path.V1.DeveloperLogs { .init(contract: contract) }
}

extension Figma.Path.V1.DeveloperLogs {
    public func create(
        tokenType: FigmaContracts.API.V1.DeveloperLogs.Request.Create.TokenType? = nil,
        token: String? = nil,
        tokenName: String? = nil,
        userEmail: String? = nil,
        ipAddress: String? = nil,
        eventSource: FigmaContracts.API.V1.DeveloperLogs.Request.Create.EventSource? = nil,
        dateRange: FigmaContracts.API.V1.DeveloperLogs.Request.Create.DateRange? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Figma.Failure) -> FigmaContracts.API.V1.DeveloperLogs.Reply.Create {
        try await self.contract.v1.developerLogs.create(
            FigmaContracts.API.V1.DeveloperLogs.Request.Create(
                tokenType: tokenType,
                token: token,
                tokenName: tokenName,
                userEmail: userEmail,
                ipAddress: ipAddress,
                eventSource: eventSource,
                dateRange: dateRange,
                limit: limit,
                cursor: cursor
            )
        )
    }
}
