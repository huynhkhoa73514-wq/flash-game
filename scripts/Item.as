package
{
   import firebeast.CustomTimer;
   import firebeast.EventList;
   import firebeast.Lib;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.TimerEvent;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2918")]
   public class Item extends MovieClip
   {
      
      public static const HEAL:int = 1;
      
      public static const DAMAGE_UP:int = 2;
      
      public static const BLOCK_UP:int = 3;
      
      public static const SPEED_UP:int = 4;
      
      public static const SECRET_ITEM1:int = 5;
      
      public static const SECRET_ITEM2:int = 6;
      
      public static const SECRET_ITEM3:int = 7;
      
      public static const SECRET_ITEM4:int = 8;
      
      public static const SECRET_ITEM5:int = 9;
      
      public static const values:Array = [null,0.25,0.25,25,0.75];
      
      public var _mc:MovieClip;
      
      public var type:int;
      
      private var tm:CustomTimer;
      
      public function Item(param1:int)
      {
         super();
         addFrameScript(11,this.frame12,23,this.frame24,35,this.frame36);
         this.type = param1;
         this._mc.gotoAndStop(param1);
         this.tm = new CustomTimer(5000,1);
         this.tm.addEventListener(TimerEvent.TIMER_COMPLETE,this.tmComplete,false,0,true);
         this.tm.start();
      }
      
      public function destroy() : void
      {
         if(this.tm != null)
         {
            this.tm.stop();
            this.tm.removeEventListener(TimerEvent.TIMER_COMPLETE,this.tmComplete);
            this.tm = null;
         }
      }
      
      private function tmComplete(param1:TimerEvent) : void
      {
         gotoAndPlay("disappear");
      }
      
      public function pause() : void
      {
         Lib.stopAnimation(this);
         if(this.tm != null)
         {
            this.tm.pause();
         }
      }
      
      public function resume() : void
      {
         Lib.playAnimation(this);
         if(this._mc != null)
         {
            this._mc.gotoAndStop(this.type);
         }
         if(this.tm != null)
         {
            this.tm.resume();
         }
      }
      
      internal function frame12() : *
      {
         gotoAndPlay("loop");
      }
      
      internal function frame24() : *
      {
         dispatchEvent(new Event(EventList.DESTROY));
      }
      
      internal function frame36() : *
      {
         dispatchEvent(new Event(EventList.DESTROY));
      }
   }
}

