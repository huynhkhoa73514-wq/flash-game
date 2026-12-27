package
{
   import com.greensock.TweenLite;
   import firebeast.Audio;
   import firebeast.Cheat;
   import firebeast.CustomTimer;
   import firebeast.EventList;
   import firebeast.HorizontalBar;
   import firebeast.Random;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.utils.getDefinitionByName;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3683")]
   public class Hero extends MovieClip
   {
      
      public static const LEFT:int = -1;
      
      public static const RIGHT:int = 1;
      
      public static const UP:int = -1;
      
      public static const DOWN:int = 1;
      
      public static const NULL:int = 0;
      
      public var righthip_mc:MovieClip;
      
      public var eblock_mc:EBlock;
      
      public var rightarm_mc:MovieClip;
      
      public var heal_mc:MovieClip;
      
      public var eregen_mc:ERegen;
      
      public var rightshoulder_mc:MovieClip;
      
      public var rightknee_mc:MovieClip;
      
      public var leftknee_mc:MovieClip;
      
      public var leftarm_mc:MovieClip;
      
      public var leftshoulder_mc:MovieClip;
      
      public var eheal_mc:EHeal;
      
      public var slash_mc:MovieClip;
      
      public var shield_mc:MovieClip;
      
      public var estatup_mc:EStatUp;
      
      public var sword_mc:MovieClip;
      
      public var rightfoot_mc:MovieClip;
      
      public var head_mc:MovieClip;
      
      public var lefthip_mc:MovieClip;
      
      public var leftfoot_mc:MovieClip;
      
      public var slash2_mc:MovieClip;
      
      public var eexplosion_mc:EExplosion;
      
      public var body_mc:MovieClip;
      
      private const bodyPartNames:Vector.<String> = Vector.<String>(["head_mc","body_mc","sword_mc","shield_mc","slash_mc","rightshoulder_mc","leftshoulder_mc","rightarm_mc","leftarm_mc","righthip_mc","lefthip_mc","rightknee_mc","leftknee_mc","rightfoot_mc","leftfoot_mc"]);
      
      public var bodyPartSets:Vector.<int> = Vector.<int>([StatusHero.levelOf(StatusHero.HEALTH),StatusHero.levelOf(StatusHero.HEALTH),StatusHero.levelOf(StatusHero.DAMAGE),StatusHero.levelOf(StatusHero.BLOCK),StatusHero.levelOf(StatusHero.DAMAGE),StatusHero.levelOf(StatusHero.HEALTH),StatusHero.levelOf(StatusHero.HEALTH),StatusHero.levelOf(StatusHero.HEALTH),StatusHero.levelOf(StatusHero.HEALTH),StatusHero.levelOf(StatusHero.SPEED),StatusHero.levelOf(StatusHero.SPEED),StatusHero.levelOf(StatusHero.SPEED),StatusHero.levelOf(StatusHero.SPEED),StatusHero.levelOf(StatusHero.SPEED),StatusHero.levelOf(StatusHero.SPEED)]);
      
      public var hp:int;
      
      public var maxHp:int;
      
      public var minDamage:int;
      
      public var maxDamage:int;
      
      public var speed:Number;
      
      public var block:int;
      
      public var hudReviveRune:MovieClip;
      
      public var state:String;
      
      public var combo:int;
      
      public var xdir:int;
      
      public var ydir:int;
      
      public var slideDir:String;
      
      public var slideXDir:int;
      
      public var slideYDir:int;
      
      public var deadPosX:int;
      
      public var destroyed:Boolean;
      
      public var attackDelayed:Boolean;
      
      public var waveDir:int;
      
      public var prevWaveLength:int;
      
      public var waveLength:int;
      
      public var waveLengthIncrement:int;
      
      public var isInvincible:Boolean;
      
      public var revived:Boolean;
      
      public var onWave:Boolean;
      
      public var nWave:int;
      
      public var cntWave:int;
      
      private var rect:Rectangle;
      
      private var hpBar:HorizontalBar;
      
      public var hudHpBar:HorizontalBar;
      
      public var hudHpMc:MovieClip;
      
      public var hudHpTf:TextField;
      
      private var eExplosion:EExplosion;
      
      private var eBlock:EBlock;
      
      private var eHeal:EHeal;
      
      private var eStatUp:EStatUp;
      
      private var eRegen:ERegen;
      
      private var tmCombo:CustomTimer;
      
      private var tmRegen:CustomTimer;
      
      public function Hero()
      {
         var _loc1_:int = 0;
         super();
         addFrameScript(0,this.frame1,32,this.frame33,33,this.frame34,52,this.frame53,57,this.frame58,63,this.frame64,69,this.frame70,74,this.frame75,78,this.frame79,85,this.frame86,102,this.frame103,108,this.frame109,114,this.frame115,116,this.frame117,119,this.frame120,123,this.frame124,126,this.frame127,130,this.frame131,133,this.frame134,137,this.frame138,140,this.frame141,144,this.frame145,147,this.frame148,151,this.frame152,155,this.frame156,156,this.frame157,157,this.frame158,158,this.frame159,159,this.frame160,160,this.frame161,161,this.frame162,162,this.frame163,163,this.frame164,164,this.frame165,165,this.frame166,166,this.frame167,167,this.frame168,168,this.frame169,169,this.frame170,170,this.frame171,171,this.frame172,172,this.frame173,173,this.frame174,174,this.frame175,175,this.frame176,176,this.frame177,177,this.frame178,178,this.frame179,179,this.frame180,180,this.frame181,181,this.frame182,182,this.frame183,183,this.frame184,184,this.frame185,185,this.frame186,186,this.frame187,187
         ,this.frame188,188,this.frame189,189,this.frame190,192,this.frame193,196,this.frame197,197,this.frame198,198,this.frame199,199,this.frame200,200,this.frame201,201,this.frame202,202,this.frame203,203,this.frame204,204,this.frame205,205,this.frame206,206,this.frame207,207,this.frame208,208,this.frame209,209,this.frame210,210,this.frame211,211,this.frame212,212,this.frame213,213,this.frame214,214,this.frame215,215,this.frame216,216,this.frame217,217,this.frame218,218,this.frame219,219,this.frame220,220,this.frame221,221,this.frame222,222,this.frame223,223,this.frame224,224,this.frame225,225,this.frame226,226,this.frame227,227,this.frame228,228,this.frame229,229,this.frame230,230,this.frame231,231,this.frame232,232,this.frame233,233,this.frame234,234,this.frame235,235,this.frame236,236,this.frame237,237,this.frame238,238,this.frame239,239,this.frame240,240,this.frame241,241,this.frame242,242,this.frame243,243,this.frame244,244,this.frame245,245,this.frame246,246,this.frame247,249,this.frame250
         ,250,this.frame251,253,this.frame254,254,this.frame255,255,this.frame256,256,this.frame257,257,this.frame258,258,this.frame259,259,this.frame260,260,this.frame261,261,this.frame262,262,this.frame263,263,this.frame264,264,this.frame265,265,this.frame266,266,this.frame267,267,this.frame268,268,this.frame269,269,this.frame270,270,this.frame271,271,this.frame272,272,this.frame273,273,this.frame274,274,this.frame275,275,this.frame276,276,this.frame277,277,this.frame278,278,this.frame279,279,this.frame280,280,this.frame281,281,this.frame282,282,this.frame283,283,this.frame284,284,this.frame285,285,this.frame286,286,this.frame287,287,this.frame288,288,this.frame289,289,this.frame290,290,this.frame291,291,this.frame292,292,this.frame293,293,this.frame294,294,this.frame295,295,this.frame296,296,this.frame297,297,this.frame298,298,this.frame299,299,this.frame300,300,this.frame301,301,this.frame302,302,this.frame303,303,this.frame304,304,this.frame305,305,this.frame306,306,this.frame307,307,this.frame308
         ,308,this.frame309,309,this.frame310,310,this.frame311,311,this.frame312,312,this.frame313,313,this.frame314,314,this.frame315,315,this.frame316,316,this.frame317,317,this.frame318,318,this.frame319,319,this.frame320,322,this.frame323,324,this.frame325,325,this.frame326,326,this.frame327,327,this.frame328,328,this.frame329,329,this.frame330,330,this.frame331,331,this.frame332,332,this.frame333,333,this.frame334,334,this.frame335,335,this.frame336,336,this.frame337,337,this.frame338,338,this.frame339,339,this.frame340,340,this.frame341,341,this.frame342,342,this.frame343,343,this.frame344,344,this.frame345,345,this.frame346,346,this.frame347,347,this.frame348,348,this.frame349,349,this.frame350,350,this.frame351,351,this.frame352,352,this.frame353,353,this.frame354,354,this.frame355,355,this.frame356,356,this.frame357,384,this.frame385,386,this.frame387,387,this.frame388,388,this.frame389,389,this.frame390,390,this.frame391,391,this.frame392,392,this.frame393,393,this.frame394,394,this.frame395
         ,395,this.frame396,396,this.frame397,397,this.frame398,398,this.frame399,399,this.frame400,400,this.frame401,401,this.frame402,402,this.frame403,403,this.frame404,404,this.frame405,405,this.frame406,406,this.frame407,407,this.frame408,408,this.frame409,409,this.frame410,410,this.frame411,411,this.frame412,412,this.frame413,413,this.frame414,414,this.frame415,415,this.frame416,416,this.frame417,417,this.frame418,418,this.frame419,444,this.frame445,472,this.frame473,489,this.frame490);
         this.hp = this.maxHp = StatusHero.currentValueOf(StatusHero.HEALTH);
         this.minDamage = StatusHero.currentValueOf(StatusHero.DAMAGE,0);
         this.maxDamage = StatusHero.currentValueOf(StatusHero.DAMAGE,1);
         this.speed = StatusHero.currentValueOf(StatusHero.SPEED);
         this.block = StatusHero.currentValueOf(StatusHero.BLOCK);
         this.destroyed = false;
         this.xdir = this.ydir = NULL;
         this.slideDir = "";
         this.slideYDir = this.slideXDir = NULL;
         this.attackDelayed = false;
         this.combo = 0;
         this.isInvincible = false;
         this.revived = false;
         this.onWave = false;
         this.rect = new Rectangle(0,0,40,15);
         _loc1_ = 0;
         while(_loc1_ < this.bodyPartSets.length)
         {
            ++this.bodyPartSets[_loc1_];
            _loc1_++;
         }
         this.hpBar = new HeroHpBar();
         addChild(this.hpBar);
         this.hpBar.x = -this.hpBar.width / 2;
         this.hpBar.y = -60;
         this.eExplosion = getChildByName("eexplosion_mc") as EExplosion;
         this.eExplosion.visible = false;
         this.eExplosion.stop();
         this.eBlock = getChildByName("eblock_mc") as EBlock;
         this.eBlock.visible = false;
         this.eBlock.stop();
         this.eHeal = getChildByName("eheal_mc") as EHeal;
         this.eHeal.visible = false;
         this.eHeal.stop();
         this.eStatUp = getChildByName("estatup_mc") as EStatUp;
         this.eStatUp.visible = false;
         this.eStatUp.stop();
         this.eStatUp._mc.stop();
         this.eRegen = getChildByName("eregen_mc") as ERegen;
         this.eRegen.visible = false;
         this.eRegen.stop();
         this.tmCombo = new CustomTimer(600,1);
         this.tmCombo.addEventListener(TimerEvent.TIMER_COMPLETE,this.resetCombo,false,0,true);
         this.changeState("idle");
      }
      
      public function destroy() : void
      {
         var _loc1_:int = 0;
         if(this.destroyed)
         {
            return;
         }
         this.destroyed = true;
         this.rect = null;
         removeChild(this.hpBar);
         this.hpBar = null;
         this.tmCombo.stop();
         this.tmCombo.removeEventListener(TimerEvent.TIMER_COMPLETE,this.resetCombo);
         this.tmCombo = null;
         if(this.tmRegen != null)
         {
            this.tmRegen.stop();
            this.tmRegen.removeEventListener(TimerEvent.TIMER,this.tmRegenTick);
            this.tmRegen = null;
         }
      }
      
      public function applyRunes() : void
      {
         if(Rune.levelOf(Rune.STRENGTH) > 0)
         {
            this.minDamage += this.minDamage * Rune.strengthMultiplier;
            this.maxDamage += this.maxDamage * Rune.strengthMultiplier;
         }
         if(Rune.levelOf(Rune.VITALITY) > 0)
         {
            this.maxHp += this.maxHp * Rune.vitalityMultiplier;
            this.hp = this.maxHp;
         }
         if(Rune.levelOf(Rune.REGEN) > 0)
         {
            this.tmRegen = new CustomTimer(Rune.regenTime * 1000);
            this.tmRegen.addEventListener(TimerEvent.TIMER,this.tmRegenTick,false,0,true);
            this.tmRegen.start();
            this.eRegen.visible = true;
            this.eRegen.play();
         }
      }
      
      public function update(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Number = this.speed;
         if(param1)
         {
            _loc3_ += _loc3_ * Item.values[Item.SPEED_UP];
         }
         if(this.hpBar != null)
         {
            this.hpBar.update();
         }
         if(this.state == "move")
         {
            x += this.xdir * _loc3_;
            y += this.ydir * _loc3_;
            this.checkBorder();
            if(this.xdir != NULL)
            {
               scaleX = this.hpBar.scaleX = this.xdir;
               this.hpBar.x = -scaleX * (this.hpBar.getWidth() / 2);
            }
         }
         else if(this.state == "slide")
         {
            x += this.slideXDir * _loc3_ * 1.75;
            y += this.slideYDir * _loc3_ * 1.75;
            this.checkBorder();
         }
         else if(this.onSpin())
         {
            x += this.xdir * _loc3_;
            y += this.ydir * _loc3_;
            this.checkBorder();
         }
         this.eBlock.scaleX = this.eHeal.scaleX = this.eStatUp.scaleX = scaleX;
         this.adjustSets();
      }
      
      private function checkBorder() : void
      {
         if(x < 30)
         {
            x = 30;
         }
         else if(x > 1020)
         {
            x = 1020;
         }
         if(y < 135)
         {
            y = 135;
         }
         else if(y > 480)
         {
            y = 480;
         }
      }
      
      public function attack() : void
      {
         if(!this.attackDelayed)
         {
            this.attackDelayed = true;
            if(++this.combo > 3)
            {
               this.combo = 1;
            }
            this.changeState("attack_" + this.combo);
            if(this.sword_mc.currentFrame == 6)
            {
               this.slash2_mc.visible = true;
               this.slash2_mc.gotoAndPlay(1);
            }
            Audio.playSfx(getDefinitionByName("SfxAttack" + this.combo) as Class);
         }
      }
      
      public function attackTrigger() : void
      {
         dispatchEvent(new Event(EventList.ATTACK));
      }
      
      public function attackComplete() : void
      {
         this.attackDelayed = false;
         this.tmCombo.reset();
         this.tmCombo.start();
         if(this.xdir == NULL && this.ydir == NULL)
         {
            this.changeState("idle");
         }
         else
         {
            this.changeState("move");
         }
      }
      
      private function resetCombo(param1:TimerEvent = null) : void
      {
         this.combo = 0;
      }
      
      public function setWaveLength() : void
      {
         this.waveDir = scaleX;
         this.prevWaveLength = this.waveLength = 0;
         this.nWave = 6 + StatusHero.levelOf(StatusHero.DAMAGE) * 2;
         this.cntWave = 0;
         this.waveLengthIncrement = (160 + StatusHero.levelOf(StatusHero.DAMAGE) * 68) / this.nWave;
      }
      
      public function incHp(param1:int, param2:Boolean = true) : void
      {
         this.hp += param1;
         if(this.hp > this.maxHp)
         {
            this.hp = this.maxHp;
         }
         if(this.hp / this.maxHp >= 0.25)
         {
            if(this.hudHpMc.currentFrame == 3)
            {
               this.hudHpMc.gotoAndStop(1);
            }
            else if(this.hudHpMc.currentFrame == 4)
            {
               this.hudHpMc.gotoAndStop(2);
            }
            this.hudHpTf = this.hudHpMc._txt;
         }
         this.hpBar.setPercent(this.hp / this.maxHp);
         this.hudHpBar.setPercent(this.hp / this.maxHp);
         this.hudHpTf.text = this.hp + " / " + this.maxHp;
         if(param2)
         {
            this.eHeal.visible = true;
            this.eHeal.gotoAndPlay(1);
            this.eHeal._mc._txt.text = param1;
         }
      }
      
      public function decHp(param1:int, param2:Boolean = false) : void
      {
         this.attackDelayed = false;
         if(param2)
         {
            this.eExplosion.visible = true;
            this.eExplosion.gotoAndPlay(1);
         }
         if(Cheat.isActive("INFHP"))
         {
            return;
         }
         if(this.hp > 0)
         {
            this.hp -= param1;
            if(this.hp / this.maxHp < 0.25)
            {
               if(this.hudHpMc.currentFrame == 1)
               {
                  this.hudHpMc.gotoAndStop(3);
               }
               else if(this.hudHpMc.currentFrame == 2)
               {
                  this.hudHpMc.gotoAndStop(4);
               }
               this.hudHpTf = this.hudHpMc._txt;
            }
            if(this.hp <= 0)
            {
               this.hp = 0;
               this.deadPosX = x;
               if(Rune.levelOf(Rune.IMMORTAL) != 0 && !this.revived)
               {
                  this.revived = true;
                  this.changeState("revive");
                  this.hpBar.setPercent(0);
                  this.hudHpBar.setPercent(0);
                  this.hudHpTf.text = "0 / " + this.maxHp;
                  this.hp = Rune.immortalMultiplier * this.maxHp;
               }
               else
               {
                  if(this.eRegen != null)
                  {
                     this.eRegen.visible = false;
                  }
                  this.changeState("dead");
                  Audio.playSfx(getDefinitionByName("SfxVoDead" + Random.integer(1,2)) as Class);
                  Audio.playSfx(SfxFall);
                  this.hpBar.setPercent(0);
                  this.hudHpBar.setPercent(0);
                  this.hudHpTf.text = "0 / " + this.maxHp;
               }
            }
            else
            {
               this.hpBar.setPercent(this.hp / this.maxHp);
               this.hudHpBar.setPercent(this.hp / this.maxHp);
               this.hudHpTf.text = this.hp + " / " + this.maxHp;
            }
         }
      }
      
      private function fillHpBar() : void
      {
         if(this.hudHpMc.currentFrame == 3)
         {
            this.hudHpMc.gotoAndStop(1);
         }
         else if(this.hudHpMc.currentFrame == 4)
         {
            this.hudHpMc.gotoAndStop(2);
         }
         this.hudHpTf = this.hudHpMc._txt;
         this.hudHpTf.text = this.hp + " / " + this.maxHp;
         this.hudHpBar.setPercent(this.hp / this.maxHp);
         this.hudReviveRune._mc.gotoAndPlay(2);
         TweenLite.to(this.hpBar.bar_mc,1,{
            "x":Rune.immortalMultiplier * this.hpBar.bar_mc.width,
            "onComplete":this.hpBar.resetMark
         });
      }
      
      public function setHp(param1:int) : void
      {
         this.hp = this.maxHp = param1;
      }
      
      private function tmRegenTick(param1:TimerEvent) : void
      {
         this.incHp(Rune.regenPercentage * this.maxHp / 100,false);
      }
      
      public function blockAttack() : void
      {
         this.eBlock.visible = true;
         this.eBlock.gotoAndPlay(1);
         Audio.playSfx(SfxMiss);
      }
      
      public function changeState(param1:String) : void
      {
         if(this.state != param1)
         {
            if(param1 != "idle" && param1 != "move" && param1 != "attack_1" && param1 != "attack_2" && param1 != "attack_3")
            {
               this.resetCombo();
            }
            this.state = param1;
            gotoAndPlay(param1);
         }
      }
      
      public function adjustSets() : void
      {
         var _loc1_:MovieClip = null;
         var _loc2_:int = 0;
         while(_loc2_ < this.bodyPartNames.length)
         {
            _loc1_ = getChildByName(this.bodyPartNames[_loc2_]) as MovieClip;
            if(_loc1_ != null)
            {
               _loc1_.gotoAndStop(this.bodyPartSets[_loc2_]);
            }
            _loc2_++;
         }
         if(Rune.levelOf(Rune.STRENGTH) > 0)
         {
            if(this.sword_mc != null)
            {
               if(this.sword_mc._mc != null)
               {
                  this.sword_mc._mc.gotoAndStop(2);
               }
            }
         }
      }
      
      public function pause() : void
      {
         stop();
         if(this.eExplosion.visible)
         {
            this.eExplosion.stop();
         }
         if(this.eBlock.visible)
         {
            this.eBlock.stop();
         }
         if(this.eHeal.visible)
         {
            this.eHeal.stop();
         }
         if(this.eStatUp.visible)
         {
            this.eStatUp._mc.stop();
         }
         if(this.eRegen.visible)
         {
            this.eRegen.stop();
         }
         if(this.hudReviveRune != null && this.hudReviveRune._mc != null && this.hudReviveRune._mc.currentFrame != 1 && this.hudReviveRune._mc.currentFrame != this.hudReviveRune._mc.totalFrames)
         {
            this.hudReviveRune._mc.stop();
         }
         if(this.tmCombo != null)
         {
            this.tmCombo.pause();
         }
         if(this.tmRegen != null)
         {
            this.tmRegen.pause();
         }
         this.xdir = this.ydir = NULL;
      }
      
      public function resume() : void
      {
         play();
         if(this.eExplosion.visible)
         {
            this.eExplosion.play();
         }
         if(this.eBlock.visible)
         {
            this.eBlock.play();
         }
         if(this.eHeal.visible)
         {
            this.eHeal.play();
         }
         if(this.eStatUp.visible)
         {
            this.eStatUp._mc.play();
         }
         if(this.eRegen.visible)
         {
            this.eRegen.play();
         }
         if(this.hudReviveRune != null && this.hudReviveRune._mc != null && this.hudReviveRune._mc.currentFrame != 1 && this.hudReviveRune._mc.currentFrame != this.hudReviveRune._mc.totalFrames)
         {
            this.hudReviveRune._mc.play();
         }
         if(this.tmCombo != null)
         {
            this.tmCombo.resume();
         }
         if(this.tmRegen != null)
         {
            this.tmRegen.resume();
         }
         if(this.state == "move")
         {
            this.changeState("idle");
         }
      }
      
      public function showEStatUp(param1:int) : void
      {
         this.eStatUp.visible = true;
         this.eStatUp.gotoAndStop(param1);
         this.eStatUp._mc.gotoAndPlay(1);
      }
      
      public function hideEStatUp() : void
      {
         this.eStatUp._mc.stop();
         this.eStatUp.visible = false;
      }
      
      public function onHit() : Boolean
      {
         return this.state.indexOf("hit") != -1;
      }
      
      public function onAttack() : Boolean
      {
         return this.state.indexOf("attack") != -1;
      }
      
      public function onSpin() : Boolean
      {
         return this.state.indexOf("spin") != -1;
      }
      
      public function onFiring() : Boolean
      {
         return this.state.indexOf("fire") != -1;
      }
      
      public function getHitRect() : Rectangle
      {
         this.rect.x = x - this.rect.width * 0.5;
         this.rect.y = y - this.rect.height * 0.5;
         return this.rect;
      }
      
      public function get damage() : int
      {
         if(Cheat.isActive("DMG"))
         {
            return int.MAX_VALUE;
         }
         return Random.integer(this.minDamage,this.maxDamage);
      }
      
      public function isHighDamage(param1:int) : Boolean
      {
         var _loc2_:int = this.minDamage + (this.maxDamage - this.minDamage) / 2;
         return param1 > _loc2_;
      }
      
      internal function frame1() : *
      {
         this.adjustSets();
      }
      
      internal function frame33() : *
      {
         gotoAndPlay("idle");
      }
      
      internal function frame34() : *
      {
         this.adjustSets();
      }
      
      internal function frame53() : *
      {
         gotoAndPlay("move");
      }
      
      internal function frame58() : *
      {
         this.adjustSets();
         this.attackTrigger();
      }
      
      internal function frame64() : *
      {
         this.attackComplete();
      }
      
      internal function frame70() : *
      {
         this.adjustSets();
         this.attackTrigger();
      }
      
      internal function frame75() : *
      {
         this.attackComplete();
      }
      
      internal function frame79() : *
      {
         this.adjustSets();
         this.attackTrigger();
      }
      
      internal function frame86() : *
      {
         this.attackComplete();
      }
      
      internal function frame103() : *
      {
         this.changeState("idle");
      }
      
      internal function frame109() : *
      {
         this.changeState("idle");
      }
      
      internal function frame115() : *
      {
         this.changeState("idle");
      }
      
      internal function frame117() : *
      {
         stop();
      }
      
      internal function frame120() : *
      {
         this.onWave = true;
      }
      
      internal function frame124() : *
      {
         this.changeState("idle");
      }
      
      internal function frame127() : *
      {
         this.onWave = true;
      }
      
      internal function frame131() : *
      {
         this.changeState("idle");
      }
      
      internal function frame134() : *
      {
         this.onWave = true;
      }
      
      internal function frame138() : *
      {
         this.changeState("idle");
      }
      
      internal function frame141() : *
      {
         this.onWave = true;
      }
      
      internal function frame145() : *
      {
         this.changeState("idle");
      }
      
      internal function frame148() : *
      {
         this.onWave = true;
      }
      
      internal function frame152() : *
      {
         this.changeState("idle");
      }
      
      internal function frame156() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame157() : *
      {
         this.adjustSets();
      }
      
      internal function frame158() : *
      {
         this.adjustSets();
      }
      
      internal function frame159() : *
      {
         this.adjustSets();
      }
      
      internal function frame160() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame161() : *
      {
         this.adjustSets();
      }
      
      internal function frame162() : *
      {
         this.adjustSets();
      }
      
      internal function frame163() : *
      {
         this.adjustSets();
      }
      
      internal function frame164() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame165() : *
      {
         this.adjustSets();
      }
      
      internal function frame166() : *
      {
         this.adjustSets();
      }
      
      internal function frame167() : *
      {
         this.adjustSets();
      }
      
      internal function frame168() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame169() : *
      {
         this.adjustSets();
      }
      
      internal function frame170() : *
      {
         this.adjustSets();
      }
      
      internal function frame171() : *
      {
         this.adjustSets();
      }
      
      internal function frame172() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame173() : *
      {
         this.adjustSets();
      }
      
      internal function frame174() : *
      {
         this.adjustSets();
      }
      
      internal function frame175() : *
      {
         this.adjustSets();
      }
      
      internal function frame176() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame177() : *
      {
         this.adjustSets();
      }
      
      internal function frame178() : *
      {
         this.adjustSets();
      }
      
      internal function frame179() : *
      {
         this.adjustSets();
      }
      
      internal function frame180() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame181() : *
      {
         this.adjustSets();
      }
      
      internal function frame182() : *
      {
         this.adjustSets();
      }
      
      internal function frame183() : *
      {
         this.adjustSets();
      }
      
      internal function frame184() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame185() : *
      {
         this.adjustSets();
      }
      
      internal function frame186() : *
      {
         this.adjustSets();
      }
      
      internal function frame187() : *
      {
         this.adjustSets();
      }
      
      internal function frame188() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame189() : *
      {
         this.adjustSets();
      }
      
      internal function frame190() : *
      {
         this.adjustSets();
      }
      
      internal function frame193() : *
      {
         this.changeState("idle");
      }
      
      internal function frame197() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame198() : *
      {
         this.adjustSets();
      }
      
      internal function frame199() : *
      {
         this.adjustSets();
      }
      
      internal function frame200() : *
      {
         this.adjustSets();
      }
      
      internal function frame201() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame202() : *
      {
         this.adjustSets();
      }
      
      internal function frame203() : *
      {
         this.adjustSets();
      }
      
      internal function frame204() : *
      {
         this.adjustSets();
      }
      
      internal function frame205() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame206() : *
      {
         this.adjustSets();
      }
      
      internal function frame207() : *
      {
         this.adjustSets();
      }
      
      internal function frame208() : *
      {
         this.adjustSets();
      }
      
      internal function frame209() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame210() : *
      {
         this.adjustSets();
      }
      
      internal function frame211() : *
      {
         this.adjustSets();
      }
      
      internal function frame212() : *
      {
         this.adjustSets();
      }
      
      internal function frame213() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame214() : *
      {
         this.adjustSets();
      }
      
      internal function frame215() : *
      {
         this.adjustSets();
      }
      
      internal function frame216() : *
      {
         this.adjustSets();
      }
      
      internal function frame217() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame218() : *
      {
         this.adjustSets();
      }
      
      internal function frame219() : *
      {
         this.adjustSets();
      }
      
      internal function frame220() : *
      {
         this.adjustSets();
      }
      
      internal function frame221() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame222() : *
      {
         this.adjustSets();
      }
      
      internal function frame223() : *
      {
         this.adjustSets();
      }
      
      internal function frame224() : *
      {
         this.adjustSets();
      }
      
      internal function frame225() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame226() : *
      {
         this.adjustSets();
      }
      
      internal function frame227() : *
      {
         this.adjustSets();
      }
      
      internal function frame228() : *
      {
         this.adjustSets();
      }
      
      internal function frame229() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame230() : *
      {
         this.adjustSets();
      }
      
      internal function frame231() : *
      {
         this.adjustSets();
      }
      
      internal function frame232() : *
      {
         this.adjustSets();
      }
      
      internal function frame233() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame234() : *
      {
         this.adjustSets();
      }
      
      internal function frame235() : *
      {
         this.adjustSets();
      }
      
      internal function frame236() : *
      {
         this.adjustSets();
      }
      
      internal function frame237() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame238() : *
      {
         this.adjustSets();
      }
      
      internal function frame239() : *
      {
         this.adjustSets();
      }
      
      internal function frame240() : *
      {
         this.adjustSets();
      }
      
      internal function frame241() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame242() : *
      {
         this.adjustSets();
      }
      
      internal function frame243() : *
      {
         this.adjustSets();
      }
      
      internal function frame244() : *
      {
         this.adjustSets();
      }
      
      internal function frame245() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame246() : *
      {
         this.adjustSets();
      }
      
      internal function frame247() : *
      {
         this.adjustSets();
      }
      
      internal function frame250() : *
      {
         this.changeState("idle");
      }
      
      internal function frame251() : *
      {
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame254() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame255() : *
      {
         this.adjustSets();
      }
      
      internal function frame256() : *
      {
         this.adjustSets();
      }
      
      internal function frame257() : *
      {
         this.adjustSets();
      }
      
      internal function frame258() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame259() : *
      {
         this.adjustSets();
      }
      
      internal function frame260() : *
      {
         this.adjustSets();
      }
      
      internal function frame261() : *
      {
         this.adjustSets();
      }
      
      internal function frame262() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame263() : *
      {
         this.adjustSets();
      }
      
      internal function frame264() : *
      {
         this.adjustSets();
      }
      
      internal function frame265() : *
      {
         this.adjustSets();
      }
      
      internal function frame266() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame267() : *
      {
         this.adjustSets();
      }
      
      internal function frame268() : *
      {
         this.adjustSets();
      }
      
      internal function frame269() : *
      {
         this.adjustSets();
      }
      
      internal function frame270() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame271() : *
      {
         this.adjustSets();
      }
      
      internal function frame272() : *
      {
         this.adjustSets();
      }
      
      internal function frame273() : *
      {
         this.adjustSets();
      }
      
      internal function frame274() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame275() : *
      {
         this.adjustSets();
      }
      
      internal function frame276() : *
      {
         this.adjustSets();
      }
      
      internal function frame277() : *
      {
         this.adjustSets();
      }
      
      internal function frame278() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame279() : *
      {
         this.adjustSets();
      }
      
      internal function frame280() : *
      {
         this.adjustSets();
      }
      
      internal function frame281() : *
      {
         this.adjustSets();
      }
      
      internal function frame282() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame283() : *
      {
         this.adjustSets();
      }
      
      internal function frame284() : *
      {
         this.adjustSets();
      }
      
      internal function frame285() : *
      {
         this.adjustSets();
      }
      
      internal function frame286() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame287() : *
      {
         this.adjustSets();
      }
      
      internal function frame288() : *
      {
         this.adjustSets();
      }
      
      internal function frame289() : *
      {
         this.adjustSets();
      }
      
      internal function frame290() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame291() : *
      {
         this.adjustSets();
      }
      
      internal function frame292() : *
      {
         this.adjustSets();
      }
      
      internal function frame293() : *
      {
         this.adjustSets();
      }
      
      internal function frame294() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame295() : *
      {
         this.adjustSets();
      }
      
      internal function frame296() : *
      {
         this.adjustSets();
      }
      
      internal function frame297() : *
      {
         this.adjustSets();
      }
      
      internal function frame298() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame299() : *
      {
         this.adjustSets();
      }
      
      internal function frame300() : *
      {
         this.adjustSets();
      }
      
      internal function frame301() : *
      {
         this.adjustSets();
      }
      
      internal function frame302() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame303() : *
      {
         this.adjustSets();
      }
      
      internal function frame304() : *
      {
         this.adjustSets();
      }
      
      internal function frame305() : *
      {
         this.adjustSets();
      }
      
      internal function frame306() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame307() : *
      {
         this.adjustSets();
      }
      
      internal function frame308() : *
      {
         this.adjustSets();
      }
      
      internal function frame309() : *
      {
         this.adjustSets();
      }
      
      internal function frame310() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame311() : *
      {
         this.adjustSets();
      }
      
      internal function frame312() : *
      {
         this.adjustSets();
      }
      
      internal function frame313() : *
      {
         this.adjustSets();
      }
      
      internal function frame314() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame315() : *
      {
         this.adjustSets();
      }
      
      internal function frame316() : *
      {
         this.adjustSets();
      }
      
      internal function frame317() : *
      {
         this.adjustSets();
      }
      
      internal function frame318() : *
      {
         this.adjustSets();
         dispatchEvent(new Event(EventList.SPIN));
      }
      
      internal function frame319() : *
      {
         this.adjustSets();
      }
      
      internal function frame320() : *
      {
         this.adjustSets();
      }
      
      internal function frame323() : *
      {
         this.changeState("idle");
      }
      
      internal function frame325() : *
      {
         x = this.deadPosX - scaleX * 5.95;
         this.adjustSets();
      }
      
      internal function frame326() : *
      {
         x = this.deadPosX - scaleX * 11.8;
         this.adjustSets();
      }
      
      internal function frame327() : *
      {
         x = this.deadPosX - scaleX * 17.45;
         this.adjustSets();
      }
      
      internal function frame328() : *
      {
         x = this.deadPosX - scaleX * 23.05;
         this.adjustSets();
      }
      
      internal function frame329() : *
      {
         x = this.deadPosX - scaleX * 28.45;
         this.adjustSets();
      }
      
      internal function frame330() : *
      {
         x = this.deadPosX - scaleX * 33.75;
         this.adjustSets();
      }
      
      internal function frame331() : *
      {
         x = this.deadPosX - scaleX * 38.9;
         this.adjustSets();
      }
      
      internal function frame332() : *
      {
         x = this.deadPosX - scaleX * 43.9;
         this.adjustSets();
      }
      
      internal function frame333() : *
      {
         x = this.deadPosX - scaleX * 48.8;
         this.adjustSets();
      }
      
      internal function frame334() : *
      {
         x = this.deadPosX - scaleX * 53.55;
         this.adjustSets();
      }
      
      internal function frame335() : *
      {
         x = this.deadPosX - scaleX * 58.15;
         this.adjustSets();
      }
      
      internal function frame336() : *
      {
         x = this.deadPosX - scaleX * 62.65;
         this.adjustSets();
      }
      
      internal function frame337() : *
      {
         x = this.deadPosX - scaleX * 67;
         this.adjustSets();
      }
      
      internal function frame338() : *
      {
         x = this.deadPosX - scaleX * 71.2;
         this.adjustSets();
      }
      
      internal function frame339() : *
      {
         x = this.deadPosX - scaleX * 75.3;
         this.adjustSets();
      }
      
      internal function frame340() : *
      {
         x = this.deadPosX - scaleX * 79.25;
         this.adjustSets();
      }
      
      internal function frame341() : *
      {
         x = this.deadPosX - scaleX * 83.05;
         this.adjustSets();
      }
      
      internal function frame342() : *
      {
         x = this.deadPosX - scaleX * 86.75;
         this.adjustSets();
      }
      
      internal function frame343() : *
      {
         x = this.deadPosX - scaleX * 88.5;
         this.adjustSets();
      }
      
      internal function frame344() : *
      {
         x = this.deadPosX - scaleX * 90.05;
         this.adjustSets();
      }
      
      internal function frame345() : *
      {
         x = this.deadPosX - scaleX * 91.55;
         this.adjustSets();
      }
      
      internal function frame346() : *
      {
         x = this.deadPosX - scaleX * 92.85;
         this.adjustSets();
      }
      
      internal function frame347() : *
      {
         x = this.deadPosX - scaleX * 94.05;
         this.adjustSets();
      }
      
      internal function frame348() : *
      {
         x = this.deadPosX - scaleX * 95.1;
         this.adjustSets();
      }
      
      internal function frame349() : *
      {
         x = this.deadPosX - scaleX * 96.05;
         this.adjustSets();
      }
      
      internal function frame350() : *
      {
         x = this.deadPosX - scaleX * 96.85;
         this.adjustSets();
      }
      
      internal function frame351() : *
      {
         x = this.deadPosX - scaleX * 97.5;
         this.adjustSets();
      }
      
      internal function frame352() : *
      {
         x = this.deadPosX - scaleX * 100.95;
         this.adjustSets();
      }
      
      internal function frame353() : *
      {
         x = this.deadPosX - scaleX * 103.75;
         this.adjustSets();
      }
      
      internal function frame354() : *
      {
         x = this.deadPosX - scaleX * 105.95;
         this.adjustSets();
      }
      
      internal function frame355() : *
      {
         x = this.deadPosX - scaleX * 107.5;
         this.adjustSets();
      }
      
      internal function frame356() : *
      {
         x = this.deadPosX - scaleX * 108.45;
         this.adjustSets();
      }
      
      internal function frame357() : *
      {
         x = this.deadPosX - scaleX * 108.75;
         this.adjustSets();
      }
      
      internal function frame385() : *
      {
         stop();
      }
      
      internal function frame387() : *
      {
         x = this.deadPosX - scaleX * 5.95;
         this.adjustSets();
      }
      
      internal function frame388() : *
      {
         x = this.deadPosX - scaleX * 11.8;
         this.adjustSets();
      }
      
      internal function frame389() : *
      {
         x = this.deadPosX - scaleX * 17.45;
         this.adjustSets();
      }
      
      internal function frame390() : *
      {
         x = this.deadPosX - scaleX * 23.05;
         this.adjustSets();
      }
      
      internal function frame391() : *
      {
         x = this.deadPosX - scaleX * 28.45;
         this.adjustSets();
      }
      
      internal function frame392() : *
      {
         x = this.deadPosX - scaleX * 33.75;
         this.adjustSets();
      }
      
      internal function frame393() : *
      {
         x = this.deadPosX - scaleX * 38.9;
         this.adjustSets();
      }
      
      internal function frame394() : *
      {
         x = this.deadPosX - scaleX * 43.9;
         this.adjustSets();
      }
      
      internal function frame395() : *
      {
         x = this.deadPosX - scaleX * 48.8;
         this.adjustSets();
      }
      
      internal function frame396() : *
      {
         x = this.deadPosX - scaleX * 53.55;
         this.adjustSets();
      }
      
      internal function frame397() : *
      {
         x = this.deadPosX - scaleX * 58.15;
         this.adjustSets();
      }
      
      internal function frame398() : *
      {
         x = this.deadPosX - scaleX * 62.65;
         this.adjustSets();
      }
      
      internal function frame399() : *
      {
         x = this.deadPosX - scaleX * 67;
         this.adjustSets();
      }
      
      internal function frame400() : *
      {
         x = this.deadPosX - scaleX * 71.2;
         this.adjustSets();
      }
      
      internal function frame401() : *
      {
         x = this.deadPosX - scaleX * 75.3;
         this.adjustSets();
      }
      
      internal function frame402() : *
      {
         x = this.deadPosX - scaleX * 79.25;
         this.adjustSets();
      }
      
      internal function frame403() : *
      {
         x = this.deadPosX - scaleX * 83.05;
         this.adjustSets();
      }
      
      internal function frame404() : *
      {
         x = this.deadPosX - scaleX * 86.75;
         this.adjustSets();
      }
      
      internal function frame405() : *
      {
         x = this.deadPosX - scaleX * 88.5;
         this.adjustSets();
      }
      
      internal function frame406() : *
      {
         x = this.deadPosX - scaleX * 90.05;
         this.adjustSets();
      }
      
      internal function frame407() : *
      {
         x = this.deadPosX - scaleX * 91.55;
         this.adjustSets();
      }
      
      internal function frame408() : *
      {
         x = this.deadPosX - scaleX * 92.85;
         this.adjustSets();
      }
      
      internal function frame409() : *
      {
         x = this.deadPosX - scaleX * 94.05;
         this.adjustSets();
      }
      
      internal function frame410() : *
      {
         x = this.deadPosX - scaleX * 95.1;
         this.adjustSets();
      }
      
      internal function frame411() : *
      {
         x = this.deadPosX - scaleX * 96.05;
         this.adjustSets();
      }
      
      internal function frame412() : *
      {
         x = this.deadPosX - scaleX * 96.85;
         this.adjustSets();
      }
      
      internal function frame413() : *
      {
         x = this.deadPosX - scaleX * 97.5;
         this.adjustSets();
      }
      
      internal function frame414() : *
      {
         x = this.deadPosX - scaleX * 100.95;
         this.adjustSets();
      }
      
      internal function frame415() : *
      {
         x = this.deadPosX - scaleX * 103.75;
         this.adjustSets();
      }
      
      internal function frame416() : *
      {
         x = this.deadPosX - scaleX * 105.95;
         this.adjustSets();
      }
      
      internal function frame417() : *
      {
         x = this.deadPosX - scaleX * 107.5;
         this.adjustSets();
      }
      
      internal function frame418() : *
      {
         x = this.deadPosX - scaleX * 108.45;
         this.adjustSets();
      }
      
      internal function frame419() : *
      {
         x = this.deadPosX - scaleX * 108.75;
         this.adjustSets();
      }
      
      internal function frame445() : *
      {
         Audio.playSfx(SfxRevive);
         this.fillHpBar();
      }
      
      internal function frame473() : *
      {
         this.heal_mc.num_mc._txt.text = Rune.immortalMultiplier * 100 + "%";
      }
      
      internal function frame490() : *
      {
         this.changeState("idle");
      }
   }
}

