//
//  CreekEnum.swift
//  CreekSDKDemo
//
//  Created by bean on 2023/7/13.
//

import Foundation

public enum connectionStatus : Int {
   case none           //no equipment
   case connect        //Connected
   case connecting     //Connecting
   case sync           //In sync
   case syncComplete   //Synchronous completion
   case unconnected    //unconnected
   case inTransition   //Switch device connection
}


public enum BindType : Int
{
   case  bindeNcrypted = 0   //Authorization code verification
   case  binNormal           //direct binding
   case  bindRemove          //unbind
   case  bindPairingCode     //Pairing code binding
}


public enum SportType: Int, Codable {
    public static var defaultCase: SportType {
        .ORUN
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        let rawValue = try container.decode(Int.self)
        self = SportType(rawValue: rawValue) ?? .defaultCase
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
    
    case ORUN = 0                     // Outdoor running
    case IRUN = 1                     // Indoor running
    case OWALK = 2                    // Outdoor walking
    case IWALK = 3                    // Indoor walking
    case HIKING = 4                   // Hiking
    case OCYCLE = 5                   // Outdoor cycling
    case ICYCLE = 6                   // Indoor cycling
    case CRICKET = 7                  // Cricket
    case FOOTBALL = 8                 // Football (Soccer)
    case PSWIM = 9                    // Pool swimming
    case OSWIM = 10                   // Open water swimming
    case YOGA = 11                    // Yoga
    case PILATES = 12                 // Pilates
    case DANCE = 13                   // Dance
    case ZUMBA = 14                   // Zumba
    case ROWER = 15                   // Rowing machine
    case ELLIPTICAL = 16              // Elliptical machine
    case CTRAINING = 17               // Core training
    case TSTRAINING = 18              // Traditional strength training
    case FSTRAINING = 19              // Functional strength training
    case HIIT = 20                    // HIIT
    case COOLDOWN = 21                // Cool down
    case WORKOUT = 22                 // Free training
    case FITNESS = 23                 // Fitness
    case TRAIL_RUNNING = 24           // Trail running

    // Fitness
    case TREADMILL = 25               // Stair stepper
    case AEROBICS = 26                // Aerobics
    case SIT_UP = 27                  // Sit-ups
    case PLANK = 28                   // Plank
    case JUMPING_JACK = 29            // Jumping jacks
    case CHIN_UP = 30                 // Pull-ups
    case PUSH_UP = 31                 // Push-ups
    case DEEP_SQUAT = 32              // Squats
    case HIGH_KNEE_LIFT = 33          // High knees
    case DUMBBELL = 34                // Dumbbell
    case BARBELL = 35                 // Barbell
    case BOXING = 36                  // Boxing
    case KICKBOXING = 37              // Kickboxing
    case HORIZONTAL_BAR = 38          // Horizontal bar
    case PARALLEL_BARS = 39           // Parallel bars
    case WALKING_MACHINE = 40         // Walking machine
    case SUMMIT_TRAINERS = 41         // Climber machine

    // Ball games
    case BOWLING = 42                 // Bowling
    case TENNIS = 43                  // Tennis
    case TABLE_TENNIS = 44            // Table tennis
    case GOLF = 45                    // Golf
    case BASKETBALL = 46              // Basketball
    case BADMINTON = 47               // Badminton
    case HOCKEY = 48                  // Hockey
    case AMERICAN_FOOTBALL = 49       // American football
    case HANDBALL = 50                // Handball
    case SQUASH = 51                  // Squash
    case BASEBALL = 52                // Baseball
    case SOFTBALL = 53                // Softball
    case SHUTTLECOCK = 54             // Shuttlecock
    case SEPAKTAKRAW = 55             // Sepak takraw

    // Leisure sports
    case STREET_DANCE = 56            // Street dance
    case MOUNTAIN_CLINBING = 57       // Mountaineering
    case ROPE_SKIPPING = 58           // Rope skipping
    case CLIMB_STAIRS = 59            // Stair climbing
    case BALLET = 60                  // Ballet
    case SOCIAL_DANCE = 61            // Social dance
    case DARTS = 62                   // Darts
    case HORSEBACK_RIDING = 63        // Horseback riding
    case ROLLER_SKATING = 64          // Roller skating
    case TAI_CHI = 65                 // Tai Chi
    case FRISBEE = 66                 // Frisbee
    case HULA_HOOP = 67               // Hula hoop

    // Ice & snow sports
    case SLEIGH = 68                  // Sleigh
    case SKATING = 69                 // Skating
    case BOBSLEIGH_AND_TOBOGGANING = 70 // Bobsleigh
    case CURLING = 71                 // Curling
    case ICE_HOCKEY = 72              // Ice hockey

    // Water sports
    case SURFING = 73                 // Surfing
    case SAILBOAT = 74                // Sailing
    case SAILBOARD = 75               // Windsurfing
    case FOLDBOATING = 76             // Kayak
    case CANOEING = 77                // Canoeing
    case BOAT_RACE = 78               // Rowing
    case MOTORBOAT = 79               // Motorboat
    case WATER_POLO = 80              // Water polo

    // Extreme sports
    case SLIDING_PLATE = 81           // Skateboarding
    case ROCK_CLIMBING = 82           // Rock climbing
    case BUNGEE_JUMPING = 83          // Bungee jumping
    case PARKOUR = 84                 // Parkour
    case OTHER = 85                   // Others
    
    // New sports
    case SPINNING = 86                // Spinning
    case MARTIAL_ARTS = 87            // Martial arts
    case TAEKWONDO = 88               // Taekwondo
    case KARATE = 89                  // Karate
    case GYMNASTICS = 90              // Gymnastics
    case PADEL = 91                   // Padel
    case PICKLEBALL = 92              // Pickleball
    case SNOWBOARDING = 93            // Snowboarding
    case ALPINE_SKIING = 94           // Alpine skiing
    case PADDLING = 95                // Paddling
    case BMX = 96                     // BMX
    case FENCING = 97                 // Fencing
    case BILLIARDS = 98               // Billiards
    case BEACH_SOCCER = 99            // Beach soccer
    case BEACH_VOLLEYBALL = 100       // Beach volleyball
    case DODGEBALL = 101              // Dodgeball
    case JAZZ = 102                   // Jazz dance
    case LATIN = 103                  // Latin dance
    case SQUARE_DANCE = 104           // Square dance
    case VOLLEYBALL = 105             // Volleyball
    case KITE_FLYING = 106            // Kite flying
    case FISHING = 107                // Fishing
    case ARCHERY = 108                // Archery
    case SHOOTING = 109               // Shooting
    case WHITE_WATER_RAFTING = 110    // Rafting
    case DOWNHILL_SKIING = 111        // Downhill skiing
    case CROSS_COUNTRY_SKIING = 112   // Cross-country skiing
    case BIATHON = 113                // Biathlon
    case DRAGON_BOAT_RACING = 114     // Dragon boat racing
    case RACING = 115                 // Racing
    case AUSTRALIAN_RULES_FOOTBALL = 116 // Australian rules football
    case BOULDERING = 117             // Bouldering
    case TRACK_RUNNING = 118          // Track running
    case STANDUP_PADDLEBOARDING = 119 // Stand-up paddleboarding
    case RACQUETBALL = 120            // Racquetball
    case DISC_OLF = 121               // Disc golf
    case SKIING = 122                 // Skiing
    case INLINE_SKATING = 123         // Inline skating
    case OUTDOOR_FITNESS = 124        // Outdoor fitness
    case SNOW_SKATEBOARDING = 125     // Snow skateboarding
    case CANOE = 126                  // Canoe
    case MIXED_AEROBICS = 127         // Mixed aerobics
    case WEIGHTLIFTING = 128          // Weightlifting
    case ULTIMATE_FRISBEE = 129       // Ultimate frisbee
    case CROSS_TRAINING = 130         // Cross training
    case INTERVAL_TRAINING = 131      // Interval training
    case EQUESTRIAN_SPORTS = 132      // Equestrian sports
    case KAYAKING = 133               // Kayaking
    case WRESTLING = 134              // Wrestling
    case INDOOR_CLIMBING = 135        // Indoor climbing
    case ATHLETICS = 136              // Athletics
    case STEP_AEROBICS = 137          // Step aerobics
    case PHYSICAL_CONDITIONING = 138  // Physical conditioning
    case RECREATIONAL_SPORTS = 139    // Recreational sports
    case CIRCUIT_TRAINING = 140       // Circuit training
    case SNOW_SPORTS = 141            // Snow sports
    case AEROBIC_EXERCISE = 142       // Aerobic exercise
    case RUGBY = 143                  // Rugby
    case REHEALTHY_TRAINING = 144     // Rehabilitation training
    case MULTISPORT = 145             // Multi-sport
    case WALKING_BRISK = 146          // Brisk walking
    case JOGGING = 147                // Jogging
    case TRAMPOLINING = 148           // Trampolining
    case HIGH_JUMP = 149              // High jump
    case TRIATHLON = 150              // Triathlon
    case MARATHON = 151               // Marathon
    case RACE_WALKING = 152           // Race walking
    case TUG_OF_WAR = 153             // Tug of war
    case KENDO = 154                  // Kendo
    case CARDIO_BOXING = 155          // Cardio boxing
    case MUAY_THAI = 156              // Muay Thai
    case KETTLEBELL = 157             // Kettlebell
    case SKATEBOARDING = 158          // Scooter
    case STEEPLECHASE = 159           // Steeplechase
    case KITESURFING = 160            // Kitesurfing
    case WINDSURFING = 161            // Windsurfing
    case HANDCYCLING = 162            // Handcycling
    case GROUP_CALISTHENICS = 163     // Group calisthenics
    case PARACHUTING = 164            // Parachuting
    case HORSE_RACE = 165             // Horse racing
    case KICKBOXING_AEROBICS = 166    // Kickboxing aerobics
    case FOLK_DANCING = 167           // Folk dance
    case CHA_CHA = 168                // Cha-cha
    case WAIST_TRAINING = 169         // Waist training
    case STRETCHING = 170             // Stretching
    case DIVING = 171                 // Diving
    case HYBRID_TRAINING = 172        // Hybrid training
    case HOT_AIR_BALLOON = 173        // Hot air balloon
    case ORIENTEERING = 174           // Orienteering
    case AB_ROLLER = 175              // Ab roller
    case CROSS_FIT = 176              // CrossFit
    case POLE_DANCE = 177             // Pole dance
    case CROQUET = 178                // Croquet
    case LONG_JUMP = 179              // Long jump
    case TAP_DANCE = 180              // Tap dance
    case SWING = 181                  // Swing
    case EXERGAMING = 182             // Exergaming
    case WATER_FITNESS = 183          // Water fitness
    case LADDER_TRAINING = 184        // Ladder training
    case CALLISTHENICS = 185          // Calisthenics
    case TEAM_COMPETITION = 186       // Team competition
    case HOUSEWORK = 187              // Housework
    case POLO = 188                   // Polo
    case POLOCROSSE = 189             // Polocrosse
    case SHOW_JUMPING = 190           // Show jumping
    case DRESSAGE = 191               // Dressage
    case WATER_SKIING = 192               // Water skiing
   case SAILING = 193                    // Sailing
   case OTHER_WATER_SPORTS = 194         // Other water sports
   case ATV = 195                        // ATV
   case HUNTING = 196                   // Hunting
   case OTHER_WINTER_SPORTS = 197       // Other winter sports
   case DEADLIFT = 198                   // Deadlift
   case KABBADI = 199                   // Kabaddi
   case PARAGLIDING = 200                // Paragliding
   case WALL_BALL = 201                 // Wall ball
   case FIN_SWIMMING = 202               // Fin swimming
   case CARDIO_CRUISER = 203             // Cardio cruiser
   case FOOTVOLLEY = 204                 // Footvolley
   case MOUNTAIN_CYCLING = 205           // Mountain cycling
   case ROLLED_ABDOMEN = 206            // Ab roller
   case SNORKELING = 207                 // Snorkeling
   case ABS = 208                        // Abdominal training
   case JUDO = 209                       // Judo
   case MIND_AND_RELAX = 210             // Mind & relax
   case BOBBY_JUMPS = 211                // Bobby jumps
   case  SAVATE = 212                    // Savate
   case HOVERBOARD = 213                // Hoverboard
   case  SNOWMOBILE = 214                // Snowmobile
   case GARDENING = 215                  // Gardening
   case UPPER_BODY = 216                 // Upper body training
   case BACK_EXERCISES = 217             // Back exercises
   case ARTISTIC_SWIMMING = 218          // Artistic swimming
   case BURPEE = 219                     // Burpee
   case CHEST_TRAINING = 220             // Chest training
   case SHOULDER_TRAINING = 221          // Shoulder training
   case LOWER_BODY_TRAINING = 222        // Lower body training
   case BACK_TRAINING = 223              // Back training
   case RUN = 224                       // Run
   case WALK = 225                     // Walk
   case VERTICAL_JUMP = 226               // Vertical jump
   case BEACH_TENNIS = 227               // Beach tennis
   case HYBRID_EXERCISE = 228             // Hybrid training
   case SKIERG = 229                      // Ski ergometer
   case SLED_PUSH = 230                    // Sled push
   case SLED_PULL = 231                    // Sled pull
   case BURPEE_BROAD_JUMPS = 232           // Burpee broad jumps
   case ROWING = 233                       // Rowing machine
   case FARMERS_CARRY = 234                // Farmer's carry
   case SANDBAG_LUNGS = 235                // Sandbag lunges
   case SCUBA_DIVING = 236                 // Scuba diving
   case LUNGS = 237                        // Lunges
   case SUMO = 238                         // Sumo
   case BICEPS = 239                       // Biceps training
   case TRICEPS = 240                      // Triceps training
}




public enum Sport_goal_type : Int ,Codable
{
   static var defaultCase: Sport_goal_type {
      .ENUM_SPORT_GOAL_NO_TARGET
   }
   case  ENUM_SPORT_GOAL_NO_TARGET = 0
   case  ENUM_SPORT_GOAL_DURATION
   case  ENUM_SPORT_GOAL_CALORIE
   case  ENUM_SPORT_GOAL_PACE
   case  ENUM_SPORT_GOAL_SPEED
   case  ENUM_SPORT_GOAL_DISTANCE
   case  ENUM_SPORT_GOAL_LAP
   case  ENUM_SPORT_GOAL_SWIM_DISTANCE
}

public enum sport_swim_stroke_type: Int, Codable {
   case STROKE_TYPE_NULL = 0                     // No stroke
   case STROKE_TYPE_FREESTYLE                   // Freestyle
   case STROKE_TYPE_BREASTSTROKE                // Breaststroke
   case STROKE_TYPE_BUTTERFLY_STROKE            // Butterfly stroke
   case STROKE_TYPE_BACKSTROKE                  // Backstroke
   case STROKE_TYPE_INDIVIDUAL_MEDLEY           // Individual medley
   case STROKE_TYPE_INDIVIDUAL_OTHER            // Other
}


public enum Authorization : Int
{
   case  none = 0
   case  verify
   
}

public enum health_storage_sleep_stage_type : Int, Codable
{
   static var defaultCase: health_storage_sleep_stage_type {
      .SLEEP_STAGE_TYPE_NULL
   }
   case SLEEP_STAGE_TYPE_NULL   = 0
   case SLEEP_STAGE_TYPE_WEEK   = 1   //Sleep Stages - Waking
   case SLEEP_STAGE_TYPE_LIGHT  = 2   //Sleep Stages - Light Sleep
   case SLEEP_STAGE_TYPE_DEEP   = 3   //Sleep Stages - Deep Sleep
   case SLEEP_STAGE_TYPE_REM    = 4   //Sleep Stages - REM
};


public enum eventIdType : Int ,Codable
{
   static var defaultCase: eventIdType {
      .EVENT_ID_NULL
   }
   case EVENT_ID_NULL = 0
   case EVENT_ID_MUSIC_CONTROL = 1//music control
   case EVENT_ID_FINE_PHONE = 2 //Find mobile phone
   case EVENT_ID_SYNC_DATA = 3//Notify updated data
   case EVENT_ID_FINE_WATCH = 4//looking for watch
   case EVENT_ID_VOLUME_CHANGE = 5//volume change
   case EVENT_ID_CONTROL_CAMERA = 6//Control taking photos
}

public enum SyncServerType : Int{
   case activity
   case goal
   case hearRate
   case noise
   case pressure
   case sleep
   case spo
   case sport
   case hrv
   case temperature
   case respiratory
   case af
   case afPpg
   case coreTemperature
   case activityLevel
   case edaStress
   case spoBySecond
   case effort
}

public enum PlatformType : Int{
   case JX_3085C_PLATFORM
   case JX_3085L_PLATFORM
   case JX_3085E_PLATFORM
}

public enum BluetoothState : Int {
   
   case unknown //State unknown, update imminent.
   case unauthorized //The application is not authorized to use the Bluetooth Low Energy role
   case on    //Bluetooth is currently powered on and available to use.
   case off   //Bluetooth is currently powered off
}


public enum CreekClientType : Int{
   case none
   case titan
   
}

public enum CancelAutoConnectType : Int{
   case auto
   case cancel
   
}
public enum continuing_target: Int, Codable {
   case CONTINUING_TARGET_MANUALLY_LAP = 0      // Continuing target - Manually lap
   case CONTINUING_TARGET_TIME = 1              // Continuing target - Time
   case CONTINUING_TARGET_DISTANCE = 2          // Continuing target - Distance
   case CONTINUING_TARGET_CALORIES = 3          // Continuing target - Calories
}

public enum strength_target: Int, Codable {
   case STRENGTH_TARGET_OPEN = 0                // Strength target - Open
   case STRENGTH_TARGET_PACE = 1                // Strength target - Pace
   case STRENGTH_TARGET_CADENCE = 2             // Strength target - Cadence
   case STRENGTH_TARGET_HEART_RATE_ZONE = 3     // Strength target - Heart rate zone
   case STRENGTH_TARGET_CUSTOM_RATE_ZONE = 4    // Strength target - Custom heart rate zone
   case STRENGTH_TARGET_POWER_ZONES = 5         // Strength target - Power zone
   case STRENGTH_TARGET_RATE_ZONE_RESERVE = 6   // Heart Rate - Heart Rate Reserve
   case STRENGTH_TARGET_RATE_ZONE_MAX = 7       //Heart Rate - Maximum Heart Rate
}

public enum VoiceDialType : Int{
   case normal = 0
   case error = 1
   case violation = 2
   case networkError = 3
   case noPoints = 4
}

public enum AzureRegionType: Int {

    /// None
    /// 未指定区域 / 默认值
    case none = 0

    /// East US
    /// 美国东部
    case eastus = 1

    /// East Asia
    /// 东亚（中国香港）
    case eastasia = 2

    /// Central India
    /// 印度中部
    case centralindia = 3

    /// West Europe
    /// 西欧
    case westeurope = 4

    /// UAE North
    /// 阿联酋北部（迪拜）
    case uaenorth = 5

    /// Brazil South
    /// 巴西（圣保罗）
    case brazilsouth = 6

    /// South Africa North
    /// 南非北部（约翰内斯堡）
    case southafricanorth = 7

    /// Southeast Asia
    /// 东南亚（新加坡）
    case southeastasia = 8
}

