package
{
   import firebeast.Audio;
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol4218")]
   public class EnemyPig2 extends Enemy
   {
      
      public var ehit_mc:MovieClip;
      
      public const minBlockDamage:int = 1;
      
      public const maxBlockDamage:int = 30;
      
      public function EnemyPig2()
      {
         addFrameScript(45,this.frame46,67,this.frame68,68,this.frame69,76,this.frame77,85,this.frame86,95,this.frame96,96,this.frame97,229,this.frame230);
         super(TYPE_PIG2);
      }
      
      internal function frame46() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("idle");
         }
      }
      
      internal function frame68() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("move");
         }
      }
      
      internal function frame69() : *
      {
         Audio.playSfx(SfxAttackPig2);
      }
      
      internal function frame77() : *
      {
         attackTrigger();
      }
      
      internal function frame86() : *
      {
         changeState("idle");
      }
      
      internal function frame96() : *
      {
         changeState("idle");
      }
      
      internal function frame97() : *
      {
         Audio.playSfx(SfxDeadPig1);
      }
      
      internal function frame230() : *
      {
         deadComplete();
      }
   }
}

