package
{
   import flash.net.SharedObject;
   
   public class StatusHero
   {
      
      public static var limitLevel:int;
      
      public static var levels:Array;
      
      public static const HEALTH:int = 1;
      
      public static const DAMAGE:int = 2;
      
      public static const BLOCK:int = 3;
      
      public static const SPEED:int = 4;
      
      public static const quantity:int = 4;
      
      public static const maxLevel:int = 5;
      
      public static const titles:Vector.<String> = Vector.<String>([null,"Life Armor","Fantasy Sword","Dodge Shield","Traverse Boots"]);
      
      public static const descriptions:Vector.<String> = Vector.<String>([null,"A set of fancy armor for your protection.","Introducing the like a boss latest sword.","Makes the word BLOCK appear more often.","Zig and zag like that awesome spirit."]);
      
      private static const values:Array = [null,[800,1600,3200,6400,12800,25600],[[65,90],[120,180],[240,360],[480,720],[960,1440],[1920,2880]],[12,14,16,18,20,22],[3.25,3.5,3.75,4,4.25,4.5]];
      
      private static const prices:Array = [null,[0,1750,5250,15750,31500,63000],[0,2500,7500,22500,45000,90000],[0,1325,4125,12375,24750,49500],[0,2175,6525,19575,39150,78300]];
      
      public function StatusHero()
      {
         super();
      }
      
      public static function create() : void
      {
         var _loc1_:int = 0;
         levels = [];
         _loc1_ = 0;
         while(_loc1_ <= quantity)
         {
            levels[_loc1_] = 0;
            _loc1_++;
         }
         limitLevel = maxLevel;
      }
      
      public static function save(param1:SharedObject) : void
      {
         var _loc2_:int = 0;
         param1.data.heroLevels = [];
         _loc2_ = 0;
         while(_loc2_ <= quantity)
         {
            param1.data.heroLevels[_loc2_] = levels[_loc2_];
            _loc2_++;
         }
      }
      
      public static function load(param1:SharedObject) : void
      {
         var _loc2_:int = 0;
         levels = [];
         _loc2_ = 0;
         while(_loc2_ <= quantity)
         {
            levels[_loc2_] = param1.data.heroLevels[_loc2_];
            _loc2_++;
         }
         limitLevel = maxLevel;
      }
      
      public static function upgrade(param1:int) : void
      {
         ++levels[param1];
         var _loc2_:Boolean = true;
         var _loc3_:int = 1;
         while(_loc3_ <= 4)
         {
            if(!isMax(_loc3_))
            {
               _loc2_ = false;
               break;
            }
            _loc3_++;
         }
         if(_loc2_)
         {
            Achievement.unlock(24);
         }
      }
      
      public static function levelOf(param1:int) : int
      {
         var _loc2_:int = int(levels[param1]);
         if(_loc2_ > limitLevel)
         {
            _loc2_ = limitLevel;
         }
         return _loc2_;
      }
      
      public static function priceOf(param1:int, param2:int) : int
      {
         return prices[param1][param2];
      }
      
      public static function isMax(param1:int) : Boolean
      {
         return levels[param1] == maxLevel;
      }
      
      public static function currentValueOf(param1:int, param2:int = -1) : Number
      {
         var _loc3_:int = int(levels[param1]);
         if(_loc3_ > limitLevel)
         {
            _loc3_ = limitLevel;
         }
         if(param2 != -1)
         {
            return values[param1][_loc3_][param2];
         }
         return values[param1][_loc3_];
      }
      
      public static function setLimitLevel(param1:int) : void
      {
         limitLevel = param1;
      }
   }
}

