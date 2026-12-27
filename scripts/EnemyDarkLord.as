package
{
   import firebeast.Audio;
   import firebeast.CustomTimer;
   import firebeast.EventList;
   import firebeast.Random;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.TimerEvent;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol5270")]
   public class EnemyDarkLord extends Enemy
   {
      
      public var barrier_mc:MovieClip;
      
      public var ehit_mc:MovieClip;
      
      private var tmAction:CustomTimer;
      
      private var tmDown:CustomTimer;
      
      private var tmMoveset:CustomTimer;
      
      private var phase:int;
      
      public var barrierHp:int;
      
      public var barrierIsActive:Boolean;
      
      private var prevAction:int;
      
      private var fireballUnitVec:Vector.<int> = Vector.<int>([5,8,12]);
      
      private var fireballDamageVec:Vector.<int> = Vector.<int>([3000,4500,6000]);
      
      private var firegroundUnitVec:Vector.<int> = Vector.<int>([8,12,16]);
      
      private var firegroundDamageVec:Vector.<int> = Vector.<int>([6000,7000,9000]);
      
      private var firestrikeDamageVec:Vector.<int> = Vector.<int>([10000 / 11,15000 / 11,20000 / 11]);
      
      private var summonedUnitVec:Vector.<int> = Vector.<int>([10,15,20]);
      
      private var actionReady:Boolean;
      
      public var targets:Array;
      
      public function EnemyDarkLord()
      {
         addFrameScript(41,this.frame42,98,this.frame99,107,this.frame108,126,this.frame127,127,this.frame128,158,this.frame159,159,this.frame160,187,this.frame188,222,this.frame223,225,this.frame226,227,this.frame228,228,this.frame229,231,this.frame232,232,this.frame233,234,this.frame235,237,this.frame238,240,this.frame241,242,this.frame243,243,this.frame244,246,this.frame247,247,this.frame248,249,this.frame250,252,this.frame253,255,this.frame256,257,this.frame258,258,this.frame259,261,this.frame262,262,this.frame263,264,this.frame265,267,this.frame268,270,this.frame271,272,this.frame273,280,this.frame281,281,this.frame282,289,this.frame290,308,this.frame309,309,this.frame310,325,this.frame326,326,this.frame327,337,this.frame338,364,this.frame365,365,this.frame366,396,this.frame397,427,this.frame428,428,this.frame429,436,this.frame437,444,this.frame445,452,this.frame453,460,this.frame461,468,this.frame469,476,this.frame477,484,this.frame485,492,this.frame493,500,this.frame501,508,this.frame509,516
         ,this.frame517,524,this.frame525,532,this.frame533,537,this.frame538,556,this.frame557,858,this.frame859);
         super(TYPE_DARKLORD);
         isActive = true;
         this.phase = 0;
         this.barrierIsActive = true;
         this.actionReady = false;
         this.barrierHp = 75000;
         this.prevAction = 0;
         this.tmAction = new CustomTimer(this.idleDuration * 1000,1);
         this.tmAction.addEventListener(TimerEvent.TIMER_COMPLETE,this.tmActionComplete,false,0,true);
         this.tmMoveset = new CustomTimer(1000);
         this.tmMoveset.addEventListener(TimerEvent.TIMER,this.tmMovesetTick,false,0,true);
         this.tmDown = new CustomTimer(4000,1);
         this.tmDown.addEventListener(TimerEvent.TIMER_COMPLETE,this.tmDownComplete,false,0,true);
         hpBar.visible = false;
      }
      
      public function start() : void
      {
         changeState("idle");
         eHit.visible = false;
         isActive = true;
         this.tmAction.start();
         this.tmMoveset.start();
      }
      
      private function tmActionComplete(param1:TimerEvent) : void
      {
         this.actionReady = true;
      }
      
      private function changePosition() : void
      {
         x = Random.integer(30,1020);
         y = Random.integer(135,480);
         do
         {
            target = this.targets[Random.integer(0,3)];
         }
         while(target == null || target == this.targets[0] && (target as Hero).state == "revive");
         scaleX = x > target.x ? -1 : 1;
      }
      
      private function changePositionToTarget() : void
      {
         x = target.x - target.scaleX * 30;
         y = target.y;
         scaleX = target.scaleX;
      }
      
      private function tmDownComplete(param1:TimerEvent) : void
      {
         this.barrierIsActive = true;
         this.barrierHp = 75000;
         changeState("up");
      }
      
      private function tmMovesetTick(param1:TimerEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(state == "move" || state == "idle")
         {
            if(this.actionReady)
            {
               do
               {
                  _loc3_ = Random.percent();
                  if(_loc3_ <= 30)
                  {
                     _loc2_ = 1;
                  }
                  else if(_loc3_ <= 70)
                  {
                     _loc2_ = 2;
                  }
                  else if(_loc3_ <= 80)
                  {
                     _loc2_ = 3;
                  }
                  else
                  {
                     _loc2_ = 4;
                  }
               }
               while(_loc2_ == this.prevAction);
               switch(_loc2_)
               {
                  case 1:
                     changeState("fireball");
                     break;
                  case 2:
                     changeState("fireground");
                     break;
                  case 3:
                     changeState("firestrike");
                     break;
                  case 4:
                     changeState("summon");
               }
               this.prevAction = _loc2_;
               this.actionReady = false;
               this.tmAction.delay = this.idleDuration * 1000;
               this.tmAction.reset();
               this.tmAction.start();
            }
            else if(Random.successionRate(10))
            {
               changeState("out");
            }
         }
      }
      
      override public function move(param1:Number, param2:Number) : void
      {
         changeState("move");
         x += param1 * speed;
         y += param2 * speed;
         if(x < 30 || x > 1020 || y < 135 || y > 480)
         {
            changeState("out");
         }
      }
      
      override public function decHp(param1:int, param2:int) : void
      {
         if(this.barrierIsActive)
         {
            this.barrierHp -= param1;
            if(this.barrierHp <= 0)
            {
               changeState("down");
               this.barrierIsActive = false;
               this.tmDown.reset();
               this.tmDown.start();
            }
         }
         else
         {
            hp -= param1;
            if(hp <= 0)
            {
               hp = 0;
               changeState("dead");
               this.end();
               dispatchEvent(new Event(EventList.DESTROY));
            }
            else
            {
               state = "hit";
               gotoAndPlay("hit");
            }
            if(!eHit.visible)
            {
               eHit.visible = true;
               eHit.gotoAndPlay(1);
            }
         }
         if(this.phase == 0 && hp < 0.75 * maxHp)
         {
            this.phase = 1;
         }
         else if(this.phase == 1 && hp < 0.35 * maxHp)
         {
            this.phase = 2;
         }
      }
      
      override public function pause() : void
      {
         super.pause();
         this.tmAction.pause();
         this.tmDown.pause();
         this.tmMoveset.pause();
      }
      
      override public function resume() : void
      {
         super.resume();
         this.tmAction.resume();
         this.tmDown.resume();
         this.tmMoveset.resume();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         if(this.tmAction != null)
         {
            this.tmAction.stop();
            this.tmAction.removeEventListener(TimerEvent.TIMER_COMPLETE,this.tmActionComplete);
            this.tmAction = null;
         }
         if(this.tmDown != null)
         {
            this.tmDown.stop();
            this.tmDown.removeEventListener(TimerEvent.TIMER_COMPLETE,this.tmDownComplete);
            this.tmDown = null;
         }
         if(this.tmMoveset != null)
         {
            this.tmMoveset.stop();
            this.tmMoveset.removeEventListener(TimerEvent.TIMER,this.tmMovesetTick);
            this.tmMoveset = null;
         }
      }
      
      public function end() : void
      {
         if(this.tmAction != null)
         {
            this.tmAction.stop();
         }
         if(this.tmDown != null)
         {
            this.tmDown.stop();
         }
         if(this.tmMoveset != null)
         {
            this.tmMoveset.stop();
         }
      }
      
      public function get fireballUnit() : int
      {
         return this.fireballUnitVec[this.phase];
      }
      
      public function get fireballDamage() : int
      {
         return this.fireballDamageVec[this.phase];
      }
      
      public function get firegroundUnit() : int
      {
         return this.firegroundUnitVec[this.phase];
      }
      
      public function get firegroundDamage() : int
      {
         return this.firegroundDamageVec[this.phase];
      }
      
      public function get firestrikeDamage() : int
      {
         return this.firestrikeDamageVec[this.phase];
      }
      
      public function get summonedUnit() : int
      {
         return this.summonedUnitVec[this.phase];
      }
      
      public function get idleDuration() : Number
      {
         return hp / maxHp * 7 + 1;
      }
      
      internal function frame42() : *
      {
         gotoAndPlay("idle");
      }
      
      internal function frame99() : *
      {
         gotoAndPlay("move");
      }
      
      internal function frame108() : *
      {
         dispatchEvent(new Event(EventList.FIREBALL));
         Audio.playSfx(SfxFireball);
      }
      
      internal function frame127() : *
      {
         changeState("idle");
      }
      
      internal function frame128() : *
      {
         dispatchEvent(new Event(EventList.FIREGROUND));
         Audio.playSfx(SfxFireground);
      }
      
      internal function frame159() : *
      {
         changeState("idle");
      }
      
      internal function frame160() : *
      {
         Audio.playSfx(SfxBossTeleport);
      }
      
      internal function frame188() : *
      {
         this.changePositionToTarget();
      }
      
      internal function frame223() : *
      {
         Audio.playSfx(SfxFirestrike);
         dispatchEvent(new Event(EventList.FIRESTRIKE));
      }
      
      internal function frame226() : *
      {
         Audio.playSfx(SfxFirestrike);
      }
      
      internal function frame228() : *
      {
         dispatchEvent(new Event(EventList.FIRESTRIKE));
      }
      
      internal function frame229() : *
      {
         Audio.playSfx(SfxFirestrike);
      }
      
      internal function frame232() : *
      {
         Audio.playSfx(SfxFirestrike);
      }
      
      internal function frame233() : *
      {
         dispatchEvent(new Event(EventList.FIRESTRIKE));
      }
      
      internal function frame235() : *
      {
         Audio.playSfx(SfxFirestrike);
      }
      
      internal function frame238() : *
      {
         Audio.playSfx(SfxFirestrike);
         dispatchEvent(new Event(EventList.FIRESTRIKE));
      }
      
      internal function frame241() : *
      {
         Audio.playSfx(SfxFirestrike);
      }
      
      internal function frame243() : *
      {
         dispatchEvent(new Event(EventList.FIRESTRIKE));
      }
      
      internal function frame244() : *
      {
         Audio.playSfx(SfxFirestrike);
      }
      
      internal function frame247() : *
      {
         Audio.playSfx(SfxFirestrike);
      }
      
      internal function frame248() : *
      {
         dispatchEvent(new Event(EventList.FIRESTRIKE));
      }
      
      internal function frame250() : *
      {
         Audio.playSfx(SfxFirestrike);
      }
      
      internal function frame253() : *
      {
         Audio.playSfx(SfxFirestrike);
         dispatchEvent(new Event(EventList.FIRESTRIKE));
      }
      
      internal function frame256() : *
      {
         Audio.playSfx(SfxFirestrike);
      }
      
      internal function frame258() : *
      {
         dispatchEvent(new Event(EventList.FIRESTRIKE));
      }
      
      internal function frame259() : *
      {
         Audio.playSfx(SfxFirestrike);
      }
      
      internal function frame262() : *
      {
         Audio.playSfx(SfxFirestrike);
      }
      
      internal function frame263() : *
      {
         dispatchEvent(new Event(EventList.FIRESTRIKE));
      }
      
      internal function frame265() : *
      {
         Audio.playSfx(SfxFirestrike);
      }
      
      internal function frame268() : *
      {
         Audio.playSfx(SfxFirestrike);
         dispatchEvent(new Event(EventList.FIRESTRIKE));
      }
      
      internal function frame271() : *
      {
         Audio.playSfx(SfxFirestrike);
      }
      
      internal function frame273() : *
      {
         dispatchEvent(new Event(EventList.FIRESTRIKE));
      }
      
      internal function frame281() : *
      {
         changeState("idle");
      }
      
      internal function frame282() : *
      {
         Audio.playSfx(SfxBossSummon);
      }
      
      internal function frame290() : *
      {
         dispatchEvent(new Event(EventList.SUMMON));
      }
      
      internal function frame309() : *
      {
         changeState("idle");
      }
      
      internal function frame310() : *
      {
         Audio.playSfx(SfxDown);
      }
      
      internal function frame326() : *
      {
         gotoAndStop(347);
      }
      
      internal function frame327() : *
      {
         Audio.playSfx(SfxBossHit);
      }
      
      internal function frame338() : *
      {
         stop();
      }
      
      internal function frame365() : *
      {
         gotoAndPlay("in");
      }
      
      internal function frame366() : *
      {
         Audio.playSfx(SfxBossTeleport);
      }
      
      internal function frame397() : *
      {
         this.changePosition();
         Audio.playSfx(SfxBossTeleport);
      }
      
      internal function frame428() : *
      {
         changeState("idle");
      }
      
      internal function frame429() : *
      {
         Audio.playSfx(SfxBossExplosion);
      }
      
      internal function frame437() : *
      {
         Audio.playSfx(SfxBossExplosion);
      }
      
      internal function frame445() : *
      {
         Audio.playSfx(SfxBossExplosion);
      }
      
      internal function frame453() : *
      {
         Audio.playSfx(SfxBossExplosion);
      }
      
      internal function frame461() : *
      {
         Audio.playSfx(SfxBossExplosion);
      }
      
      internal function frame469() : *
      {
         Audio.playSfx(SfxBossExplosion);
      }
      
      internal function frame477() : *
      {
         Audio.playSfx(SfxBossExplosion);
      }
      
      internal function frame485() : *
      {
         Audio.playSfx(SfxBossExplosion);
      }
      
      internal function frame493() : *
      {
         Audio.playSfx(SfxBossExplosion);
      }
      
      internal function frame501() : *
      {
         Audio.playSfx(SfxBossExplosion);
      }
      
      internal function frame509() : *
      {
         Audio.playSfx(SfxBossExplosion);
      }
      
      internal function frame517() : *
      {
         Audio.playSfx(SfxBossExplosion);
      }
      
      internal function frame525() : *
      {
         Audio.playSfx(SfxBossExplosion);
      }
      
      internal function frame533() : *
      {
         Audio.playSfx(SfxBossExplosion);
      }
      
      internal function frame538() : *
      {
         Audio.playSfx(SfxBossDead);
      }
      
      internal function frame557() : *
      {
         deadComplete();
      }
      
      internal function frame859() : *
      {
         stop();
         dispatchEvent(new Event(EventList.COMPLETE));
      }
   }
}

