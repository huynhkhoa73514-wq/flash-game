package
{
   import firebeast.CustomTimer;
   import firebeast.Random;
   import flash.display.MovieClip;
   import flash.events.TimerEvent;
   
   public class NpcAssassin extends Npc
   {
      
      public var eblock_mc:EBlock;
      
      public var eregen_mc:ERegen;
      
      public var eheal_mc:EHeal;
      
      public var estatup_mc:EStatUp;
      
      public var ikNode_1:MovieClip;
      
      public var eexplosion_mc:EExplosion;
      
      public var dualHitChance:int;
      
      public var dualHitCooldown:Number;
      
      public var pickpocketChance:int;
      
      public var shadowRaidMinDamage:int;
      
      public var shadowRaidMaxDamage:int;
      
      private var dualHitDelayed:Boolean;
      
      private var tmDualHit:CustomTimer;
      
      public function NpcAssassin()
      {
         super(TYPE_ASSASSIN);
         this.dualHitChance = StatusNpc.currentValueOf(TYPE_ASSASSIN,StatusNpc.STAT_DUAL_HIT,0);
         this.dualHitCooldown = StatusNpc.currentValueOf(TYPE_ASSASSIN,StatusNpc.STAT_DUAL_HIT,1);
         this.pickpocketChance = StatusNpc.currentValueOf(TYPE_ASSASSIN,StatusNpc.STAT_PICKPOCKET);
         this.shadowRaidMinDamage = StatusNpc.currentValueOf(TYPE_ASSASSIN,StatusNpc.STAT_SHADOW_RAID,0);
         this.shadowRaidMaxDamage = StatusNpc.currentValueOf(TYPE_ASSASSIN,StatusNpc.STAT_SHADOW_RAID,1);
         this.dualHitDelayed = false;
         tmAttack = new CustomTimer(750,1);
         tmAttack.addEventListener(TimerEvent.TIMER_COMPLETE,tmAttackComplete,false,0,true);
         if(StatusNpc.levelOf(StatusNpc.TYPE_ASSASSIN,StatusNpc.SKILL_1) > 0)
         {
            this.tmDualHit = new CustomTimer(this.dualHitCooldown * 1000,1);
            this.tmDualHit.addEventListener(TimerEvent.TIMER_COMPLETE,this.tmDualHitComplete,false,0,true);
         }
      }
      
      override public function destroy() : void
      {
         if(this.tmDualHit != null)
         {
            this.tmDualHit.stop();
            this.tmDualHit.removeEventListener(TimerEvent.TIMER_COMPLETE,this.tmDualHitComplete);
            this.tmDualHit = null;
         }
         super.destroy();
      }
      
      override public function attack() : void
      {
         try
         {
            if(!attackDelayed)
            {
               attackDelayed = true;
               if(StatusNpc.levelOf(StatusNpc.TYPE_ASSASSIN,StatusNpc.SKILL_1) > 0 && !this.dualHitDelayed && Random.successionRate(this.dualHitChance))
               {
                  this.dualHitDelayed = true;
                  if(this.tmDualHit != null)
                  {
                     this.tmDualHit.reset();
                     this.tmDualHit.start();
                  }
                  changeState("special");
               }
               else
               {
                  changeState("attack_" + Random.integer(1,2));
               }
               tmAttack.reset();
               tmAttack.start();
            }
         }
         catch(e:Error)
         {
         }
      }
      
      private function tmDualHitComplete(param1:TimerEvent) : void
      {
         this.dualHitDelayed = false;
      }
      
      public function get shadowRaidDamage() : int
      {
         return Random.integer(this.shadowRaidMinDamage,this.shadowRaidMaxDamage);
      }
      
      public function isHighShadowRaidDamage(param1:int) : Boolean
      {
         var _loc2_:int = this.shadowRaidMinDamage + (this.shadowRaidMaxDamage - this.shadowRaidMinDamage) / 2;
         return param1 > _loc2_;
      }
   }
}

