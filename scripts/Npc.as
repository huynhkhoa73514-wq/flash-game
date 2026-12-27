package
{
   import com.greensock.TweenLite;
   import firebeast.Cheat;
   import firebeast.CustomTimer;
   import firebeast.EventList;
   import firebeast.HorizontalBar;
   import firebeast.Random;
   import fl.motion.Color;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   
   public class Npc extends MovieClip
   {
      
      public static const TYPE_BARBARIAN:int = 1;
      
      public static const TYPE_ASSASSIN:int = 2;
      
      public static const TYPE_ARCHER:int = 3;
      
      public static const LEFT:int = -1;
      
      public static const RIGHT:int = 1;
      
      public static const UP:int = -1;
      
      public static const DOWN:int = 1;
      
      public static const NULL:int = 0;
      
      public var hp:int;
      
      public var maxHp:int;
      
      public var minDamage:int;
      
      public var maxDamage:int;
      
      public var speed:Number;
      
      public var block:int;
      
      public var type:int;
      
      public var state:String;
      
      public var prevVx:Number;
      
      public var destroyed:Boolean;
      
      public var attackDelayed:Boolean;
      
      protected var tmAttack:CustomTimer;
      
      private var charge:int;
      
      protected var maxCharge:int;
      
      public var tmCharge:CustomTimer;
      
      private var chargeFlg:Boolean;
      
      public var hasUlti:Boolean;
      
      private var rect:Rectangle;
      
      private var colorTransform:Color;
      
      private var hpBar:HorizontalBar;
      
      public var hudHpBar:HorizontalBar;
      
      public var hudHpMc:MovieClip;
      
      public var hudHpTf:TextField;
      
      private var chargeBar:MovieClip;
      
      private var eExplosion:EExplosion;
      
      private var eBlock:EBlock;
      
      private var eHeal:EHeal;
      
      private var eStatUp:EStatUp;
      
      private var eRegen:ERegen;
      
      public var target:Enemy;
      
      private var tmRegen:CustomTimer;
      
      public function Npc(param1:int)
      {
         var _loc2_:int = 0;
         super();
         this.type = param1;
         this.hp = this.maxHp = StatusNpc.currentValueOf(param1,StatusNpc.STAT_HEALTH);
         this.minDamage = StatusNpc.currentValueOf(param1,StatusNpc.STAT_DAMAGE,0);
         this.maxDamage = StatusNpc.currentValueOf(param1,StatusNpc.STAT_DAMAGE,1);
         this.block = StatusNpc.currentValueOf(param1,StatusNpc.STAT_BLOCK);
         this.speed = StatusNpc.currentValueOf(param1,StatusNpc.STAT_SPEED);
         this.destroyed = false;
         this.attackDelayed = false;
         this.charge = 0;
         this.maxCharge = 10;
         this.chargeFlg = false;
         this.hasUlti = StatusNpc.levelOf(param1,StatusNpc.SKILL_3) > 0;
         this.colorTransform = new Color();
         this.rect = new Rectangle(0,0,40,15);
         this.hpBar = new HeroHpBar();
         addChild(this.hpBar);
         this.hpBar.x = -this.hpBar.width / 2;
         this.hpBar.y = -65;
         this.eExplosion = getChildByName("eexplosion_mc") as EExplosion;
         this.eExplosion.visible = false;
         this.eExplosion.stop();
         this.eBlock = getChildByName("eblock_mc") as EBlock;
         this.eBlock.visible = false;
         this.eBlock.stop();
         this.eHeal = getChildByName("eheal_mc") as EHeal;
         this.eHeal.visible = false;
         this.eHeal.stop();
         this.eStatUp = getChildByName("estatup_mc") as EStatUp;
         this.eStatUp.visible = false;
         this.eStatUp.stop();
         this.eStatUp._mc.stop();
         this.eRegen = getChildByName("eregen_mc") as ERegen;
         this.eRegen.visible = false;
         this.eRegen.stop();
         if(this.hasUlti)
         {
            this.chargeBar = new ChargeBar();
            addChild(this.chargeBar);
            this.chargeBar.x = -this.chargeBar.width / 2;
            this.chargeBar.y = -60;
            this.chargeBar.gotoAndStop(1);
            this.tmCharge = new CustomTimer(2000);
            this.tmCharge.addEventListener(TimerEvent.TIMER,this.tmChargeTick,false,0,true);
         }
         this.changeState("idle");
      }
      
      public function destroy() : void
      {
         if(this.destroyed)
         {
            return;
         }
         this.destroyed = true;
         this.tmAttack.stop();
         this.tmAttack.removeEventListener(TimerEvent.TIMER_COMPLETE,this.tmAttackComplete);
         this.tmAttack = null;
         if(this.hasUlti)
         {
            this.tmCharge.stop();
            this.tmCharge.removeEventListener(TimerEvent.TIMER,this.tmChargeTick);
            this.tmCharge = null;
            removeChild(this.chargeBar);
            this.chargeBar = null;
         }
         this.rect = null;
         this.colorTransform = null;
         removeChild(this.hpBar);
         this.hpBar = null;
         removeChild(this.eExplosion);
         this.eExplosion = null;
         removeChild(this.eBlock);
         this.eBlock = null;
         removeChild(this.eHeal);
         this.eHeal = null;
         removeChild(this.eStatUp);
         this.eStatUp = null;
         removeChild(this.eRegen);
         this.eRegen = null;
         this.target = null;
         if(this.tmRegen != null)
         {
            this.tmRegen.stop();
            this.tmRegen.removeEventListener(TimerEvent.TIMER,this.tmRegenTick);
            this.tmRegen = null;
         }
      }
      
      public function applyRunes() : void
      {
         if(Rune.levelOf(Rune.STRENGTH) > 0)
         {
            this.minDamage += this.minDamage * Rune.strengthMultiplier;
            this.maxDamage += this.maxDamage * Rune.strengthMultiplier;
         }
         if(Rune.levelOf(Rune.VITALITY) > 0)
         {
            this.maxHp += this.maxHp * Rune.vitalityMultiplier;
            this.hp = this.maxHp;
         }
         if(Rune.levelOf(Rune.REGEN) > 0)
         {
            this.tmRegen = new CustomTimer(Rune.regenTime * 1000);
            this.tmRegen.addEventListener(TimerEvent.TIMER,this.tmRegenTick,false,0,true);
            this.tmRegen.start();
            this.eRegen.visible = true;
            this.eRegen.play();
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         this.hpBar.update();
         this.hpBar.scaleX = scaleX;
         this.hpBar.x = -scaleX * (this.hpBar.getWidth() / 2);
         this.eBlock.scaleX = this.eHeal.scaleX = this.eStatUp.scaleX = scaleX;
      }
      
      public function move(param1:Number, param2:Number, param3:Boolean) : void
      {
         var _loc4_:Number = NaN;
         this.changeState("move");
         _loc4_ = this.speed;
         if(param3)
         {
            _loc4_ += _loc4_ * Item.values[Item.SPEED_UP];
         }
         x += param1 * _loc4_;
         y += param2 * _loc4_;
         if(this.prevVx != param1 && param1 != 0)
         {
            this.scaleXTo(param1 < 0 ? -1 : 1);
         }
         this.prevVx = param1;
         this.checkBorder();
      }
      
      public function attack() : void
      {
         if(!this.attackDelayed)
         {
            this.attackDelayed = true;
            this.changeState("attack");
            this.tmAttack.reset();
            this.tmAttack.start();
         }
      }
      
      public function attackTrigger() : void
      {
         dispatchEvent(new Event(EventList.ATTACK));
      }
      
      protected function tmAttackComplete(param1:TimerEvent) : void
      {
         this.attackDelayed = false;
      }
      
      public function ulti() : void
      {
         this.charge = 0;
         this.chargeBar.gotoAndStop(1);
         this.changeState("ulti");
      }
      
      public function changeState(param1:String) : void
      {
         if(this.state != param1)
         {
            this.state = param1;
            gotoAndPlay(param1);
         }
      }
      
      private function checkBorder() : void
      {
         if(x < 30)
         {
            x = 30;
         }
         else if(x > 1020)
         {
            x = 1020;
         }
         if(y < 135)
         {
            y = 135;
         }
         else if(y > 480)
         {
            y = 480;
         }
      }
      
      public function incHp(param1:int, param2:Boolean = true) : void
      {
         this.hp += param1;
         if(this.hp > this.maxHp)
         {
            this.hp = this.maxHp;
         }
         if(this.hp / this.maxHp >= 0.25)
         {
            if(this.hudHpMc.currentFrame == 3)
            {
               this.hudHpMc.gotoAndStop(1);
            }
            else if(this.hudHpMc.currentFrame == 4)
            {
               this.hudHpMc.gotoAndStop(2);
            }
            this.hudHpTf = this.hudHpMc._txt;
         }
         this.hpBar.setPercent(this.hp / this.maxHp);
         this.hudHpBar.setPercent(this.hp / this.maxHp);
         this.hudHpTf.text = this.hp + " / " + this.maxHp;
         if(param2)
         {
            this.eHeal.visible = true;
            this.eHeal.gotoAndPlay(1);
            this.eHeal._mc._txt.text = param1;
         }
      }
      
      public function decHp(param1:int, param2:Boolean = false) : void
      {
         try
         {
            this.attackDelayed = false;
            if(this.hasUlti)
            {
               if(this.chargeFlg)
               {
                  this.incCharge(1);
               }
               this.chargeFlg = !this.chargeFlg;
            }
            if(param2)
            {
               this.eExplosion.visible = true;
               this.eExplosion.gotoAndPlay(1);
            }
            if(Cheat.isActive("INFHP"))
            {
               return;
            }
            this.hp -= param1;
            if(this.hp / this.maxHp < 0.25)
            {
               if(this.hudHpMc.currentFrame == 1)
               {
                  this.hudHpMc.gotoAndStop(3);
               }
               else if(this.hudHpMc.currentFrame == 2)
               {
                  this.hudHpMc.gotoAndStop(4);
               }
               this.hudHpTf = this.hudHpMc._txt;
            }
            if(this.hp <= 0)
            {
               this.hp = 0;
               this.changeState("dead");
               if(this.eRegen != null)
               {
                  this.eRegen.visible = false;
               }
            }
            if(this.hpBar != null)
            {
               this.hpBar.setPercent(this.hp / this.maxHp);
            }
            this.hudHpBar.setPercent(this.hp / this.maxHp);
            this.hudHpTf.text = this.hp + " / " + this.maxHp;
         }
         catch(e:Error)
         {
         }
      }
      
      private function tmRegenTick(param1:TimerEvent) : void
      {
         this.incHp(Rune.regenPercentage * this.maxHp / 100,false);
      }
      
      public function blockAttack() : void
      {
         try
         {
            this.eBlock.visible = true;
            this.eBlock.gotoAndPlay(1);
            this.eBlock.scaleX = scaleX;
         }
         catch(e:Error)
         {
         }
      }
      
      public function incCharge(param1:int) : void
      {
         this.charge += param1;
         if(this.charge > this.maxCharge)
         {
            this.charge = this.maxCharge;
         }
         this.chargeBar.gotoAndStop(this.charge + 1);
      }
      
      protected function tmChargeTick(param1:TimerEvent) : void
      {
         this.incCharge(1);
      }
      
      public function chargeIsFull() : Boolean
      {
         return this.charge >= this.maxCharge;
      }
      
      public function resetCharge() : void
      {
         this.charge = 0;
         this.chargeBar.gotoAndStop(1);
      }
      
      public function scaleXTo(param1:int) : void
      {
         scaleX = param1;
         this.hpBar.scaleX = param1;
         if(this.chargeBar != null)
         {
            this.chargeBar.scaleX = param1;
         }
         this.hpBar.x = -param1 * (this.hpBar.getWidth() / 2);
         if(this.chargeBar != null)
         {
            this.chargeBar.x = this.hpBar.x;
         }
      }
      
      public function setTransform(param1:int, param2:Number = 0.6) : void
      {
         this.colorTransform.setTint(param1,param2);
         transform.colorTransform = this.colorTransform;
         TweenLite.delayedCall(0.1,this.resetTransform);
      }
      
      private function resetTransform() : void
      {
         if(this.colorTransform != null)
         {
            this.colorTransform.setTint(0,0);
            transform.colorTransform = this.colorTransform;
         }
      }
      
      public function pause() : void
      {
         stop();
         if(this.eExplosion.visible)
         {
            this.eExplosion.stop();
         }
         if(this.eBlock.visible)
         {
            this.eBlock.stop();
         }
         if(this.eHeal.visible)
         {
            this.eHeal.stop();
         }
         if(this.eStatUp.visible)
         {
            this.eStatUp._mc.stop();
         }
         if(this.eRegen.visible)
         {
            this.eRegen.stop();
         }
         this.tmAttack.pause();
         if(this.tmCharge != null)
         {
            this.tmCharge.pause();
         }
         if(this.tmRegen != null)
         {
            this.tmRegen.pause();
         }
      }
      
      public function resume() : void
      {
         play();
         if(this.eExplosion.visible)
         {
            this.eExplosion.play();
         }
         if(this.eBlock.visible)
         {
            this.eBlock.play();
         }
         if(this.eHeal.visible)
         {
            this.eHeal.play();
         }
         if(this.eStatUp.visible)
         {
            this.eStatUp._mc.play();
         }
         if(this.eRegen.visible)
         {
            this.eRegen.play();
         }
         this.tmAttack.resume();
         if(this.tmCharge != null)
         {
            this.tmCharge.resume();
         }
         if(this.tmRegen != null)
         {
            this.tmRegen.resume();
         }
         if(this.chargeBar != null)
         {
            this.chargeBar.gotoAndStop(this.charge + 1);
         }
      }
      
      public function showEStatUp(param1:int) : void
      {
         this.eStatUp.visible = true;
         this.eStatUp.gotoAndStop(param1);
         this.eStatUp._mc.gotoAndPlay(1);
      }
      
      public function hideEStatUp() : void
      {
         this.eStatUp._mc.stop();
         this.eStatUp.visible = false;
      }
      
      public function getHitRect() : Rectangle
      {
         this.rect.x = x - this.rect.width * 0.5;
         this.rect.y = y - this.rect.height * 0.5;
         return this.rect;
      }
      
      public function get damage() : int
      {
         return Random.integer(this.minDamage,this.maxDamage);
      }
      
      public function isHighDamage(param1:int) : Boolean
      {
         var _loc2_:int = this.minDamage + (this.maxDamage - this.minDamage) / 2;
         return param1 > _loc2_;
      }
   }
}

