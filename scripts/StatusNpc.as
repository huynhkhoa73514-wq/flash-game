package
{
   import flash.net.SharedObject;
   
   public class StatusNpc
   {
      
      public static var limitLevel:int;
      
      public static var levels:Array;
      
      public static const TYPE_BARBARIAN:int = 1;
      
      public static const TYPE_ASSASSIN:int = 2;
      
      public static const TYPE_ARCHER:int = 3;
      
      public static const STATUS:int = 1;
      
      public static const SKILL_1:int = 2;
      
      public static const SKILL_2:int = 3;
      
      public static const SKILL_3:int = 4;
      
      public static const STAT_HEALTH:int = 1;
      
      public static const STAT_DAMAGE:int = 2;
      
      public static const STAT_BLOCK:int = 3;
      
      public static const STAT_SPEED:int = 4;
      
      public static const STAT_TWIST_BLADE:int = 5;
      
      public static const STAT_FURY_AURA:int = 6;
      
      public static const STAT_TOMAHAWK:int = 7;
      
      public static const STAT_DUAL_HIT:int = 5;
      
      public static const STAT_PICKPOCKET:int = 6;
      
      public static const STAT_SHADOW_RAID:int = 7;
      
      public static const STAT_HEADSHOT:int = 5;
      
      public static const STAT_SUPER_VISION:int = 6;
      
      public static const STAT_RAPID_SHOT:int = 7;
      
      public static const unlockStage:Vector.<int> = Vector.<int>([null,2,4,6]);
      
      public static const maxLevel:int = 5;
      
      public static const names:Vector.<String> = Vector.<String>([null,"Marcus Axesoul","Desmond Daggerswift","Ralph Archranger"]);
      
      public static const titles:Array = [null,[null,"Wild Instinct","Twist Blade","Brutality","Tomahawk"],[null,"Super Sense","Swordplay","Pickpocket","Shadow Raid"],[null,"Art of War","Headshot","Super Vision","Rapid Shot"]];
      
      public static const descriptions:Array = [null,[null,"Increase base status, focuses in Vitality.","Counter attacks with a familiar spinning move.","Grows stronger for a while as the loss of HP.","Execute a very powerful deadly smash."],[null,"Increase base status, focuses in Agility.","The way of cheating, hit twice at once.","Steal like a mouse, get rich faster.","Execute raid of slashes in a glimpse."],[null,"Increase base status, focuses in Damage.","A better aim for a chance of critical hit.","The result of peeking, increase attack range.","Shoot arrows in burst mode. Pew pew pew!"]];
      
      private static const values:Array = [null,[null,[1250,2500,5000,10000,20000,40000],[[35,55],[70,110],[140,220],[280,440],[560,880],[1120,1760]],[5,8,11,14,17,20],[2.5,3,3.5,4,4.5,5],[[35,55,10,1.75],[70,110,25,2],[140,220,25,1.75],[280,440,25,1.5],[560,880,25,1.25],[1120,1760,25,1]],[20,30,40,50,60,70],[[350,550],[700,1100],[1400,2200],[2800,4400],[5600,8800],[11200,17600]]],[null,[700,1400,2800,5600,11200,22400],[[25,35],[50,70],[100,140],[200,280],[400,560],[800,1120]],[25,35,45,55,65,75],[4,4.5,5,5.5,6,6.5],[[5,2.25],[10,1.5],[20,1.25],[30,1],[40,0.75],[50,0.5]],[0,10,20,30,40,50],[[15,45],[30,90],[60,180],[120,360],[240,720],[480,1440]]],[null,[600,1200,2400,4800,9600,19200],[[45,75],[90,150],[180,300],[360,600],[720,1200],[1440,2400]],[15,20,25,30,35,40],[2,2.5,3,3.5,4,4.5],[[1.25,25,3],[1.5,25,2.5],[1.75,25,2.25],[2,25,2],[2.25,25,1.75],[2.5,25,1.5]],[150,210,270,330,390,450],[[30,50,10],[60,100,10],[120,200,10],[240,400,10],[480,800,10],[960,1600,10]]]];
      
      private static const prices:Array = [null,[null,[0,2150,6450,19350,38700,77400],[0,1300,3900,11700,23400,46800],[0,975,2925,8775,17550,35100],[0,1725,5175,15525,31050,62100]],[null,[0,2150,6450,19350,38700,77400],[0,1300,3900,11700,23400,46800],[0,975,2925,8775,17550,35100],[0,1725,5175,15525,31050,62100]],[null,[0,2150,6450,19350,38700,77400],[0,1300,3900,11700,23400,46800],[0,975,2925,8775,17550,35100],[0,1725,5175,15525,31050,62100]]];
      
      public function StatusNpc()
      {
         super();
      }
      
      public static function create() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         levels = [];
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            levels[_loc1_] = [];
            _loc2_ = 1;
            while(_loc2_ <= 4)
            {
               levels[_loc1_][_loc2_] = 0;
               _loc2_++;
            }
            _loc1_++;
         }
         limitLevel = maxLevel;
      }
      
      public static function save(param1:SharedObject) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         param1.data.npcLevels = [];
         _loc2_ = 1;
         while(_loc2_ <= 3)
         {
            param1.data.npcLevels[_loc2_] = [];
            _loc3_ = 1;
            while(_loc3_ <= 4)
            {
               param1.data.npcLevels[_loc2_][_loc3_] = levels[_loc2_][_loc3_];
               _loc3_++;
            }
            _loc2_++;
         }
      }
      
      public static function load(param1:SharedObject) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         levels = [];
         _loc2_ = 1;
         while(_loc2_ <= 3)
         {
            levels[_loc2_] = [];
            _loc3_ = 1;
            while(_loc3_ <= 4)
            {
               levels[_loc2_][_loc3_] = param1.data.npcLevels[_loc2_][_loc3_];
               _loc3_++;
            }
            _loc2_++;
         }
         limitLevel = maxLevel;
      }
      
      public static function upgrade(param1:int, param2:int) : void
      {
         var _loc5_:int = 0;
         ++levels[param1][param2];
         var _loc3_:Boolean = true;
         var _loc4_:int = 1;
         while(_loc4_ <= 3)
         {
            _loc5_ = 1;
            while(_loc5_ <= 4)
            {
               if(!isMax(_loc4_,_loc5_))
               {
                  _loc3_ = false;
                  break;
               }
               _loc5_++;
            }
            _loc4_++;
         }
         if(_loc3_)
         {
            Achievement.unlock(22);
         }
      }
      
      public static function levelOf(param1:int, param2:int) : int
      {
         var _loc3_:int = int(levels[param1][param2]);
         if(_loc3_ > limitLevel)
         {
            _loc3_ = limitLevel;
         }
         return _loc3_;
      }
      
      public static function priceOf(param1:int, param2:int, param3:int) : int
      {
         return prices[param1][param2][param3];
      }
      
      public static function isMax(param1:int, param2:int) : Boolean
      {
         return levels[param1][param2] == maxLevel;
      }
      
      public static function currentValueOf(param1:int, param2:int, param3:int = -1) : Number
      {
         var _loc4_:int = 0;
         if(param2 <= STAT_SPEED)
         {
            _loc4_ = int(levels[param1][STATUS]);
         }
         else
         {
            _loc4_ = int(levels[param1][param2 - 3]);
         }
         if(_loc4_ > limitLevel)
         {
            _loc4_ = limitLevel;
         }
         if(param3 != -1)
         {
            return values[param1][param2][_loc4_][param3];
         }
         return values[param1][param2][_loc4_];
      }
      
      public static function setLimitLevel(param1:int) : void
      {
         limitLevel = param1;
      }
   }
}

