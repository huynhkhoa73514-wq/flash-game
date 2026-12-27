package
{
   import firebeast.Audio;
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol5031")]
   public class EnemyGolem1 extends Enemy
   {
      
      public var ehit_mc:MovieClip;
      
      public function EnemyGolem1()
      {
         addFrameScript(80,this.frame81,158,this.frame159,159,this.frame160,165,this.frame166,186,this.frame187,196,this.frame197,197,this.frame198,328,this.frame329);
         super(TYPE_GOLEM1);
      }
      
      internal function frame81() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("idle");
         }
      }
      
      internal function frame159() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("move");
         }
      }
      
      internal function frame160() : *
      {
         Audio.playSfx(SfxAttackGolem);
      }
      
      internal function frame166() : *
      {
         attackTrigger();
      }
      
      internal function frame187() : *
      {
         changeState("idle");
      }
      
      internal function frame197() : *
      {
         changeState("idle");
      }
      
      internal function frame198() : *
      {
         Audio.playSfx(SfxDeadGolem);
      }
      
      internal function frame329() : *
      {
         deadComplete();
      }
   }
}

