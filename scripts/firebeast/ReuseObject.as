package firebeast
{
   import flash.display.MovieClip;
   
   public class ReuseObject extends MovieClip
   {
      
      public var _mc:MovieClip;
      
      public var active:Boolean = false;
      
      public function ReuseObject()
      {
         super();
      }
      
      public function activate() : void
      {
         this.active = true;
         visible = true;
      }
      
      public function deactivate() : void
      {
         this.active = false;
         visible = false;
         Lib.stopAnimation(this);
      }
      
      public function isActive() : Boolean
      {
         return this.active;
      }
   }
}

