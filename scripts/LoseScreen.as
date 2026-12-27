package
{
   import firebeast.EventList;
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2786")]
   public dynamic class LoseScreen extends MovieClip
   {
      
      public function LoseScreen()
      {
         super();
         addFrameScript(89,this.frame90);
      }
      
      internal function frame90() : *
      {
         stop();
         dispatchEvent(new Event(EventList.COMPLETE));
      }
   }
}

