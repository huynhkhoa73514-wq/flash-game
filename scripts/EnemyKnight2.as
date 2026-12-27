package
{
   import firebeast.Audio;
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol4729")]
   public class EnemyKnight2 extends Enemy
   {
      
      public var ehit_mc:MovieClip;
      
      public function EnemyKnight2()
      {
         addFrameScript(41,this.frame42,63,this.frame64,64,this.frame65,70,this.frame71,80,this.frame81,90,this.frame91,91,this.frame92,221,this.frame222);
         super(TYPE_KNIGHT2);
      }
      
      internal function frame42() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("idle");
         }
      }
      
      internal function frame64() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("move");
         }
      }
      
      internal function frame65() : *
      {
         Audio.playSfx(SfxAttackKnight);
      }
      
      internal function frame71() : *
      {
         attackTrigger();
      }
      
      internal function frame81() : *
      {
         changeState("idle");
      }
      
      internal function frame91() : *
      {
         changeState("idle");
      }
      
      internal function frame92() : *
      {
         Audio.playSfx(SfxDeadKnight);
      }
      
      internal function frame222() : *
      {
         deadComplete();
      }
   }
}

