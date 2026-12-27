package firebeast
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class HorizontalBar extends Sprite
   {
      
      public var bar_mc:MovieClip;
      
      public var icon_mc:MovieClip;
      
      public var mark_mc:MovieClip;
      
      public function HorizontalBar()
      {
         super();
      }
      
      public function setPercent(param1:Number) : void
      {
         this.bar_mc.x = param1 * this.bar_mc.width;
      }
      
      public function getWidth() : int
      {
         return this.bar_mc.width;
      }
      
      public function update() : void
      {
         if(this.mark_mc.x > this.bar_mc.x)
         {
            --this.mark_mc.x;
         }
      }
      
      public function resetMark() : void
      {
         this.mark_mc.x = this.bar_mc.x;
      }
   }
}

