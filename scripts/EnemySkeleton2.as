package
{
   import firebeast.Audio;
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3987")]
   public class EnemySkeleton2 extends Enemy
   {
      
      public var ehit_mc:MovieClip;
      
      public function EnemySkeleton2()
      {
         addFrameScript(46,this.frame47,73,this.frame74,74,this.frame75,82,this.frame83,89,this.frame90,99,this.frame100,100,this.frame101,229,this.frame230);
         super(TYPE_SKELETON2);
      }
      
      public function absorbHp(param1:int) : void
      {
         hp += param1;
         if(hp > maxHp)
         {
            hp = maxHp;
         }
         hpBar.setPercent(hp / maxHp);
      }
      
      internal function frame47() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("idle");
         }
      }
      
      internal function frame74() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("move");
         }
      }
      
      internal function frame75() : *
      {
         Audio.playSfx(SfxAttackSkeleton1);
      }
      
      internal function frame83() : *
      {
         attackTrigger();
      }
      
      internal function frame90() : *
      {
         changeState("idle");
      }
      
      internal function frame100() : *
      {
         changeState("idle");
      }
      
      internal function frame101() : *
      {
         Audio.playSfx(SfxDeadSkeleton1);
      }
      
      internal function frame230() : *
      {
         deadComplete();
      }
   }
}

