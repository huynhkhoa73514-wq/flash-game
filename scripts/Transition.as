package
{
   import firebeast.EventList;
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2064")]
   public class Transition extends MovieClip
   {
      
      private var listener:Function;
      
      private var params:Array;
      
      public function Transition()
      {
         super();
         addFrameScript(23,this.frame24,29,this.frame30);
      }
      
      public function show(param1:Function, param2:Array) : void
      {
         this.listener = param1;
         this.params = param2;
         play();
         addEventListener(EventList.CHANGE,this.onChangeHandler,false,0,true);
      }
      
      private function onChangeHandler(param1:Event) : void
      {
         removeEventListener(EventList.CHANGE,this.onChangeHandler);
         this.listener.apply(null,this.params);
      }
      
      internal function frame24() : *
      {
         dispatchEvent(new Event(EventList.CHANGE));
      }
      
      internal function frame30() : *
      {
         stop();
         dispatchEvent(new Event(EventList.COMPLETE));
      }
   }
}

