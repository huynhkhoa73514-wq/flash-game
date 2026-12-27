package
{
   import firebeast.EventList;
   import firebeast.Random;
   import flash.display.MovieClip;
   import flash.events.Event;
   
   public class EnemyGhost extends Enemy
   {
      
      public var ehit_mc:MovieClip;
      
      private var nStep:int;
      
      private var cntMove:int;
      
      public function EnemyGhost()
      {
         super(TYPE_GHOST);
         speed += Random.number(0,1);
      }
      
      public function dropItem() : void
      {
         dispatchEvent(new Event(EventList.DROP_ITEM));
      }
      
      override public function move(param1:Number, param2:Number) : void
      {
         if(--this.cntMove <= 0)
         {
            this.cntMove = Random.integer(30,150);
            this.randomDirection(Random.successionRate(10));
            return;
         }
         if(param1 < 0 && x < 30)
         {
            x = 30;
            this.randomDirection();
         }
         else if(param1 > 0 && x > 1020)
         {
            x = 1020;
            this.randomDirection();
         }
         if(param2 < 0 && y < 135)
         {
            y = 135;
            this.randomDirection();
         }
         else if(param2 > 0 && y > 480)
         {
            y = 480;
            this.randomDirection();
         }
         x += param1 * speed;
         y += param2 * speed;
      }
      
      public function randomDirection(param1:Boolean = false) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Number = NaN;
         if(param1)
         {
            changeState("idle");
         }
         else
         {
            changeState("move");
            _loc4_ = Random.integer(100,Game.BG_WIDTH - 100);
            _loc5_ = Random.integer(165,Game.BG_HEIGHT - 50);
            _loc2_ = _loc4_ - x;
            _loc3_ = _loc5_ - y;
            _loc6_ = Math.atan2(_loc3_,_loc2_);
            vx = Math.cos(_loc6_);
            vy = Math.sin(_loc6_);
            scaleXTo(vx < 0 ? -1 : 1);
         }
      }
   }
}

