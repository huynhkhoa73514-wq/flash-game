package firebeast
{
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class CustomTimer extends Timer
   {
      
      private var _lastTime:Number;
      
      private var _thisTime:Number = 0;
      
      private var _normalTimerDelay:Number;
      
      private var _setToNormalDelay:Boolean;
      
      private var _paused:Boolean = false;
      
      public function CustomTimer(param1:Number, param2:int = 0)
      {
         this._normalTimerDelay = param1;
         super(param1,param2);
         super.addEventListener(TimerEvent.TIMER,this.onTimerInterval,false,0,true);
      }
      
      private function onTimerInterval(param1:TimerEvent) : void
      {
         if(this._setToNormalDelay)
         {
            super.delay = this._normalTimerDelay;
            this._setToNormalDelay = false;
         }
         this._lastTime = getTimer();
      }
      
      override public function start() : void
      {
         if(this._paused)
         {
            this.resume();
         }
         else
         {
            this._lastTime = getTimer();
            super.start();
         }
      }
      
      override public function get delay() : Number
      {
         return super.delay;
      }
      
      override public function set delay(param1:Number) : void
      {
         this._lastTime = getTimer();
         super.delay = param1;
         this._normalTimerDelay = param1;
      }
      
      public function get paused() : Boolean
      {
         return this._paused;
      }
      
      public function pause() : void
      {
         if(!running)
         {
            return;
         }
         this._paused = true;
         super.stop();
         this._thisTime = getTimer() - this._lastTime;
      }
      
      public function resume() : void
      {
         if(!this.paused)
         {
            return;
         }
         this._paused = false;
         if(this._thisTime > super.delay)
         {
            this._thisTime = super.delay;
         }
         super.delay -= this._thisTime;
         this._lastTime = getTimer();
         this._setToNormalDelay = true;
         super.start();
         this._thisTime = 0;
      }
   }
}

