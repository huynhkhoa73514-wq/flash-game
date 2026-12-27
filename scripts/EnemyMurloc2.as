package
{
   import com.greensock.TweenLite;
   import com.greensock.easing.Back;
   import firebeast.Audio;
   import firebeast.CustomTimer;
   import firebeast.EventList;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.TimerEvent;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol4342")]
   public class EnemyMurloc2 extends Enemy
   {
      
      public var ehit_mc:MovieClip;
      
      public var chargeDelayed:Boolean;
      
      private var tmCharge:CustomTimer;
      
      public function EnemyMurloc2()
      {
         addFrameScript(41,this.frame42,59,this.frame60,60,this.frame61,64,this.frame65,72,this.frame73,86,this.frame87,87,this.frame88,88,this.frame89,89,this.frame90,90,this.frame91,91,this.frame92,92,this.frame93,93,this.frame94,101,this.frame102,111,this.frame112,112,this.frame113,242,this.frame243);
         super(TYPE_MURLOC2);
         chargeMark = Vector.<Boolean>([false,false,false,false]);
         this.chargeDelayed = false;
         this.tmCharge = new CustomTimer(3000,1);
         this.tmCharge.addEventListener(TimerEvent.TIMER_COMPLETE,this.tmChargeComplete,false,0,true);
      }
      
      override public function destroy() : void
      {
         this.tmCharge.stop();
         this.tmCharge.removeEventListener(TimerEvent.TIMER_COMPLETE,this.tmChargeComplete);
         this.tmCharge = null;
         super.destroy();
      }
      
      public function charge(param1:int, param2:int) : void
      {
         this.targetX = param1;
         this.targetY = param2;
         changeState("charge");
         this.resetChargeMark();
         this.chargeDelayed = true;
         this.tmCharge.reset();
         this.tmCharge.start();
      }
      
      private function chargeTrigger() : void
      {
         TweenLite.to(this,0.3,{
            "x":targetX,
            "y":targetY,
            "ease":Back.easeOut
         });
      }
      
      private function tmChargeComplete(param1:TimerEvent) : void
      {
         this.chargeDelayed = false;
      }
      
      private function resetChargeMark() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ <= 3)
         {
            chargeMark[_loc1_] = false;
            _loc1_++;
         }
      }
      
      internal function frame42() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("idle");
         }
      }
      
      internal function frame60() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("move");
         }
      }
      
      internal function frame61() : *
      {
         Audio.playSfx(SfxAttackMurloc);
         Audio.playSfx(SfxVoMurlocAttack);
      }
      
      internal function frame65() : *
      {
         attackTrigger();
      }
      
      internal function frame73() : *
      {
         changeState("idle");
      }
      
      internal function frame87() : *
      {
         Audio.playSfx(SfxChargeMurloc);
         this.chargeTrigger();
      }
      
      internal function frame88() : *
      {
         dispatchEvent(new Event(EventList.CHARGE));
      }
      
      internal function frame89() : *
      {
         dispatchEvent(new Event(EventList.CHARGE));
      }
      
      internal function frame90() : *
      {
         dispatchEvent(new Event(EventList.CHARGE));
      }
      
      internal function frame91() : *
      {
         dispatchEvent(new Event(EventList.CHARGE));
      }
      
      internal function frame92() : *
      {
         dispatchEvent(new Event(EventList.CHARGE));
      }
      
      internal function frame93() : *
      {
         dispatchEvent(new Event(EventList.CHARGE));
      }
      
      internal function frame94() : *
      {
         dispatchEvent(new Event(EventList.CHARGE));
      }
      
      internal function frame102() : *
      {
         changeState("idle");
      }
      
      internal function frame112() : *
      {
         changeState("idle");
      }
      
      internal function frame113() : *
      {
         Audio.playSfx(SfxDeadMurloc);
         Audio.playSfx(SfxVoMurlocDead);
      }
      
      internal function frame243() : *
      {
         deadComplete();
      }
   }
}

