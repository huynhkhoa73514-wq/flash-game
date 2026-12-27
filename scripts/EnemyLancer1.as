package
{
   import firebeast.Audio;
   import firebeast.Random;
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol4577")]
   public class EnemyLancer1 extends Enemy
   {
      
      public var ehit_mc:MovieClip;
      
      public function EnemyLancer1()
      {
         addFrameScript(41,this.frame42,71,this.frame72,72,this.frame73,78,this.frame79,95,this.frame96,105,this.frame106,106,this.frame107,238,this.frame239);
         super(TYPE_LANCER1);
         attackRange = Random.integer(200,250);
      }
      
      internal function frame42() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("idle");
         }
      }
      
      internal function frame72() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("move");
         }
      }
      
      internal function frame73() : *
      {
         Audio.playSfx(SfxAttackLancer);
      }
      
      internal function frame79() : *
      {
         attackTrigger();
      }
      
      internal function frame96() : *
      {
         changeState("idle");
      }
      
      internal function frame106() : *
      {
         changeState("idle");
      }
      
      internal function frame107() : *
      {
         Audio.playSfx(SfxDeadLancer);
      }
      
      internal function frame239() : *
      {
         deadComplete();
      }
   }
}

