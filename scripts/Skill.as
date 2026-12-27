package
{
   import com.greensock.TweenLite;
   import firebeast.Audio;
   import fl.motion.Color;
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3262")]
   public class Skill extends MovieClip
   {
      
      public static const QTY:int = 3;
      
      public static const ATTACK:int = 1;
      
      public static const SONIC_WAVE:int = 2;
      
      public static const SPIN:int = 3;
      
      public static const cooldowns:Vector.<Number> = Vector.<Number>([null,0.3,15,40]);
      
      public var cooldown_mc:PieCircle;
      
      private var type:int;
      
      public var onCooldown:Boolean;
      
      private var cooldownCnt:int;
      
      private var maxCooldownCnt:int;
      
      private var colorTransform:Color;
      
      private var locked:Boolean;
      
      public function Skill()
      {
         super();
      }
      
      public function init(param1:int) : void
      {
         this.type = param1;
         this.locked = false;
         this.onCooldown = false;
         this.cooldownCnt = 0;
         gotoAndStop(param1);
         this.cooldown_mc.init(23.5);
         this.colorTransform = new Color();
         if(param1 == SONIC_WAVE && StatusHero.levelOf(StatusHero.DAMAGE) < 1)
         {
            this.locked = true;
            gotoAndStop(4);
         }
         else if(param1 == SPIN && StatusHero.levelOf(StatusHero.DAMAGE) < 3)
         {
            this.locked = true;
            gotoAndStop(5);
         }
      }
      
      public function update() : void
      {
         if(!this.locked && this.onCooldown)
         {
            --this.cooldownCnt;
            this.cooldown_mc.setDegree(360 - this.cooldownCnt / this.maxCooldownCnt * 360);
            if(this.cooldownCnt <= 0)
            {
               this.cooldownComplete();
            }
         }
      }
      
      public function activate() : void
      {
         this.onCooldown = true;
         this.cooldownCnt = this.maxCooldownCnt = cooldowns[this.type] * Main.FRAME_RATE;
      }
      
      public function cooldownComplete() : void
      {
         this.onCooldown = false;
         this.cooldown_mc.clear();
         this.setTransform(16777215);
         if(this.type != ATTACK)
         {
            Audio.playSfx(SfxSkillReady);
         }
      }
      
      public function setTransform(param1:int, param2:Number = 0.6) : void
      {
         this.colorTransform.setTint(param1,param2);
         transform.colorTransform = this.colorTransform;
         TweenLite.delayedCall(0.1,this.resetTransform);
      }
      
      private function resetTransform() : void
      {
         if(this.colorTransform != null)
         {
            this.colorTransform.setTint(0,0);
            transform.colorTransform = this.colorTransform;
         }
      }
   }
}

