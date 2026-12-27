package
{
   import firebeast.EventList;
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol158")]
   public dynamic class WinScreen extends MovieClip
   {
      
      public function WinScreen()
      {
         super();
         addFrameScript(150,this.frame151);
      }
      
      internal function frame151() : *
      {
         stop();
         dispatchEvent(new Event(EventList.COMPLETE));
      }
   }
}

