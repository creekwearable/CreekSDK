import Foundation

/// Energy for one 30-second workout interval, in tenths of a kcal.
public struct CreekMacroItem: Codable {
   public let fatKcal, carbKcal, proteinKcal: Int
}

public struct CreekEffortValueModel: Codable {
   public let offset, effortValue, type: Int?
}

public struct CreekEffortModel: Codable {
   public let id, userID, firmwareId: Int?
   public let deviceId, firmwareVersion, startTime, endTime: String?
   public let isEnd: Bool?
   /// Minutes in the reporting period.
   public let duration: Int?
   /// Effort and targets are in tenths.
   public let value, targetMin, targetMax: Int?
   public let otherGainValue, otherCurrentValue: Int?
   public let sportGainValue, sportCurrentValue: Int?
   public let walkGainValue, walkCurrentValue: Int?
   public let values: [CreekEffortValueModel]
}
