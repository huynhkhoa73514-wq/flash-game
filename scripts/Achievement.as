package
{
   import com.newgrounds.API;
   import firebeast.Data;
   import flash.net.SharedObject;
   
   public class Achievement
   {
      
      private static var curValues:Array;
      
      public static var unlocked:Array;
      
      public static var claimed:Array;
      
      public static const QTY:int = 40;
      
      public static const values:Vector.<int> = Vector.<int>([0,500,100,50,0,25,1000,0,10,10,10,10,15,0,0,0,0,100000,0,0,0,5,0,0,0,30,0,5,50,25,0,0,0,0,0,100,100,100,100,100,100]);
      
      public static const titles:Vector.<String> = Vector.<String>(["","Monster Parade","Rock and Roll","Shield of Justice","Coup D\'Etat","Best Friend","Infinity Blow","Let\'s Talk About Life","Psycho Mode V2","Big Bang","Coup de grace","Ultraprecise","Potion of Life","No Pork At All","Cremation Complete","Attack on Giant","Spirited Anyway","Moneyman","Man of Jungle","Lone Wolf","Guerilla Trooper","Like A Sir!","Super Fellows","Rune Master","One of A Kind","Rune Addict","Careful Player","Code Red","Doom Dee Dee","Juggernaut","Tie of Panic","Shades of Geddon","Polar Jetpack","Bois Bow Arc","Zombo Device","Wild Barbarian","Rouge Mystery","Silent Archer","Counter Slash","GG Slash","Warning Shot"]);
      
      public static const descriptions:Vector.<String> = Vector.<String>(["","Hero slayed " + values[1] + " enemies.","Hero rolled " + values[2] + " times.","Hero blocked " + values[3] + " attacks.","Complete monster journal.","Poke " + values[5] + " ghosts.","Hero attacked " + values[6] + " times.","Complete a campaign with perfect HP on hero.","Stop moving around for " + values[8] + " seconds.","Get " + values[9] + " attack up orb.","Get " + values[10] + " speed up orb.","Get " + values[11] + " block up orb.","Get " + values[12] + " heal orb.","Defeat 1st miniboss.","Defeat 2nd miniboss.","Defeat 3rd miniboss.","Defeat 4th miniboss.","Collect " + values[17] + " gold.","Unlock the Barbarian.","Unlock the Rogue.","Unlock the Archer.","Clear " + values[21] + " stages.","All NPC full upgrade.","Purchase all max runes.","Hero full upgrade.","Purchase " + values[25] + " runes.","Take a peek at the instruction page.","A little cash for the fallen heroes :)","Cast " + values[28] + " times Spirit Wave."
      ,"Cast " + values[29] + " times Hurricane Blade.","Get this item from ghost, only if you are lucky!","Get this item from ghosts, only if you are lucky!","Get this item from ghosts, only if you are lucky!","Get this item from ghosts, only if you are lucky!","Get this item from ghosts, only if you are lucky!","Barbarian slayed " + values[35] + " enemies.","Rogue slayed " + values[36] + " enemies.","Archer slayed " + values[37] + " enemies.","Barbarian used ultimate skill " + values[38] + " times.","Rogue used ultimate skill " + values[39] + " times.","Archer used ultimate skill " + values[40] + " times."]);
      
      public static const rewards:Vector.<int> = Vector.<int>([0,10000,5000,5000,10000,5000,5000,2500,2500,5000,5000,5000,5000,2500,5000,7500,10000,10000,2500,2500,2500,10000,10000,10000,10000,5000,1000,2500,5000,5000,15000,15000,15000,15000,15000,10000,10000,10000,10000,10000,10000]);
      
      public function Achievement()
      {
         super();
      }
      
      public static function create() : void
      {
         var _loc1_:int = 0;
         unlocked = [];
         claimed = [];
         curValues = [];
         _loc1_ = 0;
         while(_loc1_ <= QTY)
         {
            unlocked[_loc1_] = false;
            claimed[_loc1_] = false;
            curValues[_loc1_] = 0;
            _loc1_++;
         }
      }
      
      public static function save(param1:SharedObject) : void
      {
         var _loc2_:int = 0;
         param1.data.achUnlocked = [];
         param1.data.achClaimed = [];
         param1.data.achCurValues = [];
         _loc2_ = 0;
         while(_loc2_ <= QTY)
         {
            param1.data.achUnlocked[_loc2_] = unlocked[_loc2_];
            param1.data.achClaimed[_loc2_] = claimed[_loc2_];
            param1.data.achCurValues[_loc2_] = curValues[_loc2_];
            _loc2_++;
         }
      }
      
      public static function load(param1:SharedObject) : void
      {
         var _loc2_:int = 0;
         unlocked = [];
         claimed = [];
         curValues = [];
         _loc2_ = 0;
         while(_loc2_ <= QTY)
         {
            unlocked[_loc2_] = param1.data.achUnlocked[_loc2_];
            claimed[_loc2_] = param1.data.achClaimed[_loc2_];
            curValues[_loc2_] = param1.data.achCurValues[_loc2_];
            _loc2_++;
         }
      }
      
      public static function unlock(param1:int) : void
      {
         if(!unlocked[param1])
         {
            unlocked[param1] = true;
            Main.initNtAchievement(param1);
            Data.save();
            if(numberUnlocked == QTY)
            {
               API.unlockMedal("Victorious Knight");
            }
         }
      }
      
      public static function claim(param1:int) : void
      {
         claimed[param1] = true;
         Data.gold += rewards[param1];
         Data.save();
      }
      
      public static function incValue(param1:int, param2:int = 1) : void
      {
         curValues[param1] += param2;
         if(curValues[param1] >= values[param1])
         {
            unlock(param1);
         }
      }
      
      public static function get numberUnlocked() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 1;
         while(_loc2_ <= QTY)
         {
            if(unlocked[_loc2_])
            {
               _loc1_++;
            }
            _loc2_++;
         }
         return _loc1_;
      }
   }
}

