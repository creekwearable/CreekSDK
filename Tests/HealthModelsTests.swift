import Foundation
import XCTest
@testable import PrayerContract

final class HealthModelsTests: XCTestCase {
   func testSyncAndPrayerWireValues() throws {
      XCTAssertEqual(SyncServerType.afPpg.rawValue, 11)
      XCTAssertEqual(SyncServerType.effort.rawValue, 12)
      XCTAssertEqual(sync_type.syncEffort.rawValue, 20)
      XCTAssertEqual(sync_type.syncRecoverRawdata.rawValue, 21)
      XCTAssertEqual(protocol_health_get_data_size_operate().syncTriggerType, .healthSyncTriggerUnknown)
      for n in 1...3 {
         let request = try protocol_health_get_data_size_operate(serializedData: Data([24, UInt8(n)]))
         XCTAssertEqual(request.syncTriggerType.rawValue, n)
      }
      let reply = try protocol_prayer_switch_inquire_reply(serializedData: Data([8, 1, 16, 1]))
      XCTAssertTrue(reply.switch)
      var operation = protocol_prayer_switch_operate()
      operation.operate = .set
      operation.switch = true
      XCTAssertEqual(try operation.serializedData(), Data([8, 2, 16, 1]))
   }

   func testEffortAndMacroDetails() throws {
      let decoder = JSONDecoder()
      let efforts = try decoder.decode([CreekEffortModel].self, from: Data("""
      [{"isEnd":true,"value":145,"values":[{"offset":12,"type":2,"effortValue":153}]}]
      """.utf8))
      XCTAssertEqual(efforts.first?.values.first?.effortValue, 153)
      let sport = try decoder.decode(SportModel.self, from: Data("""
      {"sportType":240,"vozmax":483,"vo2maxUnit10":1,"effect":175,
       "macroItem":[{"fatKcal":12,"carbKcal":24,"proteinKcal":4}],
       "miTrailLabelItem":[{"latitude":-3,"longitude":25}]}
      """.utf8))
      XCTAssertEqual(sport.vozmax, 483)
      XCTAssertEqual(sport.vo2maxUnit10, 1)
      XCTAssertEqual(sport.macroItem?.first?.proteinKcal, 4)
      XCTAssertEqual(sport.miTrailLabelItem?.first?.latitude, -3)
      let old = try decoder.decode(SportModel.self, from: Data(#"{"vozmax":48}"#.utf8))
      XCTAssertEqual(old.vozmax, 48)
      XCTAssertNil(old.macroItem)
   }

   func testTemperatureAndRespiratory() throws {
      let decoder = JSONDecoder()
      let temp = try decoder.decode(TemperatureModel.self, from: Data(#"{"supportData":3,"datas":[{"ntc1100":3667,"validMask":7}]}"#.utf8))
      XCTAssertEqual(temp.datas?.first?.ntc1100, 3667)
      let rr = try decoder.decode(RespiratoryModel.self, from: Data(#"{"supportRRValue10":1,"datas":[{"rrValue10":167}]}"#.utf8))
      XCTAssertEqual(rr.datas?.first?.rrValue10, 167)
   }
}
