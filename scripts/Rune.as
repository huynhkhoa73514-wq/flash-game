package
{
   public class Rune
   {
      
      public static var regenPercentage:Number;
      
      public static var regenTime:Number;
      
      public static var immortalMultiplier:Number;
      
      public static var strengthMultiplier:Number;
      
      public static var vitalityMultiplier:Number;
      
      public static var giftsChanceBonus:int;
      
      public static const VARIANT:int = 5;
      
      public static const STRENGTH:int = 1;
      
      public static const VITALITY:int = 2;
      
      public static const REGEN:int = 3;
      
      public static const GIFTS:int = 4;
      
      public static const IMMORTAL:int = 5;
      
      public static const maxLevel:int = 3;
      
      public static const names:Vector.<String> = Vector.<String>([null,"Rune of Ares","Rune of Helios","Rune of Gaia","Rune of Midas","Rune of Hades"]);
      
      public static const descriptions:Vector.<String> = Vector.<String>([null,"Increase base damage.","Increase base health.","Cast health regeneration.","Increase ghost spawns rate.","Cast resurrection on hero."]);
      
      private static const prices:Array = [null,[0,1000,2000,5000],[0,800,2400,4000],[0,600,1800,3000],[0,400,1200,2000],[0,1200,3600,6000]];
      
      public static const values:Array = [null,[null,0.15,0.3,0.5],[null,0.15,0.3,0.5],[null,[0.2,0.5],[0.4,0.5],[0.6,0.5]],[null,5,10,15],[null,0.25,0.5,1]];
      
      public static var levels:Vector.<int> = Vector.<int>([0,0,0,0,0,0]);
      
      public function Rune()
      {
         super();
      }
      
      public static function init() : void
      {
         if(levels[STRENGTH] != 0)
         {
            strengthMultiplier = values[STRENGTH][levels[STRENGTH]];
         }
         else
         {
            strengthMultiplier = 0;
         }
         if(levels[VITALITY] != 0)
         {
            vitalityMultiplier = values[VITALITY][levels[VITALITY]];
         }
         else
         {
            vitalityMultiplier = 0;
         }
         if(levels[REGEN] != 0)
         {
            regenPercentage = values[REGEN][levels[REGEN]][0];
            regenTime = values[REGEN][levels[REGEN]][1];
         }
         else
         {
            regenPercentage = 0;
            regenTime = 0;
         }
         if(levels[GIFTS] != 0)
         {
            giftsChanceBonus = values[GIFTS][levels[GIFTS]];
         }
         else
         {
            giftsChanceBonus = 0;
         }
         if(levels[IMMORTAL] != 0)
         {
            immortalMultiplier = values[IMMORTAL][levels[IMMORTAL]];
         }
         else
         {
            immortalMultiplier = 0;
         }
      }
      
      public static function resetLevels() : void
      {
         var _loc1_:int = 1;
         while(_loc1_ <= VARIANT)
         {
            levels[_loc1_] = 0;
            _loc1_++;
         }
      }
      
      public static function incLevel(param1:int) : void
      {
         ++levels[param1];
      }
      
      public static function levelOf(param1:int) : int
      {
         return levels[param1];
      }
      
      public static function priceOf(param1:int, param2:int) : int
      {
         return prices[param1][param2];
      }
      
      public static function effectOf(param1:int) : String
      {
         var _loc2_:String = null;
         switch(param1)
         {
            case STRENGTH:
               _loc2_ = "Dmg +" + strengthMultiplier * 100 + "%";
               break;
            case VITALITY:
               _loc2_ = "Max HP +" + vitalityMultiplier * 100 + "%";
               break;
            case REGEN:
               _loc2_ = "Regen " + regenPercentage * 2 + "% of HP / sec";
               break;
            case GIFTS:
               _loc2_ = "Ghost rate +" + giftsChanceBonus + "%";
               break;
            case IMMORTAL:
               _loc2_ = "Restore " + immortalMultiplier * 100 + "% of HP";
         }
         return "Effect: " + _loc2_;
      }
   }
}

