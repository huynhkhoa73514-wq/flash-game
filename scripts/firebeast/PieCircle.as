package firebeast
{
   import flash.display.Sprite;
   
   public class PieCircle extends Sprite
   {
      
      private const deg2rad:Number = 0.017453292519943295;
      
      private var radius:int;
      
      private var thickness:int;
      
      public function PieCircle()
      {
         super();
      }
      
      public function init(param1:int, param2:int = 1) : void
      {
         this.radius = param1;
         this.thickness = param2;
      }
      
      public function setDegree(param1:int) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         if(param1 < 0)
         {
            param1 = 0;
         }
         if(param1 > 360)
         {
            param1 = 360;
         }
         graphics.clear();
         graphics.lineStyle(this.thickness,0,0.1);
         var _loc2_:* = 360;
         while(_loc2_ >= param1)
         {
            _loc3_ = Math.sin(_loc2_ * this.deg2rad) * this.radius;
            _loc4_ = -Math.cos(_loc2_ * this.deg2rad) * this.radius;
            graphics.moveTo(0,0);
            graphics.lineTo(_loc3_,_loc4_);
            _loc2_--;
         }
      }
      
      public function clear() : void
      {
         graphics.clear();
      }
   }
}

