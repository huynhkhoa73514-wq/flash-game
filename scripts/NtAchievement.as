package
{
   import firebeast.EventList;
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2759")]
   public dynamic class NtAchievement extends MovieClip
   {
      
      public var _mc:MovieClip;
      
      public function NtAchievement()
      {
         super();
         addFrameScript(99,this.frame100);
      }
      
      internal function frame100() : *
      {
         stop();
         dispatchEvent(new Event(EventList.COMPLETE));
      }
   }
}

