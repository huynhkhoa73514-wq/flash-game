package
{
   import firebeast.EventList;
   import firebeast.Random;
   import flash.display.Sprite;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3760")]
   public class Fireball extends Sprite
   {
      
      public var damage:int;
      
      private var vx:Number;
      
      private var vy:Number;
      
      public function Fireball()
      {
         super();
         this.damage = this.damage;
         var _loc1_:Number = Random.integer(-Math.PI * 100,Math.PI * 100) / 100;
         this.vx = Math.cos(_loc1_);
         this.vy = Math.sin(_loc1_);
         rotation = Math.atan2(this.vy,this.vx) * 180 / Math.PI;
      }
      
      public function update() : void
      {
         x += this.vx * 10;
         y += this.vy * 10;
         if(x < 0 || x > 1050 || y < 0 || y > 500)
         {
            dispatchEvent(new Event(EventList.COMPLETE));
            visible = false;
         }
      }
   }
}

