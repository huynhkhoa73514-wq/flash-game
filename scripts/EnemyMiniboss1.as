package
{
   import firebeast.Audio;
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol4117")]
   public class EnemyMiniboss1 extends Enemy
   {
      
      public var boss_mc:MovieClip;
      
      public var ehit_mc:MovieClip;
      
      public const minBlockDamage:int = 1;
      
      public const maxBlockDamage:int = 50;
      
      public function EnemyMiniboss1()
      {
         addFrameScript(51,this.frame52,79,this.frame80,80,this.frame81,90,this.frame91,98,this.frame99,108,this.frame109,109,this.frame110,240,this.frame241);
         isBoss = true;
         super(TYPE_MINIBOSS1);
      }
      
      override public function update() : void
      {
         super.update();
         this.boss_mc.scaleX = dir;
      }
      
      internal function frame52() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("idle");
         }
      }
      
      internal function frame80() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("move");
         }
      }
      
      internal function frame81() : *
      {
         Audio.playSfx(SfxAttackPig3);
      }
      
      internal function frame91() : *
      {
         attackTrigger();
      }
      
      internal function frame99() : *
      {
         changeState("idle");
      }
      
      internal function frame109() : *
      {
         changeState("idle");
      }
      
      internal function frame110() : *
      {
         Audio.playSfx(SfxDeadPig3);
      }
      
      internal function frame241() : *
      {
         deadComplete();
      }
   }
}

