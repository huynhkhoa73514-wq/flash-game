package
{
   import com.greensock.TweenLite;
   import firebeast.Audio;
   import firebeast.Random;
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3843")]
   public class EnemyMiniboss2 extends Enemy
   {
      
      public var boss_mc:MovieClip;
      
      public var ehit_mc:MovieClip;
      
      public var ableToRevive:Boolean;
      
      public function EnemyMiniboss2()
      {
         addFrameScript(45,this.frame46,75,this.frame76,76,this.frame77,83,this.frame84,89,this.frame90,99,this.frame100,100,this.frame101,179,this.frame180,197,this.frame198,240,this.frame241,241,this.frame242,372,this.frame373);
         isBoss = true;
         super(TYPE_MINIBOSS2);
         this.ableToRevive = true;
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
      
      override public function decHp(param1:int, param2:int) : void
      {
         hp -= param1;
         if(hp <= 0)
         {
            hp = 0;
            if(this.ableToRevive)
            {
               changeState("revive");
               this.ableToRevive = false;
            }
            else
            {
               changeState("dead");
               hpBar.visible = false;
            }
         }
         else if(Random.successionRate(param2))
         {
            changeState("hit");
         }
         if(!eHit.visible)
         {
            eHit.visible = true;
            eHit.gotoAndPlay(1);
         }
         hpBar.setPercent(hp / maxHp);
      }
      
      private function fillHpBar() : void
      {
         hp = maxHp;
         TweenLite.to(hpBar.bar_mc,1,{
            "x":hpBar.bar_mc.width,
            "oncomplete":hpBar.resetMark
         });
      }
      
      override public function update() : void
      {
         super.update();
         this.boss_mc.scaleX = dir;
      }
      
      internal function frame46() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("idle");
         }
      }
      
      internal function frame76() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("move");
         }
      }
      
      internal function frame77() : *
      {
         Audio.playSfx(SfxAttackSkeleton3);
      }
      
      internal function frame84() : *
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
      
      internal function frame180() : *
      {
         Audio.playSfx(SfxReviveSkeleton);
      }
      
      internal function frame198() : *
      {
         this.fillHpBar();
      }
      
      internal function frame241() : *
      {
         changeState("move");
      }
      
      internal function frame242() : *
      {
         Audio.playSfx(SfxDeadSkeleton1);
      }
      
      internal function frame373() : *
      {
         deadComplete();
      }
   }
}

