package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2516")]
   public dynamic class EExplosion extends MovieClip
   {
      
      public function EExplosion()
      {
         super();
         addFrameScript(12,this.frame13);
      }
      
      internal function frame13() : *
      {
         stop();
         visible = false;
      }
   }
}

