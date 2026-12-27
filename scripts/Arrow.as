package
{
   import firebeast.EventList;
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol6018")]
   public class Arrow extends MovieClip
   {
      
      public static var target:Enemy;
      
      public static const TYPE_NORMAL:int = 1;
      
      public static const TYPE_FIRE:int = 2;
      
      public var type:int;
      
      public var damage:int;
      
      public var targetX:int;
      
      private var vx:Number;
      
      public function Arrow(param1:int, param2:int, param3:int, param4:int)
      {
         super();
         this.x = param3;
         this.y = param4;
         this.type = param1;
         this.damage = param2;
         gotoAndStop(param1);
         this.targetX = target.x;
         if(param1 == TYPE_NORMAL)
         {
            this.vx = (this.targetX - param3) / 6;
         }
         else
         {
            this.vx = (this.targetX - param3) / 4;
         }
         scaleX = param3 > this.targetX ? -1 : 1;
      }
      
      public function update() : void
      {
         x += this.vx;
         if(scaleX == -1 && x <= this.targetX || scaleX == 1 && x >= this.targetX)
         {
            dispatchEvent(new Event(EventList.COMPLETE));
            visible = false;
         }
      }
   }
}

