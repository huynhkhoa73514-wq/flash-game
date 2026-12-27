package firebeast
{
   import flash.net.SharedObject;
   
   public class Data
   {
      
      private static var file:SharedObject;
      
      public static var slot:int;
      
      public static var gold:int;
      
      public static var stageUnlocked:int;
      
      public static var stageCleared:int;
      
      public static var questCleared:Array;
      
      public static var stageToAnimate:int;
      
      public static var questToAnimate:int;
      
      public static var introEnemies:Array;
      
      public static var introUpgrade:Boolean;
      
      public static var introAchievement:Boolean;
      
      public static var introFreeUpgrade:Boolean;
      
      public static var usedFreeUpgrade:Boolean;
      
      public static var introBasic:Boolean;
      
      public static var introRune:Boolean;
      
      public static var introFreeRune:Boolean;
      
      public static var usedFreeRune:Boolean;
      
      public static var introTabNpc:Boolean;
      
      public static var introGhost:Boolean;
      
      public static var introSkill1:Boolean;
      
      public static var introSkill2:Boolean;
      
      public static var introNpc:Array;
      
      public static var introQuality:Boolean;
      
      public static var introCamera:Boolean;
      
      public static var endingPlayed:Boolean;
      
      public static var likedFbFacebook:Boolean;
      
      public static var likedSpFacebook:Boolean;
      
      public static var followedFbTwitter:Boolean;
      
      public static var followedSpTwitter:Boolean;
      
      public static var visitedSpWeb:Boolean;
      
      public static const version:String = "1.0";
      
      public static const nSlot:int = 3;
      
      public function Data()
      {
         super();
      }
      
      public static function open(param1:int) : void
      {
         slot = param1;
         file = SharedObject.getLocal("mightyknight" + version + slot);
      }
      
      public static function create() : void
      {
         var _loc1_:int = 0;
         gold = 0;
         stageUnlocked = 1;
         stageCleared = 0;
         questCleared = [];
         _loc1_ = _loc1_;
         while(_loc1_ <= 30)
         {
            questCleared[_loc1_] = false;
            _loc1_++;
         }
         stageToAnimate = 0;
         questToAnimate = 0;
         introEnemies = [];
         _loc1_ = 1;
         while(_loc1_ <= Enemy.VARIANT)
         {
            introEnemies[_loc1_] = false;
            _loc1_++;
         }
         introUpgrade = false;
         introAchievement = false;
         introFreeUpgrade = false;
         usedFreeUpgrade = false;
         introBasic = false;
         introRune = false;
         introFreeRune = false;
         usedFreeRune = false;
         introTabNpc = false;
         introGhost = false;
         introSkill1 = false;
         introSkill2 = false;
         introQuality = false;
         introCamera = false;
         endingPlayed = false;
         introNpc = [];
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            introNpc[_loc1_] = false;
            _loc1_++;
         }
         likedFbFacebook = false;
         likedSpFacebook = false;
         followedFbTwitter = false;
         followedSpTwitter = false;
         visitedSpWeb = false;
         StatusHero.create();
         StatusNpc.create();
         Achievement.create();
      }
      
      public static function save() : void
      {
         var _loc1_:int = 0;
         file.data.gold = gold;
         file.data.stageUnlocked = stageUnlocked;
         file.data.stageCleared = stageCleared;
         file.data.questCleared = questCleared;
         file.data.stageToAnimate = stageToAnimate;
         file.data.questToAnimate = questToAnimate;
         file.data.introEnemies = introEnemies;
         file.data.introUpgrade = introUpgrade;
         file.data.introAchievement = introAchievement;
         file.data.introFreeUpgrade = introFreeUpgrade;
         file.data.usedFreeUpgrade = usedFreeUpgrade;
         file.data.introBasic = introBasic;
         file.data.introRune = introRune;
         file.data.introFreeRune = introFreeRune;
         file.data.usedFreeRune = usedFreeRune;
         file.data.introTabNpc = introTabNpc;
         file.data.introGhost = introGhost;
         file.data.introSkill1 = introSkill1;
         file.data.introSkill2 = introSkill2;
         file.data.introQuality = introQuality;
         file.data.introCamera = introCamera;
         file.data.endingPlayed = endingPlayed;
         file.data.introNpc = introNpc;
         file.data.likedFbFacebook = likedFbFacebook;
         file.data.likedSpFacebook = likedSpFacebook;
         file.data.followedFbTwitter = followedFbTwitter;
         file.data.followedSpTwitter = followedSpTwitter;
         file.data.visitedSpWeb = visitedSpWeb;
         StatusHero.save(file);
         StatusNpc.save(file);
         Achievement.save(file);
      }
      
      public static function load() : void
      {
         var _loc1_:int = 0;
         gold = file.data.gold;
         stageUnlocked = file.data.stageUnlocked;
         stageCleared = file.data.stageCleared;
         questCleared = file.data.questCleared;
         stageToAnimate = file.data.stageToAnimate;
         questToAnimate = file.data.questToAnimate;
         introEnemies = file.data.introEnemies;
         introUpgrade = file.data.introUpgrade;
         introAchievement = file.data.introAchievement;
         introFreeUpgrade = file.data.introFreeUpgrade;
         usedFreeUpgrade = file.data.usedFreeUpgrade;
         introBasic = file.data.introBasic;
         introRune = file.data.introRune;
         introFreeRune = file.data.introFreeRune;
         usedFreeRune = file.data.usedFreeRune;
         introTabNpc = file.data.introTabNpc;
         introGhost = file.data.introGhost;
         introSkill1 = file.data.introSkill1;
         introSkill2 = file.data.introSkill2;
         introQuality = file.data.introQuality;
         introCamera = file.data.introCamera;
         endingPlayed = file.data.endingPlayed;
         introNpc = file.data.introNpc;
         likedFbFacebook = file.data.likedFbFacebook;
         likedSpFacebook = file.data.likedSpFacebook;
         followedFbTwitter = file.data.followedFbTwitter;
         followedSpTwitter = file.data.followedSpTwitter;
         visitedSpWeb = file.data.visitedSpWeb;
         StatusHero.load(file);
         StatusNpc.load(file);
         Achievement.load(file);
      }
      
      public static function clear() : void
      {
         file.clear();
      }
      
      public static function incGold(param1:int) : void
      {
         gold += param1;
         Achievement.incValue(17,param1);
      }
      
      public static function clearStage(param1:int) : void
      {
         if(param1 == stageUnlocked && param1 > stageCleared)
         {
            stageToAnimate = param1;
            Achievement.incValue(21);
         }
         save();
      }
      
      public static function clearQuest(param1:int) : void
      {
         if(!questCleared[param1])
         {
            questToAnimate = param1;
         }
         save();
      }
      
      public static function get numberQuestCleared() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 1;
         while(_loc2_ <= 30)
         {
            if(questCleared[_loc2_])
            {
               _loc1_++;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public static function hasSavedGame() : Boolean
      {
         return file.size > 0;
      }
      
      public static function isLatestVersion() : Boolean
      {
         return file.data.version == version;
      }
   }
}

