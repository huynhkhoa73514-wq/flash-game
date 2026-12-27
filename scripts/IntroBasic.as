package
{
   import firebeast.EventList;
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3239")]
   public dynamic class IntroBasic extends MovieClip
   {
      
      public var _mc:MovieClip;
      
      public function IntroBasic()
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

