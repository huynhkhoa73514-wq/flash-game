package
{
   import firebeast.EventList;
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3730")]
   public dynamic class Fireground extends MovieClip
   {
      
      public function Fireground()
      {
         super();
         addFrameScript(15,this.frame16,35,this.frame36);
      }
      
      internal function frame16() : *
      {
         dispatchEvent(new Event(EventList.TRIGGER));
      }
      
      internal function frame36() : *
      {
         dispatchEvent(new Event(EventList.COMPLETE));
      }
   }
}

