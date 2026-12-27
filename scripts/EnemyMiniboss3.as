package
{
   import firebeast.Audio;
   import firebeast.CustomTimer;
   import firebeast.EventList;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.TimerEvent;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol4867")]
   public class EnemyMiniboss3 extends Enemy
   {
      
      public static const earthslamWidth:int = 140;
      
      public static const earthslamHeight:int = 40;
      
      public var boss_mc:MovieClip;
      
      public var ehit_mc:MovieClip;
      
      public var ableToEarthslam:Boolean;
      
      private var tmEarthslam:CustomTimer;
      
      public function EnemyMiniboss3()
      {
         addFrameScript(80,this.frame81,146,this.frame147,147,this.frame148,153,this.frame154,174,this.frame175,192,this.frame193,209,this.frame210,218,this.frame219,219,this.frame220,350,this.frame351);
         isBoss = true;
         super(TYPE_MINIBOSS3);
         this.ableToEarthslam = false;
         this.tmEarthslam = new CustomTimer(10000,1);
         this.tmEarthslam.addEventListener(TimerEvent.TIMER_COMPLETE,this.tmEarthslamComplete,false,0,true);
         this.tmEarthslam.start();
      }
      
      override public function destroy() : void
      {
         this.tmEarthslam.stop();
         this.tmEarthslam.removeEventListener(TimerEvent.TIMER_COMPLETE,this.tmEarthslamComplete);
         this.tmEarthslam = null;
         super.destroy();
      }
      
      public function earthslam() : void
      {
         changeState("earthslam");
         this.ableToEarthslam = false;
         this.tmEarthslam.reset();
         this.tmEarthslam.start();
         Audio.playSfx(SfxStompGolem);
      }
      
      private function tmEarthslamComplete(param1:Event) : void
      {
         this.ableToEarthslam = true;
      }
      
      override public function update() : void
      {
         super.update();
         this.boss_mc.scaleX = dir;
      }
      
      internal function frame81() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("idle");
         }
      }
      
      internal function frame147() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("move");
         }
      }
      
      internal function frame148() : *
      {
         Audio.playSfx(SfxAttackGolem);
      }
      
      internal function frame154() : *
      {
         attackTrigger();
      }
      
      internal function frame175() : *
      {
         changeState("idle");
      }
      
      internal function frame193() : *
      {
         dispatchEvent(new Event(EventList.EARTHSLAM));
      }
      
      internal function frame210() : *
      {
         changeState("idle");
      }
      
      internal function frame219() : *
      {
         changeState("idle");
      }
      
      internal function frame220() : *
      {
         Audio.playSfx(SfxDeadGolem);
      }
      
      internal function frame351() : *
      {
         deadComplete();
      }
   }
}

