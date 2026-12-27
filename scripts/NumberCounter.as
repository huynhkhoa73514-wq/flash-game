package
{
   import firebeast.Lib;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   
   public class NumberCounter
   {
      
      private var tf:TextField;
      
      private var endValue:int;
      
      private var totalAdd:int;
      
      private var value:int;
      
      private var addValuePerUpdate:Number;
      
      private var timer:Timer;
      
      public function NumberCounter()
      {
         super();
      }
      
      public function start(param1:TextField, param2:int, param3:int, param4:Number) : void
      {
         this.tf = param1;
         this.endValue = param3;
         this.value = param2;
         param1.text = Lib.cashStringOf(this.value);
         this.addValuePerUpdate = (param3 - param2) / (param4 * 40);
         this.timer = new Timer(25,param4 * 40);
         this.timer.addEventListener(TimerEvent.TIMER,this.update,false,0,true);
         this.timer.addEventListener(TimerEvent.TIMER_COMPLETE,this.complete,false,0,true);
         this.timer.start();
      }
      
      private function update(param1:TimerEvent) : void
      {
         this.value += this.addValuePerUpdate;
         this.tf.text = Lib.cashStringOf(int(this.value));
      }
      
      private function complete(param1:TimerEvent) : void
      {
         this.tf.text = Lib.cashStringOf(this.endValue);
         this.timer.removeEventListener(TimerEvent.TIMER,this.update);
         this.timer.removeEventListener(TimerEvent.TIMER_COMPLETE,this.complete);
      }
   }
}

