package
{
   import firebeast.Random;
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2905")]
   public class LaunchBar extends MovieClip
   {
      
      public var arrow_mc:MovieClip;
      
      public var onRotation:Boolean;
      
      public function LaunchBar()
      {
         super();
         this.onRotation = true;
         rotation = Random.integer(1,360);
      }
      
      private function update() : void
      {
         if(this.onRotation)
         {
            this.arrow_mc.rotation += 5;
         }
      }
      
      public function stopRotation() : void
      {
         this.onRotation = false;
      }
   }
}

