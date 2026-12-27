package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2430")]
   public dynamic class EHeal extends MovieClip
   {
      
      public var _mc:MovieClip;
      
      public function EHeal()
      {
         super();
         addFrameScript(16,this.frame17);
      }
      
      internal function frame17() : *
      {
         stop();
         visible = false;
      }
   }
}

