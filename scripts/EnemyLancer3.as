package
{
   import firebeast.Audio;
   import firebeast.Random;
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol4476")]
   public class EnemyLancer3 extends Enemy
   {
      
      public var ehit_mc:MovieClip;
      
      public function EnemyLancer3()
      {
         addFrameScript(41,this.frame42,62,this.frame63,63,this.frame64,69,this.frame70,86,this.frame87,96,this.frame97,97,this.frame98,229,this.frame230);
         super(TYPE_LANCER3);
         attackRange = Random.integer(400,450);
      }
      
      internal function frame42() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("idle");
         }
      }
      
      internal function frame63() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("move");
         }
      }
      
      internal function frame64() : *
      {
         Audio.playSfx(SfxAttackLancer);
      }
      
      internal function frame70() : *
      {
         attackTrigger();
      }
      
      internal function frame87() : *
      {
         changeState("idle");
      }
      
      internal function frame97() : *
      {
         changeState("idle");
      }
      
      internal function frame98() : *
      {
         Audio.playSfx(SfxDeadLancer);
      }
      
      internal function frame230() : *
      {
         deadComplete();
      }
   }
}

