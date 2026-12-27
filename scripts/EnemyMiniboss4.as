package
{
   import firebeast.Audio;
   import firebeast.CustomTimer;
   import firebeast.EventList;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.TimerEvent;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol5984")]
   public class EnemyMiniboss4 extends Enemy
   {
      
      public var boss_mc:MovieClip;
      
      public var ehit_mc:MovieClip;
      
      public var ableToTeleport:Boolean;
      
      private var tmTeleport:CustomTimer;
      
      public function EnemyMiniboss4()
      {
         addFrameScript(41,this.frame42,63,this.frame64,64,this.frame65,70,this.frame71,80,this.frame81,97,this.frame98,103,this.frame104,108,this.frame109,117,this.frame118,126,this.frame127,136,this.frame137,137,this.frame138,258,this.frame259);
         isBoss = true;
         super(TYPE_MINIBOSS4);
         this.tmTeleport = new CustomTimer(10000,1);
         this.tmTeleport.addEventListener(TimerEvent.TIMER_COMPLETE,this.tmTeleportComplete,false,0,true);
         this.tmTeleport.start();
      }
      
      override public function destroy() : void
      {
         this.tmTeleport.stop();
         this.tmTeleport.removeEventListener(TimerEvent.TIMER_COMPLETE,this.tmTeleportComplete);
         this.tmTeleport = null;
         super.destroy();
      }
      
      public function teleport() : void
      {
         changeState("teleport");
         this.ableToTeleport = false;
         this.tmTeleport.reset();
         this.tmTeleport.start();
      }
      
      private function tmTeleportComplete(param1:Event) : void
      {
         this.ableToTeleport = true;
      }
      
      override public function update() : void
      {
         super.update();
         this.boss_mc.scaleX = dir;
      }
      
      internal function frame42() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("idle");
         }
      }
      
      internal function frame64() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("move");
         }
      }
      
      internal function frame65() : *
      {
         Audio.playSfx(SfxAttackKnight);
      }
      
      internal function frame71() : *
      {
         attackTrigger();
      }
      
      internal function frame81() : *
      {
         changeState("idle");
      }
      
      internal function frame98() : *
      {
         Audio.playSfx(SfxTeleportKnight);
      }
      
      internal function frame104() : *
      {
         dispatchEvent(new Event(EventList.TELEPORT));
      }
      
      internal function frame109() : *
      {
         Audio.playSfx(SfxAttack2Knight);
      }
      
      internal function frame118() : *
      {
         attackTrigger();
      }
      
      internal function frame127() : *
      {
         changeState("idle");
      }
      
      internal function frame137() : *
      {
         changeState("idle");
      }
      
      internal function frame138() : *
      {
         Audio.playSfx(SfxDeadKnight);
      }
      
      internal function frame259() : *
      {
         deadComplete();
      }
   }
}

