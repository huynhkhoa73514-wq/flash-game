package MightyKnight_fla
{
   import firebeast.EventList;
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol5913")]
   public dynamic class ytdgsfadd_113 extends MovieClip
   {
      
      public var _mc:MovieClip;
      
      public function ytdgsfadd_113()
      {
         super();
         addFrameScript(7,this.frame8,13,this.frame14);
      }
      
      internal function frame8() : *
      {
         stop();
      }
      
      internal function frame14() : *
      {
         stop();
         visible = false;
         dispatchEvent(new Event(EventList.COMPLETE));
      }
   }
}

