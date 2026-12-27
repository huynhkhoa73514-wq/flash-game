package
{
   import firebeast.Random;
   
   public class LevelDesign
   {
      
      public static var stage:int;
      
      public static var isQuest:Boolean;
      
      public static var mode:int;
      
      public static var time:int;
      
      public static var interval:Number;
      
      public static var charIsActive:Vector.<Boolean>;
      
      public static var halfEnemies:int;
      
      public static var totalEnemy:int;
      
      public static var nEnemy:int;
      
      public static var waveEnd:Boolean;
      
      public static var hasBoss:Boolean;
      
      public static var bossAppeared:Boolean;
      
      public static var bgId:int;
      
      public static const MODE_KILL:int = 1;
      
      public static const MODE_SUDDENDEATH:int = 2;
      
      public static const MODE_TIMEATTACK:int = 3;
      
      public static const nEnemies:Vector.<Number> = Vector.<Number>([null,15,30,45,60,75,90,105,120,135,150,165,180,195,210,1]);
      
      public static const intervals:Vector.<Number> = Vector.<Number>([null,1.5,1,1,1,1,0.75,0.75,0.75,0.75,0.75,0.75,0.75,0.75,0.75,0.5]);
      
      public static const rewards:Vector.<int> = Vector.<int>([null,2000,3500,5000,7000,9000,11000,13500,16000,18500,21500,24500,27500,31000,35000,40000]);
      
      public static const percents:Array = [null,[null,60,40,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[null,25,50,25,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[null,30,30,30,10,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[null,25,25,20,15,15,0,0,0,0,0,0,0,0,0,0,0,0,0],[null,20,20,15,10,15,20,0,0,0,0,0,0,0,0,0,0,0,0],[null,20,20,15,5,10,15,10,5,0,0,0,0,0,0,0,0,0,0],[null,10,10,10,5,10,15,20,10,10,0,0,0,0,0,0,0,0,0],[null,5,5,5,5,15,10,20,20,10,5,0,0,0,0,0,0,0,0],[null,5,5,5,5,10,10,20,10,15,10,5,0,0,0,0,0,0,0],[null,4,4,4,4,5,4,20,15,10,10,5,15,0,0,0,0,0,0],[null,3,3,3,3,5,3,20,10,15,5,5,12,10,3,0,0,0,0],[null,2,2,2,2,3,3,20,13,10,5,5,15,10,3,5,0,0,0],[null,2,2,2,2,2,2,20,10,15,5,5,10,10,3,5,5,0,0],[null,2,2,2,2,2,3,10,10,10,10,8,10,15,3,5,3,3,0],[null,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]];
      
      public static const questMode:Vector.<int> = Vector.<int>([null,MODE_KILL,MODE_SUDDENDEATH,MODE_KILL,MODE_TIMEATTACK,MODE_SUDDENDEATH,MODE_TIMEATTACK,MODE_KILL,MODE_KILL,MODE_SUDDENDEATH,MODE_KILL,MODE_KILL,MODE_TIMEATTACK,MODE_KILL,MODE_KILL,MODE_SUDDENDEATH,MODE_TIMEATTACK,MODE_TIMEATTACK,MODE_KILL,MODE_SUDDENDEATH,MODE_KILL,MODE_KILL,MODE_KILL,MODE_TIMEATTACK,MODE_KILL,MODE_KILL,MODE_SUDDENDEATH,MODE_TIMEATTACK,MODE_KILL,MODE_KILL,MODE_KILL]);
      
      public static const questNEnemies:Vector.<Number> = Vector.<Number>([null,30,30,10,45,25,35,25,20,20,50,15,35,10,45,20,15,40,30,20,20,15,20,55,20,35,20,35,100,0,0]);
      
      public static const questIntervals:Vector.<Number> = Vector.<Number>([null,0.5,0.1,1,0.2,0.2,0.5,2,2,0.5,0.5,2,0.1,0.1,0.5,1,0.5,0.5,1,0.5,1,0.5,0.75,0.1,1,0.1,0.5,0.1,0.1,1,1]);
      
      public static const questRewards:Vector.<int> = Vector.<int>([null,1000,1000,1750,1750,2500,2500,3500,3500,4500,4500,5500,5500,6750,6750,8000,8000,9250,9250,10750,10750,12250,12250,13750,13750,15500,15500,17500,17500,20000,20000]);
      
      public static const questMaxLevels:Vector.<int> = Vector.<int>([null,1,1,1,1,1,1,2,2,2,2,2,2,2,2,3,3,3,3,3,3,3,3,4,4,4,4,4,4,4,4]);
      
      public static const questTime:Vector.<Number> = Vector.<Number>([null,0,0,0,30,0,40,0,0,0,0,0,30,0,0,0,30,40,0,0,0,0,0,30,0,0,0,30,0,0,0]);
      
      public static const questPercents:Array = [null,[null,0,100,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[null,60,40,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[null,25,50,25,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[null,25,50,25,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[null,0,0,100,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[null,0,0,50,50,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[null,0,50,0,0,50,0,0,0,0,0,0,0,0,0,0,0,0,0],[null,15,25,20,25,15,0,0,0,0,0,0,0,0,0,0,0,0,0],[null,10,20,15,20,15,20,0,0,0,0,0,0,0,0,0,0,0,0],[null,10,20,15,20,15,20,0,0,0,0,0,0,0,0,0,0,0,0],[null,0,0,0,80,0,20,0,0,0,0,0,0,0,0,0,0,0,0],[null,0,0,0,0,0,0,50,50,0,0,0,0,0,0,0,0,0,0],[null,0,0,0,0,0,0,100,0,0,0,0,0,0,0,0,0,0],[null,0,0,0,50,30,20,0,0,0,0,0,0,0,0,0,0,0,0],[null,0,0,0,0,0,0,60,0,20,20,0,0,0,0,0,0,0,0],[null,0,0,15,15,15,15,20,20,0,0,0,0,0,0,0,0,0,0],[null,5,5,5,5,10,10,20,10,15,10,5,0,0,0,0,0,0,0],[null,0,0,0,0,0,0,0,0,100,0,0,0,0,0,0,0,0,0],[null,0,0,0,0,0,0,0,50,0,0,30,20,0,0,0,0,0,0],[null,0,0,0,0,20,20,20,20,5,5,5,5,0,0,0,0,0,0],[null,0,0,0,0,0,0,0,0,0,0,25,25
      ,40,10,0,0,0,0],[null,40,0,0,0,0,0,60,0,0,0,0,0,0,0,0,0,0,0],[null,0,0,0,0,0,0,70,0,0,0,0,0,30,0,0,0,0,0],[null,0,0,0,0,0,0,25,0,25,50,0,0,0,0,0,0,0,0],[null,2,2,2,2,2,2,7,8,15,15,5,10,15,3,5,5,0,0],[null,0,0,20,0,0,0,0,0,30,0,0,0,0,0,50,0,0,0],[null,0,0,0,0,0,0,0,0,0,0,0,0,100,0,0,0,0,0],[null,5,5,5,5,5,5,15,10,15,10,10,10,0,0,0,0,0,0]];
      
      public static const questChars:Array = [null,[true,false,false,false],[true,false,false,false],[false,true,false,false],[true,true,false,false],[true,false,false,false],[true,true,false,false],[false,true,true,false],[false,false,true,false],[true,false,false,false],[false,true,true,false],[false,false,false,true],[true,true,true,true],[false,true,false,false],[false,true,true,false],[true,false,false,false],[false,false,true,true],[true,false,true,false],[false,true,false,true],[true,false,false,false],[false,true,false,false],[true,false,false,true],[false,false,true,false],[true,true,true,true],[false,true,true,true],[true,true,false,false],[true,false,false,false],[true,true,true,true],[false,true,true,true]];
      
      public function LevelDesign()
      {
         super();
      }
      
      public static function init(param1:int, param2:Boolean) : void
      {
         stage = param1;
         isQuest = param2;
         if(!isQuest)
         {
            interval = intervals[stage];
            nEnemy = totalEnemy = nEnemies[stage];
            mode = 0;
         }
         else
         {
            interval = questIntervals[stage];
            nEnemy = totalEnemy = questNEnemies[stage];
            mode = questMode[stage];
            time = questTime[stage];
            charIsActive = Vector.<Boolean>(questChars[stage]);
         }
         halfEnemies = nEnemy / 2;
         waveEnd = false;
         hasBoss = !isQuest && (stage == 3 || stage == 6 || stage == 9 || stage == 12);
         bossAppeared = false;
         if(!isQuest)
         {
            if(stage <= 3)
            {
               bgId = 1;
            }
            else if(stage <= 6)
            {
               bgId = 2;
            }
            else if(stage <= 9)
            {
               bgId = 3;
            }
            else if(stage <= 12)
            {
               bgId = 4;
            }
            else if(stage <= 14)
            {
               bgId = 5;
            }
            else
            {
               bgId = 6;
            }
         }
         else if(stage <= 6)
         {
            bgId = 1;
         }
         else if(stage <= 12)
         {
            bgId = 2;
         }
         else if(stage <= 18)
         {
            bgId = 3;
         }
         else if(stage <= 24)
         {
            bgId = 4;
         }
         else if(stage <= 28)
         {
            bgId = 5;
         }
         else
         {
            bgId = 6;
         }
      }
      
      public static function getEnemyType() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = Random.percent();
         var _loc3_:int = 0;
         _loc1_ = 1;
         while(_loc1_ <= Enemy.VARIANT)
         {
            if(!isQuest)
            {
               _loc3_ += percents[stage][_loc1_];
            }
            else
            {
               _loc3_ += questPercents[stage][_loc1_];
            }
            if(_loc2_ <= _loc3_)
            {
               return _loc1_;
            }
            _loc1_++;
         }
         trace("ERROR");
         return 1;
      }
   }
}

