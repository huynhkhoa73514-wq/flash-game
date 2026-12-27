package firebeast
{
   import flash.display.Stage;
   import flash.events.KeyboardEvent;
   
   public class Cheat
   {
      
      private static var cheatActive:Vector.<Boolean>;
      
      private static var curLetters:Vector.<int>;
      
      private static var lastChar:String;
      
      private static const cheatLetters:Vector.<String> = Vector.<String>(["INFHP","GOLD","STAGE","DMG"]);
      
      public function Cheat()
      {
         super();
      }
      
      public static function init(param1:Stage) : void
      {
         lastChar = "";
         curLetters = Vector.<int>([]);
         cheatActive = Vector.<Boolean>([]);
         var _loc2_:int = 0;
         while(_loc2_ < cheatLetters.length)
         {
            curLetters[_loc2_] = 0;
            cheatActive[_loc2_] = false;
            _loc2_++;
         }
         param1.addEventListener(KeyboardEvent.KEY_DOWN,keyDownHandler);
      }
      
      private static function keyDownHandler(param1:KeyboardEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:String = String.fromCharCode(param1.keyCode);
         if(_loc2_ != lastChar)
         {
            _loc3_ = 0;
            while(_loc3_ < cheatLetters.length)
            {
               if(_loc2_ == cheatLetters[_loc3_].charAt(curLetters[_loc3_]))
               {
                  if(++curLetters[_loc3_] >= cheatLetters[_loc3_].length)
                  {
                     curLetters[_loc3_] = 0;
                     activate(cheatLetters[_loc3_]);
                  }
               }
               else
               {
                  curLetters[_loc3_] = 0;
               }
               _loc3_++;
            }
         }
      }
      
      private static function activate(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = cheatLetters.indexOf(param1);
         curLetters[_loc2_] = 0;
         switch(param1)
         {
            case "INFHP":
               cheatActive[_loc2_] = !cheatActive[_loc2_];
               break;
            case "GOLD":
               Data.gold += 100000;
               break;
            case "STAGE":
               Data.stageUnlocked = 15;
               Data.stageCleared = 14;
               _loc3_ = 1;
               while(_loc3_ <= Enemy.VARIANT)
               {
                  Data.introEnemies[_loc3_] = true;
                  _loc3_++;
               }
               Data.introUpgrade = true;
               Data.introAchievement = true;
               Data.introFreeUpgrade = true;
               Data.usedFreeUpgrade = true;
               Data.introBasic = true;
               Data.introRune = true;
               Data.introFreeRune = true;
               Data.usedFreeRune = true;
               Data.introTabNpc = true;
               Data.introGhost = true;
               Data.introSkill1 = true;
               Data.introSkill2 = true;
               _loc3_ = 1;
               while(_loc3_ <= 3)
               {
                  Data.introNpc[_loc3_] = true;
                  _loc3_++;
               }
               break;
            case "DMG":
               cheatActive[_loc2_] = !cheatActive[_loc2_];
         }
      }
      
      public static function isActive(param1:String) : Boolean
      {
         return cheatActive[cheatLetters.indexOf(param1)];
      }
   }
}

