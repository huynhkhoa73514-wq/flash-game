package
{
   import firebeast.CustomTimer;
   import firebeast.Random;
   import flash.events.TimerEvent;
   
   public class NpcBarbarian extends Npc
   {
      
      public var eblock_mc:EBlock;
      
      public var eregen_mc:ERegen;
      
      public var eheal_mc:EHeal;
      
      public var estatup_mc:EStatUp;
      
      public var eexplosion_mc:EExplosion;
      
      public var tmTwistBlade:CustomTimer;
      
      public var twistBladeDelayed:Boolean;
      
      public var twistBladeMinDamage:int;
      
      public var twistBladeMaxDamage:int;
      
      public var twistBladeChance:int;
      
      public var twistBladeCooldown:Number;
      
      public var furyAuraBonusDamage:int;
      
      public var tomahawkMinDamage:int;
      
      public var tomahawkMaxDamage:int;
      
      public function NpcBarbarian()
      {
         super(TYPE_BARBARIAN);
         this.twistBladeMinDamage = StatusNpc.currentValueOf(TYPE_BARBARIAN,StatusNpc.STAT_TWIST_BLADE,0);
         this.twistBladeMaxDamage = StatusNpc.currentValueOf(TYPE_BARBARIAN,StatusNpc.STAT_TWIST_BLADE,1);
         this.twistBladeChance = StatusNpc.currentValueOf(TYPE_BARBARIAN,StatusNpc.STAT_TWIST_BLADE,2);
         this.twistBladeCooldown = StatusNpc.currentValueOf(TYPE_BARBARIAN,StatusNpc.STAT_TWIST_BLADE,3);
         this.furyAuraBonusDamage = StatusNpc.currentValueOf(TYPE_BARBARIAN,StatusNpc.STAT_FURY_AURA);
         this.tomahawkMinDamage = StatusNpc.currentValueOf(TYPE_BARBARIAN,StatusNpc.STAT_TOMAHAWK,0);
         this.tomahawkMaxDamage = StatusNpc.currentValueOf(TYPE_BARBARIAN,StatusNpc.STAT_TOMAHAWK,1);
         this.twistBladeDelayed = false;
         tmAttack = new CustomTimer(1250,1);
         tmAttack.addEventListener(TimerEvent.TIMER_COMPLETE,tmAttackComplete,false,0,true);
         if(StatusNpc.levelOf(StatusNpc.TYPE_BARBARIAN,StatusNpc.SKILL_1) > 0)
         {
            this.tmTwistBlade = new CustomTimer(this.twistBladeCooldown * 1000,1);
            this.tmTwistBlade.addEventListener(TimerEvent.TIMER_COMPLETE,this.tmTwistBladeComplete,false,0,true);
         }
      }
      
      override public function destroy() : void
      {
         if(this.tmTwistBlade != null)
         {
            this.tmTwistBlade.stop();
            this.tmTwistBlade.removeEventListener(TimerEvent.TIMER_COMPLETE,this.tmTwistBladeComplete);
            this.tmTwistBlade = null;
         }
         super.destroy();
      }
      
      private function tmTwistBladeComplete(param1:TimerEvent) : void
      {
         this.twistBladeDelayed = false;
      }
      
      public function twistBlade() : void
      {
         changeState("special");
         this.twistBladeDelayed = true;
         if(this.tmTwistBlade != null)
         {
            this.tmTwistBlade.reset();
            this.tmTwistBlade.start();
         }
      }
      
      public function furyAuraDamage(param1:int) : int
      {
         var _loc2_:Number = (maxHp - hp) / maxHp * this.furyAuraBonusDamage;
         return param1 + param1 * _loc2_ / 100;
      }
      
      public function get tomahawkDamage() : int
      {
         return Random.integer(this.tomahawkMinDamage,this.tomahawkMaxDamage);
      }
      
      public function isHighTomahawkDamage(param1:int) : Boolean
      {
         var _loc2_:int = this.tomahawkMinDamage + (this.tomahawkMaxDamage - this.tomahawkMinDamage) / 2;
         return param1 > _loc2_;
      }
      
      public function get twistBladeDamage() : int
      {
         return Random.integer(this.twistBladeMinDamage,this.twistBladeMaxDamage);
      }
      
      public function isHighTwistBladeDamage(param1:int) : Boolean
      {
         var _loc2_:int = this.twistBladeMinDamage + (this.twistBladeMaxDamage - this.twistBladeMinDamage) / 2;
         return param1 > _loc2_;
      }
   }
}

