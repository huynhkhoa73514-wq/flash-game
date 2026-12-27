package
{
   import firebeast.EventList;
   import flash.display.Sprite;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2141")]
   public class Spear extends Sprite
   {
      
      public var damage:int;
      
      public var targetX:int;
      
      public var targetY:int;
      
      private var vx:Number;
      
      private var vy:Number;
      
      private var dir:int;
      
      public function Spear(param1:int, param2:int, param3:int, param4:int, param5:int)
      {
         super();
         this.damage = param1;
         this.x = param2;
         this.y = param3;
         this.targetX = param4;
         this.targetY = param5;
         this.vx = (param4 - param2) / 8;
         this.vy = (param5 - param3) / 8;
         this.dir = param2 > param4 ? -1 : 1;
      }
      
      public function update() : void
      {
         x += this.vx;
         y += this.vy;
         var _loc1_:Number = Math.atan2(this.vy,this.vx);
         rotation = _loc1_ * 180 / Math.PI;
         if(this.dir == -1 && x <= this.targetX || this.dir == 1 && x >= this.targetX)
         {
            dispatchEvent(new Event(EventList.COMPLETE));
            visible = false;
         }
      }
   }
}

