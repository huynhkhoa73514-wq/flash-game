package
{
   import firebeast.Audio;
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol4425")]
   public class EnemyMurloc1 extends Enemy
   {
      
      public var ehit_mc:MovieClip;
      
      public function EnemyMurloc1()
      {
         addFrameScript(45,this.frame46,63,this.frame64,64,this.frame65,70,this.frame71,77,this.frame78,87,this.frame88,88,this.frame89,218,this.frame219);
         super(TYPE_MURLOC1);
      }
      
      internal function frame46() : *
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
         Audio.playSfx(SfxAttackMurloc);
         Audio.playSfx(SfxVoMurlocAttack);
      }
      
      internal function frame71() : *
      {
         attackTrigger();
      }
      
      internal function frame78() : *
      {
         changeState("idle");
      }
      
      internal function frame88() : *
      {
         changeState("idle");
      }
      
      internal function frame89() : *
      {
         Audio.playSfx(SfxDeadMurloc);
         Audio.playSfx(SfxVoMurlocDead);
      }
      
      internal function frame219() : *
      {
         deadComplete();
      }
   }
}

