package firebeast
{
   import flash.display.DisplayObject;
   import flash.events.TimerEvent;
   
   public class Shake
   {
      
      private static var timer:CustomTimer;
      
      private static var _obj:DisplayObject;
      
      private static var _intensity:int;
      
      private static var _originalX:int;
      
      private static var _originalY:int;
      
      private static var _dir:int;
      
      private static const FRAME_RATE:int = 30;
      
      public function Shake()
      {
         super();
      }
      
      public static function to(param1:DisplayObject, param2:Number = 10, param3:Number = 1) : void
      {
         if(active)
         {
            stop();
         }
         _obj = param1;
         _intensity = param2;
         _originalX = param1.x;
         _originalY = param1.y;
         _dir = 1;
         var _loc4_:int = int(1000 / FRAME_RATE);
         var _loc5_:int = int(param3 * FRAME_RATE);
         timer = new CustomTimer(20,param3 * 50);
         timer.addEventListener(TimerEvent.TIMER,update);
         timer.addEventListener(TimerEvent.TIMER_COMPLETE,stop);
         timer.start();
      }
      
      private static function update(param1:TimerEvent) : void
      {
         var _loc2_:int = (timer.repeatCount - timer.currentCount) / timer.repeatCount * _intensity;
         var _loc3_:int = _originalY + (_dir = _dir * -1) * _loc2_;
         _obj.y = _loc3_;
      }
      
      public static function pause() : void
      {
         timer.pause();
      }
      
      public static function resume() : void
      {
         timer.resume();
      }
      
      public static function stop(param1:TimerEvent = null) : void
      {
         if(active)
         {
            _obj.y = _originalY;
            timer.stop();
            timer.removeEventListener(TimerEvent.TIMER,update);
            timer.removeEventListener(TimerEvent.TIMER_COMPLETE,stop);
            timer = null;
            _obj = null;
         }
      }
      
      public static function get active() : Boolean
      {
         return timer != null;
      }
   }
}

