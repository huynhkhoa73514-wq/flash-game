package
{
   import firebeast.Audio;
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol4990")]
   public class EnemyGolem2 extends Enemy
   {
      
      public var ehit_mc:MovieClip;
      
      public function EnemyGolem2()
      {
         addFrameScript(80,this.frame81,150,this.frame151,151,this.frame152,157,this.frame158,178,this.frame179,188,this.frame189,189,this.frame190,320,this.frame321);
         super(TYPE_GOLEM2);
      }
      
      internal function frame81() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("idle");
         }
      }
      
      internal function frame151() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("move");
         }
      }
      
      internal function frame152() : *
      {
         Audio.playSfx(SfxAttackGolem);
      }
      
      internal function frame158() : *
      {
         attackTrigger();
      }
      
      internal function frame179() : *
      {
         changeState("idle");
      }
      
      internal function frame189() : *
      {
         changeState("idle");
      }
      
      internal function frame190() : *
      {
         Audio.playSfx(SfxDeadGolem);
      }
      
      internal function frame321() : *
      {
         deadComplete();
      }
   }
}

