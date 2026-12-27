package
{
   import firebeast.Audio;
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol4061")]
   public class EnemySkeleton1 extends Enemy
   {
      
      public var ehit_mc:MovieClip;
      
      public function EnemySkeleton1()
      {
         addFrameScript(46,this.frame47,78,this.frame79,79,this.frame80,87,this.frame88,94,this.frame95,104,this.frame105,105,this.frame106,235,this.frame236);
         super(TYPE_SKELETON1);
      }
      
      internal function frame47() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("idle");
         }
      }
      
      internal function frame79() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("move");
         }
      }
      
      internal function frame80() : *
      {
         Audio.playSfx(SfxAttackSkeleton1);
      }
      
      internal function frame88() : *
      {
         attackTrigger();
      }
      
      internal function frame95() : *
      {
         changeState("idle");
      }
      
      internal function frame105() : *
      {
         changeState("idle");
      }
      
      internal function frame106() : *
      {
         Audio.playSfx(SfxDeadSkeleton1);
      }
      
      internal function frame236() : *
      {
         deadComplete();
      }
   }
}

