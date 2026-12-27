package
{
   import firebeast.Audio;
   import firebeast.EventList;
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2899")]
   public dynamic class LevelStart extends MovieClip
   {
      
      public function LevelStart()
      {
         super();
         addFrameScript(1,this.frame2,17,this.frame18,52,this.frame53);
      }
      
      internal function frame2() : *
      {
         Audio.playSfx(SfxStart);
         Audio.playSfx(SfxGetReady);
      }
      
      internal function frame18() : *
      {
         Audio.playSfx(SfxClash);
      }
      
      internal function frame53() : *
      {
         stop();
         dispatchEvent(new Event(EventList.COMPLETE));
      }
   }
}

