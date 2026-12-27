package
{
   import firebeast.CustomTimer;
   import firebeast.Random;
   import flash.events.TimerEvent;
   
   public class NpcArcher extends Npc
   {
      
      public var eblock_mc:EBlock;
      
      public var eregen_mc:ERegen;
      
      public var eheal_mc:EHeal;
      
      public var estatup_mc:EStatUp;
      
      public var eexplosion_mc:EExplosion;
      
      public var headshotMultiplier:Number;
      
      public var headshotChance:int;
      
      public var headshotCooldown:Number;
      
      public var superVisionRange:int;
      
      public var rapidShotMinDamage:int;
      
      public var rapidShotMaxDamage:int;
      
      public var rapidShotHit:int;
      
      private var cntRapidShot:int;
      
      public var headshotDelayed:Boolean;
      
      public var tmHeadshot:CustomTimer;
      
      public function NpcArcher()
      {
         super(TYPE_ARCHER);
         this.headshotMultiplier = StatusNpc.currentValueOf(TYPE_ARCHER,StatusNpc.STAT_HEADSHOT,0);
         this.headshotChance = StatusNpc.currentValueOf(TYPE_ARCHER,StatusNpc.STAT_HEADSHOT,1);
         this.headshotCooldown = StatusNpc.currentValueOf(TYPE_ARCHER,StatusNpc.STAT_HEADSHOT,2);
         this.superVisionRange = StatusNpc.currentValueOf(TYPE_ARCHER,StatusNpc.STAT_SUPER_VISION);
         this.rapidShotMinDamage = StatusNpc.currentValueOf(TYPE_ARCHER,StatusNpc.STAT_RAPID_SHOT,0);
         this.rapidShotMaxDamage = StatusNpc.currentValueOf(TYPE_ARCHER,StatusNpc.STAT_RAPID_SHOT,1);
         this.rapidShotHit = StatusNpc.currentValueOf(TYPE_ARCHER,StatusNpc.STAT_RAPID_SHOT,2);
         this.headshotDelayed = false;
         tmAttack = new CustomTimer(1500,1);
         tmAttack.addEventListener(TimerEvent.TIMER_COMPLETE,tmAttackComplete,false,0,true);
         this.tmHeadshot = new CustomTimer(this.headshotCooldown * 1000,1);
         this.tmHeadshot.addEventListener(TimerEvent.TIMER_COMPLETE,this.tmHeadshotComplete,false,0,true);
      }
      
      override public function destroy() : void
      {
         if(destroyed)
         {
            return;
         }
         this.tmHeadshot.stop();
         this.tmHeadshot.removeEventListener(TimerEvent.TIMER_COMPLETE,this.tmHeadshotComplete);
         this.tmHeadshot = null;
         super.destroy();
      }
      
      private function tmHeadshotComplete(param1:TimerEvent) : void
      {
         this.headshotDelayed = false;
      }
      
      override public function ulti() : void
      {
         this.cntRapidShot = 0;
         super.ulti();
      }
      
      public function incRapidShotHit() : void
      {
         ++this.cntRapidShot;
      }
      
      public function checkUltiLoop() : void
      {
         if(this.cntRapidShot < this.rapidShotHit)
         {
            gotoAndPlay("ulti_loop");
         }
      }
      
      public function get rapidShotDamage() : int
      {
         return Random.integer(this.rapidShotMinDamage,this.rapidShotMaxDamage);
      }
      
      public function isHighRapidShotDamage(param1:int) : Boolean
      {
         var _loc2_:int = this.rapidShotMinDamage + (this.rapidShotMaxDamage - this.rapidShotMinDamage) / 2;
         return param1 > _loc2_;
      }
   }
}

