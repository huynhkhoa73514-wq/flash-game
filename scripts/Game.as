package
{
   import com.greensock.TweenLite;
   import com.newgrounds.API;
   import firebeast.Audio;
   import firebeast.CustomTimer;
   import firebeast.Data;
   import firebeast.EventList;
   import firebeast.Lib;
   import firebeast.MessageBox;
   import firebeast.Random;
   import firebeast.ReuseObject;
   import firebeast.Shake;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.ui.Keyboard;
   import flash.utils.getDefinitionByName;
   
   public class Game extends Sprite
   {
      
      public static var running:Boolean = false;
      
      public static var paused:Boolean = false;
      
      public static var preVictory:Boolean = false;
      
      public static const STAGE_WIDTH:int = 700;
      
      public static const STAGE_HEIGHT:int = 400;
      
      public static const BG_WIDTH:int = 1050;
      
      public static const BG_HEIGHT:int = 500;
      
      private var container:Sprite;
      
      private var hud:Hud;
      
      private var background:Sprite;
      
      private var hero:Hero;
      
      private var sonicWave:ReuseObject;
      
      private var runeShop:RuneShop;
      
      private var eSandVec:Vector.<ReuseObject>;
      
      private var enemies:Vector.<Enemy>;
      
      private var npc:Vector.<Npc>;
      
      private var items:Vector.<Item>;
      
      private var spears:Vector.<Spear>;
      
      private var arrows:Vector.<Arrow>;
      
      private var ntDamage:Vector.<ReuseObject>;
      
      private var skills:Vector.<Skill>;
      
      private var summary:Summary;
      
      private var questSummary:QuestSummary;
      
      private var screen:MovieClip;
      
      private var levelStart:LevelStart;
      
      private var ntGold:NtGold;
      
      private var fireballs:Vector.<Fireball>;
      
      private var firegrounds:Vector.<Fireground>;
      
      private var enemyDarkLord:EnemyDarkLord;
      
      private var dialog:Dialog;
      
      private var dialogExc:DialogExc;
      
      private var killBonus:int;
      
      private var pickpocketBonus:int;
      
      private var attackKeyPress:Boolean;
      
      private var leftSlideTap:Boolean;
      
      private var rightSlideTap:Boolean;
      
      private var upSlideTap:Boolean;
      
      private var downSlideTap:Boolean;
      
      private var movementSpeed:Number;
      
      private var cntSand:int;
      
      private var cntNtDamage:int;
      
      private var sandOnDelay:Boolean;
      
      private var cntChain:int;
      
      private var maxCntChain:int;
      
      private var chain:int;
      
      private var maxChain:int;
      
      private var nKill:int;
      
      private var onDamageUp:Boolean;
      
      private var onBlockUp:Boolean;
      
      private var onSpeedUp:Boolean;
      
      private var sfxHitDelayed:Boolean;
      
      private var firegroundExploded:Boolean;
      
      private var depthObjects:Array;
      
      private var tmWave:CustomTimer;
      
      private var tmSlide:CustomTimer;
      
      private var tmSand:CustomTimer;
      
      private var tmGhost:CustomTimer;
      
      private var tmDamageUp:CustomTimer;
      
      private var tmBlockUp:CustomTimer;
      
      private var tmSpeedUp:CustomTimer;
      
      private var tmQuest:CustomTimer;
      
      private var tmMove:CustomTimer;
      
      private var tmHit:CustomTimer;
      
      public function Game()
      {
         super();
      }
      
      private function copyPixel() : void
      {
      }
      
      public function init() : void
      {
         var _loc1_:MovieClip = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:Vector.<String> = null;
         if(LevelDesign.isQuest)
         {
            StatusHero.setLimitLevel(LevelDesign.questMaxLevels[LevelDesign.stage]);
            StatusNpc.setLimitLevel(LevelDesign.questMaxLevels[LevelDesign.stage]);
         }
         else
         {
            StatusHero.setLimitLevel(5);
            StatusNpc.setLimitLevel(5);
         }
         running = false;
         paused = false;
         preVictory = false;
         this.killBonus = 0;
         this.pickpocketBonus = 0;
         this.attackKeyPress = false;
         this.leftSlideTap = this.rightSlideTap = this.upSlideTap = this.downSlideTap = false;
         this.cntSand = 0;
         this.cntNtDamage = 0;
         this.chain = this.maxChain = 0;
         this.cntChain = this.maxCntChain = 2 * Main.FRAME_RATE;
         this.nKill = 0;
         this.sandOnDelay = false;
         this.onDamageUp = this.onBlockUp = this.onSpeedUp = false;
         this.firegroundExploded = true;
         this.container = new Sprite();
         addChild(this.container);
         this.container.x = -(BG_WIDTH - STAGE_WIDTH) / 2;
         this.container.y = -(BG_HEIGHT - STAGE_HEIGHT) / 2;
         this.hud = new Hud();
         addChild(this.hud);
         this.hud.htp_btn.addEventListener(MouseEvent.CLICK,this.onClickHtp,false,0,true);
         this.hud.pause_btn.addEventListener(MouseEvent.CLICK,this.onClickPause,false,0,true);
         this.hud.sponsor_btn.addEventListener(MouseEvent.CLICK,Main.openSponsorLinkGame,false,0,true);
         this.hud.walkthrough_btn.addEventListener(MouseEvent.CLICK,Main.openSponsorWalkthrough,false,0,true);
         this.background = new (getDefinitionByName("Background" + LevelDesign.bgId) as Class)();
         this.container.addChild(this.background);
         this.depthObjects = [];
         if(!LevelDesign.isQuest || LevelDesign.isQuest && LevelDesign.charIsActive[0])
         {
            this.hero = new Hero();
            this.container.addChild(this.hero);
            this.hero.x = BG_WIDTH / 2;
            this.hero.y = BG_HEIGHT / 2 + 50;
            if(LevelDesign.stage == 15 && !LevelDesign.isQuest)
            {
               this.hero.x -= 150;
            }
            this.depthObjects.push(this.hero);
            this.hero.addEventListener(EventList.ATTACK,this.onHeroAttack,false,0,true);
            this.hero.addEventListener(EventList.SPIN,this.onHeroSpin,false,0,true);
            if(LevelDesign.mode == LevelDesign.MODE_SUDDENDEATH)
            {
               this.hero.setHp(1);
            }
         }
         var _loc4_:Vector.<String> = Vector.<String>([null,"NpcBarbarian","NpcAssassin","NpcArcher"]);
         var _loc5_:Vector.<int> = Vector.<int>([null,BG_WIDTH / 2,BG_WIDTH / 2 - 50,BG_WIDTH / 2 + 50]);
         var _loc6_:Vector.<int> = Vector.<int>([null,BG_HEIGHT / 2,BG_HEIGHT / 2 + 100,BG_HEIGHT / 2 + 100]);
         this.npc = Vector.<Npc>([null]);
         _loc3_ = 1;
         while(_loc3_ <= 3)
         {
            if(StatusNpc.levelOf(_loc3_,1) < 2)
            {
               _loc2_ = 1;
            }
            else if(StatusNpc.levelOf(_loc3_,1) < 5)
            {
               _loc2_ = 2;
            }
            else
            {
               _loc2_ = 3;
            }
            if(!LevelDesign.isQuest && LevelDesign.stage >= StatusNpc.unlockStage[_loc3_] || LevelDesign.isQuest && LevelDesign.charIsActive[_loc3_])
            {
               this.npc[_loc3_] = new (getDefinitionByName(_loc4_[_loc3_] + _loc2_) as Class)();
               this.container.addChild(this.npc[_loc3_]);
               this.npc[_loc3_].x = _loc5_[_loc3_];
               this.npc[_loc3_].y = _loc6_[_loc3_];
               if(LevelDesign.stage == 15 && !LevelDesign.isQuest)
               {
                  this.npc[_loc3_].x -= 150;
               }
               this.depthObjects.push(this.npc[_loc3_]);
               this.npc[_loc3_].addEventListener(EventList.ATTACK,this.onNpcAttack,false,0,true);
               if(this.npc[_loc3_].hasUlti)
               {
                  this.npc[_loc3_].addEventListener(EventList.ULTI,this.onNpcUlti,false,0,true);
               }
            }
            else
            {
               this.npc[_loc3_] = null;
            }
            _loc3_++;
         }
         this.sonicWave = new SonicWave();
         this.container.addChild(this.sonicWave);
         this.sonicWave.deactivate();
         this.depthObjects.push(this.sonicWave);
         this.eSandVec = Vector.<ReuseObject>([]);
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            this.eSandVec[_loc3_] = new ESand();
            this.container.addChild(this.eSandVec[_loc3_]);
            this.eSandVec[_loc3_].deactivate();
            _loc3_++;
         }
         this.ntDamage = Vector.<ReuseObject>([]);
         _loc3_ = 0;
         while(_loc3_ < 30)
         {
            this.ntDamage[_loc3_] = new NtDamage();
            this.container.addChild(this.ntDamage[_loc3_]);
            this.ntDamage[_loc3_].deactivate();
            _loc3_++;
         }
         this.ntGold = new NtGold();
         this.container.addChild(this.ntGold);
         this.ntGold.stop();
         this.ntGold.visible = false;
         this.enemies = Vector.<Enemy>([]);
         this.items = Vector.<Item>([]);
         this.fireballs = Vector.<Fireball>([]);
         this.firegrounds = Vector.<Fireground>([]);
         this.spears = Vector.<Spear>([]);
         this.arrows = Vector.<Arrow>([]);
         if(LevelDesign.stage != 15 || LevelDesign.isQuest)
         {
            this.tmWave = new CustomTimer(LevelDesign.interval * 1000);
            this.tmWave.addEventListener(TimerEvent.TIMER,this.spawnEnemy,false,0,true);
         }
         if(!LevelDesign.isQuest)
         {
            this.tmGhost = new CustomTimer(8000);
            this.tmGhost.addEventListener(TimerEvent.TIMER,this.tmGhostTick,false,0,true);
         }
         this.tmSlide = new CustomTimer(200,1);
         this.tmSlide.addEventListener(TimerEvent.TIMER_COMPLETE,this.tmSlideComplete,false,0,true);
         this.tmSand = new CustomTimer(150,1);
         this.tmSand.addEventListener(TimerEvent.TIMER_COMPLETE,this.tmSandComplete,false,0,true);
         this.tmDamageUp = new CustomTimer(8000,1);
         this.tmDamageUp.addEventListener(TimerEvent.TIMER_COMPLETE,this.tmDamageUpComplete,false,0,true);
         this.tmBlockUp = new CustomTimer(8000,1);
         this.tmBlockUp.addEventListener(TimerEvent.TIMER_COMPLETE,this.tmBlockUpComplete,false,0,true);
         this.tmSpeedUp = new CustomTimer(8000,1);
         this.tmSpeedUp.addEventListener(TimerEvent.TIMER_COMPLETE,this.tmSpeedUpComplete,false,0,true);
         if(LevelDesign.isQuest && LevelDesign.mode == LevelDesign.MODE_TIMEATTACK)
         {
            this.tmQuest = new CustomTimer(1000,LevelDesign.time);
            this.tmQuest.addEventListener(TimerEvent.TIMER,this.tmQuestTick,false,0,true);
            this.tmQuest.addEventListener(TimerEvent.TIMER_COMPLETE,this.tmQuestComplete,false,0,true);
         }
         if(this.hero != null && !Achievement.unlocked[8])
         {
            this.tmMove = new CustomTimer(Achievement.values[8] * 1000,1);
            this.tmMove.addEventListener(TimerEvent.TIMER_COMPLETE,this.tmMoveComplete,false,0,true);
         }
         this.sfxHitDelayed = false;
         this.tmHit = new CustomTimer(140,1);
         this.tmHit.addEventListener(TimerEvent.TIMER_COMPLETE,this.tmHitComplete,false,0,true);
         var _loc7_:int = 0;
         if(this.hero != null)
         {
            _loc7_++;
            _loc1_ = this.hud.getChildByName("stat" + _loc7_ + "_mc") as MovieClip;
            _loc1_.visible = true;
            _loc1_.name_txt.text = "Davion";
            _loc1_.hp_mc.gotoAndStop(1);
            _loc1_.hp_mc._txt.text = this.hero.hp + " / " + this.hero.maxHp;
            this.hero.hudHpBar = _loc1_.hpbar_mc;
            this.hero.hudHpMc = _loc1_.hp_mc;
            this.hero.hudHpTf = _loc1_.hp_mc._txt;
         }
         _loc3_ = 1;
         while(_loc3_ <= 3)
         {
            if(this.npc[_loc3_] != null)
            {
               _loc7_++;
               _loc1_ = this.hud.getChildByName("stat" + _loc7_ + "_mc") as MovieClip;
               _loc1_.visible = true;
               _loc1_.name_txt.text = StatusNpc.names[_loc3_].substring(0,StatusNpc.names[_loc3_].indexOf(" "));
               _loc1_.hp_mc.gotoAndStop(1);
               _loc1_.hp_mc._txt.text = this.npc[_loc3_].hp + " / " + this.npc[_loc3_].maxHp;
               this.npc[_loc3_].hudHpBar = _loc1_.hpbar_mc;
               this.npc[_loc3_].hudHpMc = _loc1_.hp_mc;
               this.npc[_loc3_].hudHpTf = _loc1_.hp_mc._txt;
            }
            _loc3_++;
         }
         if(_loc7_ <= 2)
         {
            this.hud.rune_mc.y += 20;
            this.hud.stat1_mc.y += 20;
            this.hud.stat2_mc.y += 20;
         }
         this.skills = Vector.<Skill>([null]);
         _loc3_ = 1;
         while(_loc3_ <= Skill.QTY)
         {
            this.skills[_loc3_] = this.hud.getChildByName("skill" + _loc3_ + "_mc") as Skill;
            if(this.hero != null)
            {
               this.skills[_loc3_].init(_loc3_);
            }
            else
            {
               this.skills[_loc3_].visible = false;
            }
            _loc3_++;
         }
         if(!LevelDesign.isQuest)
         {
            this.hud.stage_txt.text = String(LevelDesign.stage);
            this.hud.mode_txt.text = "CAMPAIGN";
         }
         else
         {
            _loc8_ = (LevelDesign.stage + 1) / 2;
            _loc9_ = Vector.<String>([null,"ELIMINATE","SUDDEN DEATH","TIME ATTACK"]);
            this.hud.stage_txt.text = String(_loc8_);
            this.hud.mode_txt.text = _loc9_[LevelDesign.mode];
         }
         this.hud.chain_mc.visible = false;
         if(!LevelDesign.isQuest)
         {
            this.hud.kill_txt.text = "0";
         }
         else
         {
            this.hud.kill_txt.text = "0 / " + LevelDesign.totalEnemy;
         }
         if(LevelDesign.isQuest && LevelDesign.mode == LevelDesign.MODE_TIMEATTACK)
         {
            this.hud.time_mc.visible = this.hud.time_txt.visible = true;
            this.hud.time_txt.text = this.timeStringOf(LevelDesign.time);
         }
         else
         {
            this.hud.time_mc.visible = this.hud.time_txt.visible = false;
         }
         this.hud.hpbarboss_mc.visible = false;
         if(LevelDesign.stage == 15 && !LevelDesign.isQuest)
         {
            this.hud.progress_mc.visible = false;
         }
         this.hud.introskill_mc.visible = false;
         if(StatusHero.levelOf(StatusHero.DAMAGE) >= 3 && !Data.introSkill1 && !Data.introSkill2)
         {
            this.hud.introskill_mc.visible = true;
            this.hud.introskill_mc.gotoAndStop(3);
            Data.introSkill1 = Data.introSkill2 = true;
         }
         else if(StatusHero.levelOf(StatusHero.DAMAGE) >= 3 && !Data.introSkill2)
         {
            this.hud.introskill_mc.visible = true;
            this.hud.introskill_mc.gotoAndStop(2);
            Data.introSkill2 = true;
         }
         else if(StatusHero.levelOf(StatusHero.DAMAGE) >= 1 && !Data.introSkill1)
         {
            this.hud.introskill_mc.visible = true;
            this.hud.introskill_mc.gotoAndStop(1);
            Data.introSkill1 = true;
         }
         if(!Data.introBasic)
         {
            TweenLite.delayedCall(0.5,Main.initIntroBasic);
            Data.introBasic = true;
         }
         else if(!Data.introRune && !LevelDesign.isQuest && LevelDesign.stage == 2)
         {
            TweenLite.delayedCall(0.5,Main.initIntroRune);
            Data.introRune = true;
         }
         else if(Data.introRune)
         {
            TweenLite.delayedCall(0.5,this.initRuneShop);
         }
         else
         {
            this.start();
         }
         Data.save();
         this.sortDepth();
      }
      
      public function destroy() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Enemy = null;
         try
         {
            removeEventListener(Event.ENTER_FRAME,this.enterFrame);
            stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.movementKeyDown);
            stage.removeEventListener(KeyboardEvent.KEY_UP,this.movementKeyUp);
            stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.keyDown);
            stage.removeEventListener(KeyboardEvent.KEY_UP,this.keyUp);
            _loc1_ = 1;
            while(_loc1_ <= Skill.QTY)
            {
               this.skills[_loc1_] = null;
               _loc1_++;
            }
            this.skills = null;
            if(this.tmMove != null)
            {
               this.tmMove.removeEventListener(TimerEvent.TIMER_COMPLETE,this.tmMoveComplete);
               this.tmMove = null;
            }
            if(this.tmQuest != null)
            {
               this.tmQuest.removeEventListener(TimerEvent.TIMER,this.tmQuestTick);
               this.tmQuest.removeEventListener(TimerEvent.TIMER_COMPLETE,this.tmQuestComplete);
               this.tmQuest = null;
            }
            this.tmSpeedUp.stop();
            this.tmSpeedUp.removeEventListener(TimerEvent.TIMER_COMPLETE,this.tmSpeedUpComplete);
            this.tmSpeedUp = null;
            this.tmBlockUp.stop();
            this.tmBlockUp.removeEventListener(TimerEvent.TIMER_COMPLETE,this.tmBlockUpComplete);
            this.tmBlockUp = null;
            this.tmDamageUp.stop();
            this.tmDamageUp.removeEventListener(TimerEvent.TIMER_COMPLETE,this.tmDamageUpComplete);
            this.tmDamageUp = null;
            this.tmSand.stop();
            this.tmSand.removeEventListener(TimerEvent.TIMER_COMPLETE,this.tmSandComplete);
            this.tmSand = null;
            this.tmSlide.stop();
            this.tmSlide.removeEventListener(TimerEvent.TIMER_COMPLETE,this.tmSlideComplete);
            this.tmSlide = null;
            if(this.tmGhost != null)
            {
               this.tmGhost.stop();
               this.tmGhost.removeEventListener(TimerEvent.TIMER,this.tmGhostTick);
               this.tmGhost = null;
            }
            if(this.tmWave != null)
            {
               this.tmWave.stop();
               this.tmWave.removeEventListener(TimerEvent.TIMER,this.spawnEnemy);
               this.tmWave = null;
            }
            _loc1_ = 0;
            while(_loc1_ < this.enemies.length)
            {
               this.enemies[_loc1_].removeEventListener(EventList.ATTACK,this.onEnemyAttack);
               this.enemies[_loc1_].removeEventListener(EventList.DEAD,this.onEnemyDead);
               this.enemies[_loc1_].removeEventListener(EventList.CHARGE,this.onEnemyCharge);
               this.enemies[_loc1_].removeEventListener(EventList.EARTHSLAM,this.onEnemyEarthslam);
               this.enemies[_loc1_].removeEventListener(EventList.TELEPORT,this.onEnemyTeleport);
               this.enemies[_loc1_].removeEventListener(EventList.DROP_ITEM,this.onEnemyDropItem);
               this.enemies[_loc1_].destroy();
               this.container.removeChild(this.enemies[_loc1_]);
               this.enemies[_loc1_] = null;
               _loc1_++;
            }
            this.enemies = null;
            _loc1_ = 0;
            while(_loc1_ < this.items.length)
            {
               this.items[_loc1_].removeEventListener(EventList.DESTROY,this.onItemDestroy);
               this.items[_loc1_].destroy();
               this.container.removeChild(this.items[_loc1_]);
               this.items[_loc1_] = null;
               _loc1_++;
            }
            this.items = null;
            _loc1_ = 0;
            while(_loc1_ < this.fireballs.length)
            {
               this.fireballs[_loc1_].removeEventListener(EventList.COMPLETE,this.fireballComplete);
               this.container.removeChild(this.fireballs[_loc1_]);
               this.fireballs[_loc1_] = null;
               _loc1_++;
            }
            this.fireballs = null;
            _loc1_ = 0;
            while(_loc1_ < this.spears.length)
            {
               this.spears[_loc1_].removeEventListener(EventList.COMPLETE,this.spearComplete);
               this.container.removeChild(this.spears[_loc1_]);
               this.spears[_loc1_] = null;
               _loc1_++;
            }
            this.spears = null;
            _loc1_ = 0;
            while(_loc1_ < this.arrows.length)
            {
               this.arrows[_loc1_].removeEventListener(EventList.COMPLETE,this.arrowComplete);
               this.container.removeChild(this.arrows[_loc1_]);
               this.arrows[_loc1_] = null;
               _loc1_++;
            }
            this.arrows = null;
            _loc1_ = 0;
            while(_loc1_ < 30)
            {
               this.container.removeChild(this.ntDamage[_loc1_]);
               this.ntDamage[_loc1_] = null;
               _loc1_++;
            }
            this.ntDamage = null;
            _loc1_ = 0;
            while(_loc1_ < 3)
            {
               this.container.removeChild(this.eSandVec[_loc1_]);
               this.eSandVec[_loc1_] = null;
               _loc1_++;
            }
            this.eSandVec = null;
            this.container.removeChild(this.sonicWave);
            this.sonicWave = null;
            _loc1_ = 1;
            while(_loc1_ <= 3)
            {
               if(this.npc[_loc1_] != null)
               {
                  this.npc[_loc1_].removeEventListener(EventList.ATTACK,this.onNpcAttack);
                  this.npc[_loc1_].removeEventListener(EventList.ULTI,this.onNpcUlti);
                  this.npc[_loc1_].destroy();
                  this.container.removeChild(this.npc[_loc1_]);
                  this.npc[_loc1_] = null;
               }
               _loc1_++;
            }
            this.npc = null;
            if(this.hero != null)
            {
               this.hero.removeEventListener(EventList.ATTACK,this.onHeroAttack);
               this.hero.removeEventListener(EventList.SPIN,this.onHeroSpin);
               if(this.hero.state != "dead")
               {
                  this.hero.destroy();
               }
               this.container.removeChild(this.hero);
               this.hero = null;
            }
            _loc1_ = 0;
            while(_loc1_ < this.depthObjects.length)
            {
               if(this.depthObjects[_loc1_] is Enemy)
               {
                  _loc2_ = this.depthObjects[_loc1_] as Enemy;
                  _loc2_.removeEventListener(EventList.DEAD,this.onEnemyDead);
               }
               this.depthObjects[_loc1_] = null;
               _loc1_++;
            }
            this.depthObjects = null;
            this.container.removeChild(this.background);
            this.background = null;
            this.hud.htp_btn.removeEventListener(MouseEvent.CLICK,this.onClickHtp);
            this.hud.pause_btn.removeEventListener(MouseEvent.CLICK,this.onClickPause);
            removeChild(this.hud);
            this.hud = null;
            removeChild(this.container);
            this.container = null;
            Audio.destroyAllBgm();
            StatusHero.setLimitLevel(StatusHero.maxLevel);
            StatusNpc.setLimitLevel(StatusNpc.maxLevel);
            Rune.resetLevels();
         }
         catch(e:Error)
         {
         }
      }
      
      public function start() : void
      {
         var _loc1_:MovieClip = null;
         var _loc2_:int = 0;
         running = true;
         if(this.hero != null)
         {
            this.hero.applyRunes();
         }
         var _loc3_:int = 1;
         while(_loc3_ <= 3)
         {
            if(this.npc[_loc3_] != null)
            {
               this.npc[_loc3_].applyRunes();
               if(this.npc[_loc3_].hasUlti)
               {
                  this.npc[_loc3_].tmCharge.start();
               }
            }
            _loc3_++;
         }
         if(Rune.levelOf(Rune.VITALITY) > 0)
         {
            if(this.hero != null)
            {
               this.hero.hudHpMc.gotoAndStop(2);
               this.hero.hudHpTf = this.hero.hudHpMc._txt;
               this.hero.hudHpTf.text = this.hero.hp + " / " + this.hero.maxHp;
            }
            _loc3_ = 1;
            while(_loc3_ <= 3)
            {
               if(this.npc[_loc3_] != null)
               {
                  this.npc[_loc3_].hudHpMc.gotoAndStop(2);
                  this.npc[_loc3_].hudHpTf = this.npc[_loc3_].hudHpMc._txt;
                  this.npc[_loc3_].hudHpTf.text = this.npc[_loc3_].hp + " / " + this.npc[_loc3_].maxHp;
               }
               _loc3_++;
            }
         }
         _loc2_ = 0;
         _loc3_ = 1;
         while(_loc3_ <= Rune.VARIANT)
         {
            if(Rune.levelOf(_loc3_) > 0)
            {
               _loc2_++;
               _loc1_ = this.hud.rune_mc.getChildByName("rune" + _loc2_ + "_mc") as MovieClip;
               _loc1_.visible = true;
               _loc1_.gotoAndStop(_loc3_);
            }
            _loc3_++;
         }
         if(this.tmWave != null)
         {
            this.tmWave.start();
         }
         if(this.tmGhost != null)
         {
            this.tmGhost.start();
         }
         if(this.tmQuest != null)
         {
            this.tmQuest.start();
         }
         if(this.tmMove != null)
         {
            this.tmMove.start();
         }
         addEventListener(Event.ENTER_FRAME,this.enterFrame,false,0,true);
         if(this.hero != null)
         {
            this.hero.hudReviveRune = _loc1_;
            stage.addEventListener(KeyboardEvent.KEY_DOWN,this.movementKeyDown,false,0,true);
            stage.addEventListener(KeyboardEvent.KEY_UP,this.movementKeyUp,false,0,true);
            stage.addEventListener(KeyboardEvent.KEY_DOWN,this.keyDown,false,0,true);
            stage.addEventListener(KeyboardEvent.KEY_UP,this.keyUp,false,0,true);
         }
         if(this.enemyDarkLord != null)
         {
            this.enemyDarkLord.start();
         }
         this.initLevelStart();
         if(LevelDesign.stage != 15 || LevelDesign.isQuest)
         {
            Audio.playBgm(Audio.BGM_GAMEPLAY + LevelDesign.bgId,true,true);
            Audio.fadeIn(Audio.BGM_GAMEPLAY + LevelDesign.bgId,0.5);
         }
      }
      
      public function restart() : void
      {
         LevelDesign.init(LevelDesign.stage,LevelDesign.isQuest);
         Audio.destroyBgm(Audio.BGM_GAMEPLAY + LevelDesign.bgId);
         this.destroy();
         this.init();
      }
      
      public function win() : void
      {
         this.end();
         if(this.hero != null)
         {
            this.hero.changeState("idle");
            if(!LevelDesign.isQuest && this.hero.hp == this.hero.maxHp)
            {
               Achievement.unlock(7);
            }
         }
         var _loc1_:int = 0;
         while(_loc1_ < this.npc.length)
         {
            if(this.npc[_loc1_] != null)
            {
               this.npc[_loc1_].changeState("idle");
            }
            _loc1_++;
         }
         Audio.fadeOut(Audio.BGM_GAMEPLAY + LevelDesign.bgId,0.5);
         TweenLite.delayedCall(1,this.initWinScreen);
      }
      
      public function lose() : void
      {
         this.end();
         var _loc1_:int = 0;
         while(_loc1_ < this.npc.length)
         {
            if(this.npc[_loc1_] != null)
            {
               this.npc[_loc1_].changeState("idle");
            }
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < this.enemies.length)
         {
            if(this.enemies[_loc1_].state != "earthslam")
            {
               this.enemies[_loc1_].changeState("idle");
            }
            _loc1_++;
         }
         stage.frameRate = 15;
         Audio.fadeOut(Audio.BGM_GAMEPLAY + LevelDesign.bgId,0.5);
         Achievement.incValue(27);
         TweenLite.delayedCall(4,this.initLoseScreen);
      }
      
      public function end() : void
      {
         running = false;
         stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.movementKeyDown);
         stage.removeEventListener(KeyboardEvent.KEY_UP,this.movementKeyUp);
         stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.keyDown);
         stage.removeEventListener(KeyboardEvent.KEY_UP,this.keyUp);
         if(this.enemyDarkLord != null)
         {
            this.enemyDarkLord.end();
         }
         if(this.tmWave != null)
         {
            this.tmWave.stop();
            this.tmWave.removeEventListener(TimerEvent.TIMER,this.spawnEnemy);
            this.tmWave = null;
         }
         if(this.tmQuest != null)
         {
            this.tmQuest.stop();
         }
         if(this.tmMove != null)
         {
            this.tmMove.stop();
         }
         if(this.tmGhost != null)
         {
            this.tmGhost.stop();
         }
      }
      
      public function pause() : void
      {
         var _loc1_:int = 0;
         paused = true;
         this.attackKeyPress = false;
         if(this.levelStart != null)
         {
            Lib.stopAnimation(this.levelStart);
         }
         if(this.hero != null)
         {
            this.hero.pause();
         }
         if(this.sonicWave.isActive())
         {
            Lib.stopAnimation(this.sonicWave);
         }
         _loc1_ = 0;
         while(_loc1_ < this.eSandVec.length)
         {
            if(this.eSandVec[_loc1_] != null)
            {
               this.eSandVec[_loc1_].stop();
            }
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < this.enemies.length)
         {
            if(this.enemies[_loc1_] != null)
            {
               this.enemies[_loc1_].pause();
            }
            _loc1_++;
         }
         _loc1_ = 1;
         while(_loc1_ < this.npc.length)
         {
            if(this.npc[_loc1_] != null)
            {
               this.npc[_loc1_].pause();
            }
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < this.items.length)
         {
            if(this.items[_loc1_] != null)
            {
               this.items[_loc1_].pause();
            }
            _loc1_++;
         }
         if(this.tmWave != null)
         {
            this.tmWave.pause();
         }
         if(this.tmSlide != null)
         {
            this.tmSlide.pause();
         }
         if(this.tmSand != null)
         {
            this.tmSand.pause();
         }
         if(this.tmGhost != null)
         {
            this.tmGhost.pause();
         }
         if(this.tmDamageUp != null)
         {
            this.tmDamageUp.pause();
         }
         if(this.tmBlockUp != null)
         {
            this.tmBlockUp.pause();
         }
         if(this.tmSpeedUp != null)
         {
            this.tmSpeedUp.pause();
         }
         if(this.tmQuest != null)
         {
            this.tmQuest.pause();
         }
         if(this.tmMove != null)
         {
            this.tmMove.pause();
         }
      }
      
      public function resume() : void
      {
         var _loc1_:int = 0;
         paused = false;
         if(this.levelStart != null)
         {
            Lib.playAnimation(this.levelStart);
         }
         if(this.hero != null)
         {
            this.hero.resume();
         }
         if(this.sonicWave.isActive())
         {
            Lib.playAnimation(this.sonicWave);
         }
         _loc1_ = 0;
         while(_loc1_ < this.eSandVec.length)
         {
            if(this.eSandVec[_loc1_] != null)
            {
               this.eSandVec[_loc1_].play();
            }
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < this.enemies.length)
         {
            if(this.enemies[_loc1_] != null)
            {
               this.enemies[_loc1_].resume();
            }
            _loc1_++;
         }
         _loc1_ = 1;
         while(_loc1_ < this.npc.length)
         {
            if(this.npc[_loc1_] != null)
            {
               this.npc[_loc1_].resume();
            }
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < this.items.length)
         {
            if(this.items[_loc1_] != null)
            {
               this.items[_loc1_].resume();
            }
            _loc1_++;
         }
         if(this.tmWave != null)
         {
            this.tmWave.resume();
         }
         if(this.tmSlide != null)
         {
            this.tmSlide.resume();
         }
         if(this.tmSand != null)
         {
            this.tmSand.resume();
         }
         if(this.tmGhost != null)
         {
            this.tmGhost.resume();
         }
         if(this.tmDamageUp != null)
         {
            this.tmDamageUp.resume();
         }
         if(this.tmBlockUp != null)
         {
            this.tmBlockUp.resume();
         }
         if(this.tmSpeedUp != null)
         {
            this.tmSpeedUp.resume();
         }
         if(this.tmQuest != null)
         {
            this.tmQuest.resume();
         }
         if(this.tmMove != null)
         {
            this.tmMove.resume();
         }
      }
      
      private function earthquakeStart() : void
      {
         Shake.to(this.container,10,4);
         Audio.playSfx(SfxEarthquake);
         TweenLite.delayedCall(4,this.showBossDialog);
      }
      
      private function showBossDialog() : void
      {
         this.dialogExc = new DialogExc();
         this.container.addChild(this.dialogExc);
         this.dialogExc.x = 175;
         this.dialogExc.y = 50;
         Audio.playSfx(SfxExc);
         this.addEnemy(Enemy.TYPE_DARKLORD);
         this.enemyDarkLord.scaleX = -1;
         this.enemyDarkLord.x = BG_WIDTH / 2 + 150;
         this.enemyDarkLord.y = BG_HEIGHT / 2 + 50;
         this.enemyDarkLord.gotoAndPlay("dialog");
         this.enemyDarkLord.addEventListener(EventList.COMPLETE,this.bossDialogComplete,false,0,true);
         this.dialog = new Dialog();
         this.container.addChild(this.dialog);
         this.dialog.x = 175;
         this.dialog.y = 50;
         Audio.playBgm(Audio.BGM_GAMEPLAY + LevelDesign.bgId,true,true);
         Audio.fadeIn(Audio.BGM_GAMEPLAY + LevelDesign.bgId,0.5);
      }
      
      private function bossDialogComplete(param1:Event) : void
      {
         this.enemyDarkLord.removeEventListener(EventList.COMPLETE,this.bossDialogComplete);
         this.container.removeChild(this.dialogExc);
         this.dialogExc = null;
         this.container.removeChild(this.dialog);
         this.dialog = null;
         this.hud.hpbarboss_mc.visible = true;
         this.hud.hpbarboss_mc.hpbar_mc.setPercent(0);
         Audio.playSfx(SfxBossHpBar);
         TweenLite.to(this.hud.hpbarboss_mc.hpbar_mc.bar_mc,1,{
            "x":this.hud.hpbarboss_mc.hpbar_mc.bar_mc.width,
            "onComplete":this.start
         });
      }
      
      private function initLevelStart() : void
      {
         this.levelStart = new LevelStart();
         addChild(this.levelStart);
         this.levelStart.addEventListener(EventList.COMPLETE,this.onCompleteLevelStart,false,0,true);
      }
      
      private function onCompleteLevelStart(param1:Event) : void
      {
         this.levelStart.removeEventListener(EventList.COMPLETE,this.onCompleteLevelStart);
         removeChild(this.levelStart);
         this.levelStart = null;
         var _loc2_:int = 1;
         while(_loc2_ <= 3)
         {
            if(!Data.introNpc[_loc2_] && !LevelDesign.isQuest && LevelDesign.stage >= StatusNpc.unlockStage[_loc2_])
            {
               Main.initIntroNpc(_loc2_);
               Data.introNpc[_loc2_] = true;
               Achievement.unlock(17 + _loc2_);
            }
            _loc2_++;
         }
         if(LevelDesign.isQuest && this.hero == null)
         {
            if(!Data.introCamera)
            {
               Data.introCamera = true;
               Main.initIntroCamera();
            }
         }
      }
      
      private function initWinScreen() : void
      {
         this.screen = new WinScreen();
         addChild(this.screen);
         this.screen.addEventListener(EventList.COMPLETE,this.onCompleteWinScreen,false,0,true);
         Audio.playSfx(SfxWin);
      }
      
      private function onCompleteWinScreen(param1:Event) : void
      {
         this.screen.removeEventListener(EventList.COMPLETE,this.onCompleteWinScreen);
         removeChild(this.screen);
         this.screen = null;
         if(!LevelDesign.isQuest)
         {
            this.initSummary(1);
         }
         else
         {
            this.initQuestSummary(1);
         }
      }
      
      private function initLoseScreen() : void
      {
         stage.frameRate = Main.FRAME_RATE;
         this.screen = new LoseScreen();
         addChild(this.screen);
         this.screen.addEventListener(EventList.COMPLETE,this.onCompleteLoseScreen,false,0,true);
         Audio.playSfx(SfxLose);
      }
      
      private function onCompleteLoseScreen(param1:Event) : void
      {
         if(this.screen != null)
         {
            this.screen.removeEventListener(EventList.COMPLETE,this.onCompleteWinScreen);
            removeChild(this.screen);
            this.screen = null;
         }
         if(!LevelDesign.isQuest)
         {
            this.initSummary(2);
         }
         else
         {
            this.initQuestSummary(2);
         }
      }
      
      private function initSummary(param1:int) : void
      {
         var _loc2_:int = param1 == 1 ? LevelDesign.rewards[LevelDesign.stage] : 0;
         var _loc3_:int = 0.0025 * LevelDesign.rewards[LevelDesign.stage] * this.maxChain;
         var _loc4_:int = _loc2_ + this.killBonus + _loc3_;
         this.summary = new Summary();
         addChild(this.summary);
         this.summary._mc.result_mc.gotoAndStop(param1);
         this.summary._mc.reward_txt.text = Lib.cashStringOf(_loc2_);
         this.summary._mc.kill_txt.text = Lib.cashStringOf(this.killBonus);
         this.summary._mc.chain_txt.text = Lib.cashStringOf(_loc3_);
         this.summary._mc.total_txt.text = Lib.cashStringOf(_loc4_);
         this.summary._mc.retry_btn.addEventListener(MouseEvent.CLICK,this.onClickSummary,false,0,true);
         this.summary._mc.ok_btn.addEventListener(MouseEvent.CLICK,this.onClickSummary,false,0,true);
         if(param1 == 1)
         {
            this.summary._mc.moregames_btn.addEventListener(MouseEvent.CLICK,Main.openSponsorLinkWinPlayMore,false,0,true);
            this.summary.sponsor_btn.addEventListener(MouseEvent.CLICK,Main.openSponsorLinkWin,false,0,true);
            this.summary.walkthrough_btn.addEventListener(MouseEvent.CLICK,Main.openSponsorWalkthrough,false,0,true);
            this.summary.joinus_btn.addEventListener(MouseEvent.CLICK,Main.openSponsorJoinUs,false,0,true);
         }
         else
         {
            this.summary._mc.moregames_btn.addEventListener(MouseEvent.CLICK,Main.openSponsorLinkDefeatPlayMore,false,0,true);
            this.summary.sponsor_btn.addEventListener(MouseEvent.CLICK,Main.openSponsorLinkDefeat,false,0,true);
            this.summary.walkthrough_btn.addEventListener(MouseEvent.CLICK,Main.openSponsorWalkthrough,false,0,true);
            this.summary.joinus_btn.addEventListener(MouseEvent.CLICK,Main.openSponsorJoinUs,false,0,true);
         }
         if(param1 == 1)
         {
            Data.clearStage(LevelDesign.stage);
            Audio.playBgm(Audio.BGM_SUMMARY,true);
            if(LevelDesign.stage == 15)
            {
               API.unlockMedal("Mighty Knight");
            }
         }
         Data.incGold(_loc4_);
         Data.incGold(this.pickpocketBonus);
         Data.save();
      }
      
      private function destroySummary() : void
      {
         this.summary._mc.retry_btn.addEventListener(MouseEvent.CLICK,this.onClickSummary);
         this.summary._mc.ok_btn.addEventListener(MouseEvent.CLICK,this.onClickSummary);
         removeChild(this.summary);
         this.summary = null;
      }
      
      private function onClickSummary(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name.substring(0,_loc2_.name.indexOf("_btn")))
         {
            case "retry":
               this.destroySummary();
               Main.addTransition(this.restart);
               break;
            case "ok":
               if(!Data.endingPlayed && LevelDesign.stage == 15 && !LevelDesign.isQuest && this.summary._mc.result_mc.currentFrame == 1)
               {
                  Data.endingPlayed = true;
                  Data.save();
                  Audio.destroyAllBgm();
                  Main.addTransition(Main.initEnding);
               }
               else
               {
                  Main.addTransition(Main.gameToMenu);
               }
               this.destroySummary();
         }
         Audio.playSfx(SfxClick);
      }
      
      private function initQuestSummary(param1:int) : void
      {
         this.questSummary = new QuestSummary();
         addChild(this.questSummary);
         this.questSummary._mc.window_mc.gotoAndStop(param1);
         this.questSummary._mc.retry_btn.addEventListener(MouseEvent.CLICK,this.onClickQuestSummary,false,0,true);
         this.questSummary._mc.ok_btn.addEventListener(MouseEvent.CLICK,this.onClickQuestSummary,false,0,true);
         if(param1 == 1)
         {
            this.questSummary._mc.window_mc.reward_txt.text = Lib.cashStringOf(LevelDesign.questRewards[LevelDesign.stage]);
            Data.clearQuest(LevelDesign.stage);
            Data.incGold(LevelDesign.questRewards[LevelDesign.stage]);
            Audio.playBgm(Audio.BGM_SUMMARY,true);
            if(Data.numberQuestCleared == 28)
            {
               API.unlockMedal("Heroic Knight");
            }
         }
         if(param1 == 1)
         {
            this.summary._mc.moregames_btn.addEventListener(MouseEvent.CLICK,Main.openSponsorLinkWinPlayMore,false,0,true);
            this.summary.sponsor_btn.addEventListener(MouseEvent.CLICK,Main.openSponsorLinkWin,false,0,true);
            this.summary.walkthrough_btn.addEventListener(MouseEvent.CLICK,Main.openSponsorWalkthrough,false,0,true);
            this.summary.joinus_btn.addEventListener(MouseEvent.CLICK,Main.openSponsorJoinUs,false,0,true);
         }
         else
         {
            this.summary._mc.moregames_btn.addEventListener(MouseEvent.CLICK,Main.openSponsorLinkDefeatPlayMore,false,0,true);
            this.summary.sponsor_btn.addEventListener(MouseEvent.CLICK,Main.openSponsorLinkDefeat,false,0,true);
            this.summary.walkthrough_btn.addEventListener(MouseEvent.CLICK,Main.openSponsorWalkthrough,false,0,true);
            this.summary.joinus_btn.addEventListener(MouseEvent.CLICK,Main.openSponsorJoinUs,false,0,true);
         }
         Data.incGold(this.pickpocketBonus);
         Data.save();
      }
      
      private function destroyQuestSummary() : void
      {
         this.questSummary._mc.retry_btn.addEventListener(MouseEvent.CLICK,this.onClickQuestSummary);
         this.questSummary._mc.ok_btn.addEventListener(MouseEvent.CLICK,this.onClickQuestSummary);
         removeChild(this.questSummary);
         this.questSummary = null;
      }
      
      private function onClickQuestSummary(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name.substring(0,_loc2_.name.indexOf("_btn")))
         {
            case "retry":
               this.destroyQuestSummary();
               Main.addTransition(this.restart);
               break;
            case "ok":
               this.destroyQuestSummary();
               Main.addTransition(Main.gameToMenu);
         }
         Audio.playSfx(SfxClick);
      }
      
      public function initRuneShop() : void
      {
         Rune.resetLevels();
         this.runeShop = new RuneShop();
         addChild(this.runeShop);
         this.runeShop.addEventListener(EventList.COMPLETE,this.runeShopComplete,false,0,true);
      }
      
      private function runeShopComplete(param1:Event) : void
      {
         if(LevelDesign.stage == 15 && !LevelDesign.isQuest)
         {
            TweenLite.delayedCall(1,this.earthquakeStart);
         }
         else
         {
            this.start();
         }
         this.runeShop.removeEventListener(EventList.COMPLETE,this.runeShopComplete);
         removeChild(this.runeShop);
         this.runeShop = null;
      }
      
      private function onHeroAttack(param1:Event) : void
      {
         var _loc2_:Enemy = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Number = NaN;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc7_:Boolean = false;
         var _loc10_:int = 100;
         var _loc11_:int = 40;
         var _loc12_:int = 0;
         while(_loc12_ < this.enemies.length)
         {
            _loc2_ = this.enemies[_loc12_];
            _loc3_ = _loc2_.x - this.hero.x;
            _loc4_ = _loc2_.y - this.hero.y;
            if((this.hero.scaleX == Hero.LEFT && _loc3_ <= 0 && _loc3_ >= -_loc10_ || this.hero.scaleX == Hero.RIGHT && _loc3_ >= 0 && _loc3_ <= _loc10_) && Math.abs(_loc4_) <= _loc11_ && _loc2_.state != "revive" && _loc2_.state != "up" && _loc2_.state != "in" && _loc2_.state != "out")
            {
               _loc8_ = this.hero.damage;
               _loc8_ = _loc8_ + (this.hero.combo - 1) * (0.1 * this.hero.damage);
               if(this.onDamageUp)
               {
                  _loc8_ += _loc8_ * Item.values[Item.DAMAGE_UP];
               }
               if(this.hero.scaleX != _loc2_.dir)
               {
                  _loc9_ = this.hitEnemy(_loc2_,this.hero,_loc8_,5,this.hero.isHighDamage(_loc8_));
                  if(_loc2_.state != "dead")
                  {
                     if(!_loc2_.isBoss && _loc2_.type != Enemy.TYPE_DARKLORD)
                     {
                        _loc6_ = this.hero.combo < 3 ? 7 : 25;
                        _loc3_ = _loc2_.x - this.hero.x;
                        _loc4_ = _loc2_.y - this.hero.y;
                        _loc5_ = Math.atan2(_loc4_,_loc3_);
                        _loc2_.knockback(_loc6_,Math.cos(_loc5_),Math.sin(_loc5_));
                     }
                  }
               }
               else
               {
                  _loc9_ = this.hitEnemy(_loc2_,this.hero,_loc8_,10,this.hero.isHighDamage(_loc8_));
               }
               if(!this.hero.isHighDamage(_loc8_))
               {
                  this.addNtDamage(_loc2_,_loc9_,1,1);
               }
               else
               {
                  this.addNtDamage(_loc2_,_loc9_,2,2);
               }
               if(this.hero.combo == 3)
               {
                  Audio.playSfx(getDefinitionByName("SfxVoYell" + Random.integer(1,4)) as Class);
               }
               this.checkTargetChange(_loc2_,this.hero);
               _loc7_ = true;
            }
            _loc12_++;
         }
         if(_loc7_)
         {
            TweenLite.delayedCall(2,Shake.to,[this.container,6,0.2],true);
            Audio.playSfx(getDefinitionByName("SfxEnemyHit" + Random.integer(2,3)) as Class);
         }
         Achievement.incValue(6);
      }
      
      private function onHeroSpin(param1:Event) : void
      {
         var _loc2_:Enemy = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Number = NaN;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc7_:Boolean = false;
         var _loc11_:int = 100 + (StatusHero.levelOf(StatusHero.DAMAGE) - 3) * 10;
         var _loc12_:int = 60;
         _loc9_ = 5 + (StatusHero.levelOf(StatusHero.DAMAGE) - 3) * 4;
         _loc8_ = this.hero.damage * 2.5 / _loc9_;
         var _loc13_:int = 0;
         while(_loc13_ < this.enemies.length)
         {
            _loc2_ = this.enemies[_loc13_];
            _loc3_ = _loc2_.x - this.hero.x;
            _loc4_ = _loc2_.y - (this.hero.y - 30);
            if(Math.abs(_loc3_) <= _loc11_ && Math.abs(_loc4_) <= _loc12_ && _loc2_.state != "revive" && _loc2_.state != "up" && _loc2_.state != "in" && _loc2_.state != "out")
            {
               _loc10_ = this.hitEnemy(_loc2_,this.hero,_loc8_,100,false);
               this.addNtDamage(_loc2_,_loc10_,1,3);
               _loc7_ = true;
            }
            _loc13_++;
         }
         if(_loc7_)
         {
            Audio.playSfx(SfxSpinHit);
         }
      }
      
      private function hitHero(param1:int, param2:Boolean = true, param3:Boolean = true, param4:Boolean = false) : Boolean
      {
         var _loc6_:int = 0;
         if(this.hero.onSpin())
         {
            return false;
         }
         var _loc5_:int = this.hero.block;
         if(this.onBlockUp)
         {
            _loc5_ += Item.values[Item.BLOCK_UP];
         }
         if(Random.successionRate(_loc5_))
         {
            this.hero.blockAttack();
            Achievement.incValue(3);
            return false;
         }
         if(!this.hero.onFiring() && param2)
         {
            if(param3)
            {
               this.hero.changeState("hit_front");
            }
            else
            {
               this.hero.changeState("hit_back");
            }
         }
         this.hero.decHp(param1,param4);
         if(this.hero.state == "dead")
         {
            if(!param3)
            {
               this.hero.scaleX = -this.hero.scaleX;
            }
            this.hero.destroy();
            this.lose();
         }
         else if(this.hero.state == "revive")
         {
            _loc6_ = 1;
            while(_loc6_ <= Skill.QTY)
            {
               this.skills[_loc6_].cooldownComplete();
               _loc6_++;
            }
         }
         Audio.playSfx(SfxHeroHit);
         Audio.playSfx(getDefinitionByName("SfxVoHit" + Random.integer(1,3)) as Class);
         return true;
      }
      
      public function incChain() : void
      {
         ++this.chain;
         if(this.chain > this.maxChain)
         {
            this.maxChain = this.chain;
         }
         this.hud.chain_mc.num_mc._txt.text = String(this.chain);
         this.hud.chain_mc.num_mc.scaleX = this.hud.chain_mc.num_mc.scaleY = 3;
         TweenLite.to(this.hud.chain_mc.num_mc,0.2,{
            "scaleX":1,
            "scaleY":1,
            "alpha":1
         });
         this.hud.chain_mc.text_mc.gotoAndPlay(1);
         this.cntChain = this.maxCntChain;
         this.hud.chain_mc.visible = true;
      }
      
      private function onNpcAttack(param1:Event) : void
      {
         var _loc3_:Enemy = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc11_:int = 0;
         var _loc2_:Npc = param1.currentTarget as Npc;
         var _loc8_:Boolean = false;
         var _loc9_:int = 50;
         var _loc10_:int = 30;
         if(_loc2_.type == Npc.TYPE_ARCHER)
         {
            _loc6_ = _loc2_.damage;
            if(this.onDamageUp)
            {
               _loc6_ += _loc6_ * Item.values[Item.DAMAGE_UP];
            }
            this.addArrow(Arrow.TYPE_NORMAL,_loc6_,_loc2_.x + _loc2_.scaleX * 35,_loc2_.y - 20);
         }
         else
         {
            _loc11_ = 0;
            while(_loc11_ < this.enemies.length)
            {
               _loc3_ = this.enemies[_loc11_];
               _loc4_ = _loc3_.x - _loc2_.x;
               _loc5_ = _loc3_.y - _loc2_.y;
               if((_loc2_.scaleX == Hero.LEFT && _loc4_ <= 0 && _loc4_ >= -_loc9_ || _loc2_.scaleX == Hero.RIGHT && _loc4_ >= 0 && _loc4_ <= _loc9_) && Math.abs(_loc5_) <= _loc10_ && _loc3_.state != "revive" && _loc3_.state != "up" && _loc3_.state != "in" && _loc3_.state != "out")
               {
                  _loc8_ = true;
                  _loc6_ = _loc2_.damage;
                  if(_loc2_.type == Npc.TYPE_BARBARIAN && StatusNpc.levelOf(StatusNpc.TYPE_BARBARIAN,StatusNpc.SKILL_2) > 0)
                  {
                     _loc6_ = (_loc2_ as NpcBarbarian).furyAuraDamage(_loc6_);
                  }
                  if(this.onDamageUp)
                  {
                     _loc6_ += _loc6_ * Item.values[Item.DAMAGE_UP];
                  }
                  _loc7_ = this.hitEnemy(_loc3_,_loc2_,_loc6_,5,_loc2_.isHighDamage(_loc6_));
                  if(!_loc2_.isHighDamage(_loc6_))
                  {
                     this.addNtDamage(_loc3_,_loc7_,1,1);
                  }
                  else
                  {
                     this.addNtDamage(_loc3_,_loc7_,2,2);
                  }
                  if(_loc2_.type == Npc.TYPE_ASSASSIN && StatusNpc.levelOf(StatusNpc.TYPE_ASSASSIN,StatusNpc.SKILL_2) > 0)
                  {
                     if(Random.successionRate((_loc2_ as NpcAssassin).pickpocketChance))
                     {
                        this.pickpocketBonus += 100;
                        this.ntGold.visible = true;
                        this.ntGold.gotoAndPlay(1);
                        this.ntGold._mc._txt.text = "100";
                        this.ntGold.x = _loc3_.x;
                        this.ntGold.y = _loc3_.y - Enemy.ntPosVal[_loc3_.type];
                        this.container.setChildIndex(this.ntGold,this.container.numChildren - 1);
                     }
                  }
                  this.checkTargetChange(_loc3_,_loc2_);
               }
               _loc11_++;
            }
            if(_loc8_)
            {
               Audio.playSfx(getDefinitionByName("SfxEnemyHit" + Random.integer(2,3)) as Class);
            }
         }
      }
      
      private function onNpcUlti(param1:Event) : void
      {
         var _loc3_:Enemy = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Number = NaN;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc11_:* = undefined;
         var _loc12_:* = undefined;
         var _loc2_:Npc = param1.currentTarget as Npc;
         var _loc10_:Vector.<Enemy> = Vector.<Enemy>([]);
         if(_loc2_.type == Npc.TYPE_BARBARIAN)
         {
            _loc11_ = 60;
            _loc12_ = 20;
            _loc8_ = (_loc2_ as NpcBarbarian).tomahawkDamage;
            _loc4_ = 0;
            while(_loc4_ < this.enemies.length)
            {
               _loc3_ = this.enemies[_loc4_];
               _loc5_ = _loc3_.x - _loc2_.x;
               _loc6_ = _loc3_.y - _loc2_.y;
               if(Math.abs(_loc5_) <= _loc11_ && Math.abs(_loc6_) <= _loc12_ && _loc3_.state != "revive" && _loc3_.state != "up" && _loc3_.state != "in" && _loc3_.state != "out")
               {
                  _loc9_ = this.hitEnemy(_loc3_,_loc2_,_loc8_,100,(_loc2_ as NpcBarbarian).isHighTomahawkDamage(_loc8_));
                  this.addNtDamage(_loc3_,_loc9_,4,3);
               }
               _loc4_++;
            }
         }
         else if(_loc2_.type == Npc.TYPE_ASSASSIN)
         {
            _loc11_ = 50;
            _loc12_ = 30;
            _loc8_ = (_loc2_ as NpcAssassin).shadowRaidDamage;
            _loc4_ = 0;
            while(_loc4_ < this.enemies.length)
            {
               _loc3_ = this.enemies[_loc4_];
               _loc5_ = _loc3_.x - _loc2_.x;
               _loc6_ = _loc3_.y - _loc2_.y;
               if((_loc2_.scaleX == Hero.LEFT && _loc5_ <= 0 && _loc5_ >= -_loc11_ || _loc2_.scaleX == Hero.RIGHT && _loc5_ >= 0 && _loc5_ <= _loc11_) && Math.abs(_loc6_) <= _loc12_ && _loc3_.state != "revive" && _loc3_.state != "up" && _loc3_.state != "in" && _loc3_.state != "out")
               {
                  _loc10_.push(_loc3_);
               }
               _loc4_++;
            }
            if(_loc10_.length > 0)
            {
               _loc3_ = _loc10_[Random.integer(0,_loc10_.length - 1)];
               _loc9_ = this.hitEnemy(_loc3_,_loc2_,_loc8_,100,(_loc2_ as NpcAssassin).isHighShadowRaidDamage(_loc8_));
               this.addNtDamage(_loc3_,_loc9_,2,3);
               if(StatusNpc.levelOf(StatusNpc.TYPE_ASSASSIN,StatusNpc.SKILL_2) > 0)
               {
                  this.pickpocketBonus += 100;
                  this.ntGold.visible = true;
                  this.ntGold.gotoAndPlay(1);
                  this.ntGold._mc._txt.text = "100";
                  this.ntGold.x = _loc3_.x;
                  this.ntGold.y = _loc3_.y - Enemy.ntPosVal[_loc3_.type];
                  this.container.setChildIndex(this.ntGold,this.container.numChildren - 1);
               }
               if(!this.sfxHitDelayed)
               {
                  Audio.playSfx(SfxSpinHit);
                  this.sfxHitDelayed = true;
                  this.tmHit.reset();
                  this.tmHit.start();
               }
            }
         }
         else if(_loc2_.type == Npc.TYPE_ARCHER)
         {
            this.addArrow(Arrow.TYPE_FIRE,(_loc2_ as NpcArcher).rapidShotDamage,_loc2_.x,_loc2_.y - 20);
         }
      }
      
      private function hitNpc(param1:Npc, param2:int, param3:Boolean = false) : Boolean
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Enemy = null;
         var _loc10_:NpcBarbarian = null;
         var _loc11_:Number = NaN;
         var _loc9_:int = param1.block;
         if(this.onBlockUp)
         {
            _loc9_ += Item.values[Item.BLOCK_UP];
         }
         if(Random.successionRate(_loc9_))
         {
            param1.blockAttack();
            return false;
         }
         if(param1.type == Npc.TYPE_BARBARIAN)
         {
            _loc10_ = param1 as NpcBarbarian;
            if(StatusNpc.levelOf(StatusNpc.TYPE_BARBARIAN,StatusNpc.SKILL_1) > 0)
            {
               if(!_loc10_.twistBladeDelayed && Random.successionRate(_loc10_.twistBladeChance) && _loc10_.state != "ulti")
               {
                  _loc10_.twistBlade();
                  param2 = _loc10_.twistBladeDamage;
                  _loc4_ = 0;
                  while(_loc4_ < this.enemies.length)
                  {
                     _loc8_ = this.enemies[_loc4_];
                     _loc5_ = _loc8_.x - param1.x;
                     _loc6_ = _loc8_.y - param1.y;
                     if(Math.abs(_loc5_) <= 50 && Math.abs(_loc6_) <= 40 && _loc8_.state != "revive" && _loc8_.state != "up" && _loc8_.state != "in" && _loc8_.state != "out")
                     {
                        _loc11_ = Math.atan2(_loc6_,_loc5_);
                        _loc7_ = this.hitEnemy(_loc8_,param1,param2,5,_loc10_.isHighTwistBladeDamage(param2));
                        if(_loc8_.state != "dead")
                        {
                           _loc8_.knockback(20,Math.cos(_loc11_),Math.sin(_loc11_));
                        }
                        this.addNtDamage(_loc8_,_loc7_,5,2);
                     }
                     _loc4_++;
                  }
               }
            }
         }
         param1.decHp(param2,param3);
         if(param1.state == "dead")
         {
            param1.destroy();
            this.removeNpc(param1);
            if(this.hero == null && this.npc[1] == null && this.npc[2] == null && this.npc[3] == null)
            {
               this.lose();
            }
         }
         return true;
      }
      
      private function removeNpc(param1:Npc) : void
      {
         var _loc2_:int = this.npc.indexOf(param1);
         if(_loc2_ != -1)
         {
            this.npc[_loc2_] = null;
         }
         if(this.enemyDarkLord != null)
         {
            this.enemyDarkLord.targets[_loc2_] = null;
         }
      }
      
      private function checkNpcTarget(param1:Npc) : void
      {
         var _loc2_:Enemy = null;
         if(param1.target != null)
         {
            _loc2_ = param1.target as Enemy;
         }
         if(this.enemiesExist())
         {
            if(param1.target == null || _loc2_.state == "dead" || _loc2_.state == "revive" || _loc2_.state == "up" || _loc2_.state == "out" || _loc2_.state == "in")
            {
               do
               {
                  param1.target = this.enemies[Random.integer(0,this.enemies.length - 1)];
               }
               while(param1.target.type == Enemy.TYPE_GHOST || !param1.target.isActive);
            }
         }
         else
         {
            param1.target = null;
            param1.changeState("idle");
         }
      }
      
      private function enemiesExist() : Boolean
      {
         var _loc1_:int = 0;
         while(_loc1_ < this.enemies.length)
         {
            if(this.enemies[_loc1_].type != Enemy.TYPE_GHOST && this.enemies[_loc1_].isActive && this.enemies[_loc1_].state != "revive" && this.enemies[_loc1_].state != "up" && this.enemies[_loc1_].state != "out" && this.enemies[_loc1_].state != "in")
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
      
      private function addArrow(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:Arrow = new Arrow(param1,param2,param3,param4);
         this.container.addChild(_loc5_);
         _loc5_.addEventListener(EventList.COMPLETE,this.arrowComplete,false,0,true);
         this.arrows.push(_loc5_);
      }
      
      private function arrowComplete(param1:Event) : void
      {
         var _loc2_:Arrow = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:NpcArcher = null;
         try
         {
            if(!running || this.npc[3] == null)
            {
               return;
            }
            _loc2_ = param1.currentTarget as Arrow;
            if(Arrow.target != null && Arrow.target.state != "dead" && Arrow.target.state != "revive" && Arrow.target.state != "up" && Arrow.target.state != "in" && Arrow.target.state != "out")
            {
               Arrow.target.lockToIdle = false;
               _loc3_ = _loc2_.type == Arrow.TYPE_NORMAL ? 5 : 100;
               if(_loc2_.type == Arrow.TYPE_NORMAL)
               {
                  _loc5_ = this.npc[3] as NpcArcher;
                  if(StatusNpc.levelOf(StatusNpc.TYPE_ARCHER,StatusNpc.SKILL_1) > 0 && !_loc5_.headshotDelayed && Random.successionRate(_loc5_.headshotChance))
                  {
                     _loc5_.headshotDelayed = true;
                     _loc5_.tmHeadshot.reset();
                     _loc5_.tmHeadshot.start();
                     _loc2_.damage *= _loc5_.headshotMultiplier;
                     _loc4_ = this.hitEnemy(Arrow.target,this.npc[3],_loc2_.damage,_loc3_,this.npc[3] != null && this.npc[3].isHighDamage(_loc2_.damage));
                     this.addNtDamage(Arrow.target,_loc4_,5,4);
                  }
                  else
                  {
                     _loc4_ = this.hitEnemy(Arrow.target,this.npc[3],_loc2_.damage,_loc3_,this.npc[3] != null && this.npc[3].isHighDamage(_loc2_.damage));
                     if(!this.npc[3].isHighDamage(_loc2_.damage))
                     {
                        this.addNtDamage(Arrow.target,_loc4_,1,1);
                     }
                     else
                     {
                        this.addNtDamage(Arrow.target,_loc4_,2,2);
                     }
                  }
               }
               else
               {
                  _loc4_ = this.hitEnemy(Arrow.target,this.npc[3],_loc2_.damage,_loc3_,this.npc[3] != null && (this.npc[3] as NpcArcher).isHighRapidShotDamage(_loc2_.damage));
                  this.addNtDamage(Arrow.target,_loc4_,2,3);
                  if(!this.sfxHitDelayed)
                  {
                     Audio.playSfx(SfxSpinHit);
                     this.sfxHitDelayed = true;
                     this.tmHit.reset();
                     this.tmHit.start();
                  }
               }
               this.checkTargetChange(Arrow.target,this.npc[3]);
               if(_loc2_.type == Arrow.TYPE_FIRE && Arrow.target.state != "dead")
               {
                  Arrow.target.knockback(7,_loc2_.scaleX,0);
               }
               Audio.playSfx(getDefinitionByName("SfxEnemyHit" + Random.integer(2,3)) as Class);
            }
            this.container.removeChild(_loc2_);
            this.arrows.splice(this.arrows.indexOf(_loc2_),1);
         }
         catch(e:Error)
         {
         }
      }
      
      public function damageUp() : void
      {
         this.onDamageUp = true;
         this.tmDamageUp.reset();
         this.tmDamageUp.start();
         if(this.hero != null)
         {
            this.hero.showEStatUp(1);
         }
         var _loc1_:int = 1;
         while(_loc1_ <= 3)
         {
            if(this.npc[_loc1_] != null)
            {
               this.npc[_loc1_].showEStatUp(1);
            }
            _loc1_++;
         }
      }
      
      private function tmDamageUpComplete(param1:TimerEvent) : void
      {
         var _loc2_:int = 0;
         this.onDamageUp = false;
         if(!this.onDamageUp && !this.onBlockUp && !this.onSpeedUp)
         {
            if(this.hero != null)
            {
               this.hero.hideEStatUp();
            }
            _loc2_ = 1;
            while(_loc2_ <= 3)
            {
               if(this.npc[_loc2_] != null)
               {
                  this.npc[_loc2_].hideEStatUp();
               }
               _loc2_++;
            }
         }
      }
      
      public function blockUp() : void
      {
         this.onBlockUp = true;
         this.tmBlockUp.reset();
         this.tmBlockUp.start();
         if(this.hero != null)
         {
            this.hero.showEStatUp(2);
         }
         var _loc1_:int = 1;
         while(_loc1_ <= 3)
         {
            if(this.npc[_loc1_] != null)
            {
               this.npc[_loc1_].showEStatUp(2);
            }
            _loc1_++;
         }
      }
      
      private function tmBlockUpComplete(param1:TimerEvent) : void
      {
         var _loc2_:int = 0;
         this.onBlockUp = false;
         if(!this.onDamageUp && !this.onBlockUp && !this.onSpeedUp)
         {
            if(this.hero != null)
            {
               this.hero.hideEStatUp();
            }
            _loc2_ = 1;
            while(_loc2_ <= 3)
            {
               if(this.npc[_loc2_] != null)
               {
                  this.npc[_loc2_].hideEStatUp();
               }
               _loc2_++;
            }
         }
      }
      
      public function speedUp() : void
      {
         this.onSpeedUp = true;
         this.tmSpeedUp.reset();
         this.tmSpeedUp.start();
         if(this.hero != null)
         {
            this.hero.showEStatUp(3);
         }
         var _loc1_:int = 1;
         while(_loc1_ <= 3)
         {
            if(this.npc[_loc1_] != null)
            {
               this.npc[_loc1_].showEStatUp(3);
            }
            _loc1_++;
         }
      }
      
      private function tmSpeedUpComplete(param1:TimerEvent) : void
      {
         var _loc2_:int = 0;
         this.onSpeedUp = false;
         if(!this.onDamageUp && !this.onBlockUp && !this.onSpeedUp)
         {
            if(this.hero != null)
            {
               this.hero.hideEStatUp();
            }
            _loc2_ = 1;
            while(_loc2_ <= 3)
            {
               if(this.npc[_loc2_] != null)
               {
                  this.npc[_loc2_].hideEStatUp();
               }
               _loc2_++;
            }
         }
      }
      
      private function spawnEnemy(param1:TimerEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         do
         {
            _loc2_ = LevelDesign.getEnemyType();
            _loc3_ = 0;
            _loc4_ = 0;
            while(_loc4_ < this.enemies.length)
            {
               if(this.enemies[_loc4_].type == _loc2_)
               {
                  _loc3_++;
               }
               _loc4_++;
            }
         }
         while(_loc2_ == Enemy.TYPE_GOLEM1 && _loc3_ >= 1 || _loc2_ == Enemy.TYPE_GOLEM2 && _loc3_ >= 1 || _loc2_ == Enemy.TYPE_GOLEM3 && _loc3_ >= 1);
         this.addEnemy(_loc2_);
      }
      
      private function addEnemy(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Enemy = null;
         var _loc4_:MovieClip = null;
         var _loc5_:Boolean = false;
         var _loc6_:int = 0;
         if(this.enemies.length >= 20)
         {
            return;
         }
         switch(param1)
         {
            case 1:
               _loc3_ = new EnemyPig1();
               break;
            case 2:
               _loc3_ = new EnemySkeleton1();
               break;
            case 3:
               _loc3_ = new EnemyMurloc1();
               break;
            case 4:
               _loc3_ = new EnemyLancer1();
               break;
            case 5:
               _loc3_ = new EnemyGolem1();
               break;
            case 6:
               _loc3_ = new EnemyKnight1();
               break;
            case 7:
               _loc3_ = new EnemyPig2();
               break;
            case 8:
               _loc3_ = new EnemySkeleton2();
               break;
            case 9:
               _loc3_ = new EnemyMurloc2();
               break;
            case 10:
               _loc3_ = new EnemyLancer2();
               break;
            case 11:
               _loc3_ = new EnemyGolem2();
               break;
            case 12:
               _loc3_ = new EnemyKnight2();
               break;
            case 13:
               _loc3_ = new EnemyPig3();
               break;
            case 14:
               _loc3_ = new EnemySkeleton3();
               break;
            case 15:
               _loc3_ = new EnemyMurloc3();
               break;
            case 16:
               _loc3_ = new EnemyLancer3();
               break;
            case 17:
               _loc3_ = new EnemyGolem3();
               break;
            case 18:
               _loc3_ = new EnemyKnight3();
               break;
            case 20:
               _loc3_ = new EnemyMiniboss1();
               break;
            case 21:
               _loc3_ = new EnemyMiniboss2();
               break;
            case 22:
               _loc3_ = new EnemyMiniboss3();
               break;
            case 23:
               _loc3_ = new EnemyMiniboss4();
               break;
            case 24:
               _loc3_ = new EnemyDarkLord();
               this.enemyDarkLord = _loc3_ as EnemyDarkLord;
         }
         if(param1 == Enemy.TYPE_DARKLORD)
         {
            this.enemyDarkLord.targets = [this.hero,this.npc[1],this.npc[2],this.npc[3]];
            this.enemyDarkLord.target = this.hero;
         }
         else
         {
            do
            {
               _loc2_ = Random.percent();
               if(_loc2_ <= 40)
               {
                  _loc3_.target = this.hero;
               }
               else if(_loc2_ <= 60)
               {
                  _loc3_.target = this.npc[1];
               }
               else if(_loc2_ <= 80)
               {
                  _loc3_.target = this.npc[2];
               }
               else
               {
                  _loc3_.target = this.npc[3];
               }
            }
            while(_loc3_.target == null);
         }
         this.container.addChild(_loc3_);
         this.enemies.push(_loc3_);
         this.depthObjects.push(_loc3_);
         _loc3_.addEventListener(EventList.ATTACK,this.onEnemyAttack,false,0,true);
         _loc3_.addEventListener(EventList.DEAD,this.onEnemyDead,false,0,true);
         if(_loc3_.type == Enemy.TYPE_MURLOC1 || _loc3_.type == Enemy.TYPE_MURLOC2 || _loc3_.type == Enemy.TYPE_MURLOC3)
         {
            _loc3_.addEventListener(EventList.CHARGE,this.onEnemyCharge,false,0,true);
         }
         else if(_loc3_.type == Enemy.TYPE_GOLEM1 || _loc3_.type == Enemy.TYPE_GOLEM2 || _loc3_.type == Enemy.TYPE_GOLEM3 || _loc3_.type == Enemy.TYPE_MINIBOSS3)
         {
            _loc3_.addEventListener(EventList.EARTHSLAM,this.onEnemyEarthslam,false,0,true);
         }
         else if(_loc3_.type == Enemy.TYPE_KNIGHT1 || _loc3_.type == Enemy.TYPE_KNIGHT2 || _loc3_.type == Enemy.TYPE_KNIGHT3 || _loc3_.type == Enemy.TYPE_MINIBOSS4)
         {
            _loc3_.addEventListener(EventList.TELEPORT,this.onEnemyTeleport,false,0,true);
         }
         else if(_loc3_.type == Enemy.TYPE_DARKLORD)
         {
            _loc3_.addEventListener(EventList.FIREBALL,this.onDarkLordCastFireball,false,0,true);
            _loc3_.addEventListener(EventList.FIREGROUND,this.onDarkLordCastFireground,false,0,true);
            _loc3_.addEventListener(EventList.FIRESTRIKE,this.onDarkLordCastFirestrike,false,0,true);
            _loc3_.addEventListener(EventList.SUMMON,this.onDarkLordSummon,false,0,true);
            _loc3_.addEventListener(EventList.DESTROY,this.onDarkLordDestroy,false,0,true);
         }
         if(!Data.introEnemies[param1])
         {
            Data.introEnemies[param1] = true;
            _loc5_ = true;
            _loc6_ = 1;
            while(_loc6_ <= Enemy.VARIANT)
            {
               if(!Data.introEnemies[_loc6_])
               {
                  _loc5_ = false;
                  break;
               }
               _loc6_++;
            }
            if(_loc5_)
            {
               Achievement.unlock(4);
            }
         }
         if(--LevelDesign.nEnemy <= 0)
         {
            if(this.tmWave != null)
            {
               this.tmWave.stop();
            }
            LevelDesign.waveEnd = true;
         }
         if(LevelDesign.hasBoss && !LevelDesign.bossAppeared && LevelDesign.nEnemy < LevelDesign.halfEnemies && this.enemies.length < 20)
         {
            LevelDesign.bossAppeared = true;
            switch(LevelDesign.stage)
            {
               case 3:
                  this.addEnemy(Enemy.TYPE_MINIBOSS1);
                  break;
               case 6:
                  this.addEnemy(Enemy.TYPE_MINIBOSS2);
                  break;
               case 9:
                  this.addEnemy(Enemy.TYPE_MINIBOSS3);
                  break;
               case 12:
                  this.addEnemy(Enemy.TYPE_MINIBOSS4);
            }
         }
      }
      
      private function removeEnemy(param1:Enemy) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:int = 0;
         param1.removeEventListener(EventList.ATTACK,this.onEnemyAttack);
         param1.removeEventListener(EventList.CHARGE,this.onEnemyCharge);
         this.enemies.splice(this.enemies.indexOf(param1),1);
         if(param1.type != Enemy.TYPE_GHOST)
         {
            _loc2_ = true;
            if(this.enemies.length > 0)
            {
               _loc3_ = 0;
               while(_loc3_ < this.enemies.length)
               {
                  if(this.enemies[_loc3_].type != Enemy.TYPE_GHOST)
                  {
                     _loc2_ = false;
                     break;
                  }
                  _loc3_++;
               }
            }
            if(LevelDesign.waveEnd && _loc2_ || LevelDesign.stage == 15 && param1 == this.enemyDarkLord)
            {
               preVictory = true;
               if(this.tmQuest != null)
               {
                  this.tmQuest.stop();
               }
               TweenLite.delayedCall(3,this.win);
            }
         }
      }
      
      private function hitEnemy(param1:Enemy, param2:MovieClip, param3:int, param4:int, param5:Boolean) : int
      {
         var _loc6_:int = 0;
         if(param1.type == Enemy.TYPE_PIG2)
         {
            _loc6_ = param3 * Random.integer((param1 as EnemyPig2).minBlockDamage,(param1 as EnemyPig2).maxBlockDamage) / 100;
         }
         else if(param1.type == Enemy.TYPE_PIG3)
         {
            _loc6_ = param3 * Random.integer((param1 as EnemyPig3).minBlockDamage,(param1 as EnemyPig3).maxBlockDamage) / 100;
         }
         else if(param1.type == Enemy.TYPE_MINIBOSS1)
         {
            _loc6_ = param3 * Random.integer((param1 as EnemyMiniboss1).minBlockDamage,(param1 as EnemyMiniboss1).maxBlockDamage) / 100;
         }
         param3 -= _loc6_;
         if(param2 == this.hero)
         {
            this.incChain();
         }
         param1.decHp(param3,param4);
         if(param1.type == Enemy.TYPE_DARKLORD)
         {
            if(this.enemyDarkLord.barrierIsActive)
            {
               if(param1.scaleX != param2.scaleX)
               {
                  this.enemyDarkLord.barrier_mc.gotoAndPlay("hit_front");
               }
               else
               {
                  this.enemyDarkLord.barrier_mc.gotoAndPlay("hit_back");
               }
            }
            this.hud.hpbarboss_mc.hpbar_mc.setPercent(param1.hp / param1.maxHp);
         }
         if(param1.state == "dead")
         {
            if(param1.type != Enemy.TYPE_GHOST)
            {
               if(param1.type == Enemy.TYPE_MINIBOSS1)
               {
                  Achievement.unlock(13);
               }
               else if(param1.type == Enemy.TYPE_MINIBOSS2)
               {
                  Achievement.unlock(14);
               }
               else if(param1.type == Enemy.TYPE_MINIBOSS3)
               {
                  Achievement.unlock(15);
               }
               else if(param1.type == Enemy.TYPE_MINIBOSS4)
               {
                  Achievement.unlock(16);
               }
               ++this.nKill;
               this.killBonus += param1.gold;
               if(!LevelDesign.isQuest)
               {
                  this.hud.kill_txt.text = String(this.nKill);
               }
               else
               {
                  this.hud.kill_txt.text = this.nKill + " / " + LevelDesign.totalEnemy;
               }
               this.hud.progress_mc.icon_mc.x = this.hud.progress_mc.bar_mc.x = this.nKill / LevelDesign.totalEnemy * this.hud.progress_mc.bar_mc.width;
            }
            if(param2 == this.hero)
            {
               Achievement.incValue(1);
            }
            else if(param2 == this.npc[1])
            {
               Achievement.incValue(35);
            }
            else if(param2 == this.npc[2])
            {
               Achievement.incValue(36);
            }
            else if(param2 == this.npc[3])
            {
               Achievement.incValue(37);
            }
            this.removeEnemy(param1);
         }
         return param3;
      }
      
      private function onEnemyAttack(param1:Event) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Boolean = false;
         var _loc8_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc2_:Enemy = param1.currentTarget as Enemy;
         if(_loc2_.target.state == "slide" || _loc2_.state == "dead")
         {
            return;
         }
         var _loc9_:int = 0;
         if(_loc2_.type == Enemy.TYPE_LANCER1 || _loc2_.type == Enemy.TYPE_LANCER2 || _loc2_.type == Enemy.TYPE_LANCER3)
         {
            this.addSpear(_loc2_.damage,_loc2_.x,_loc2_.y - 25,_loc2_.targetX,_loc2_.targetY);
         }
         else
         {
            _loc10_ = 50;
            _loc11_ = 30;
            _loc8_ = _loc2_.damage;
            if(this.hero != null)
            {
               if(this.hero.state != "slide" && this.hero.state != "spin" && this.hero.state != "dead" && this.hero.state != "revive")
               {
                  _loc5_ = this.hero.x - _loc2_.x;
                  _loc6_ = this.hero.y - _loc2_.y;
                  if((_loc2_.dir == -1 && _loc5_ <= 0 && _loc5_ >= -_loc10_ || _loc2_.dir == 1 && _loc5_ >= 0 && _loc5_ <= _loc10_) && Math.abs(_loc6_) <= _loc11_)
                  {
                     _loc7_ = this.hitHero(_loc8_,true,this.hero.scaleX != _loc2_.dir);
                     if(_loc7_)
                     {
                        _loc9_++;
                     }
                  }
               }
            }
            _loc3_ = 0;
            while(_loc3_ <= 3)
            {
               if(this.npc[_loc3_] != null)
               {
                  _loc5_ = this.npc[_loc3_].x - _loc2_.x;
                  _loc6_ = this.npc[_loc3_].y - _loc2_.y;
                  if((_loc2_.dir == -1 && _loc5_ <= 0 && _loc5_ >= -_loc10_ || _loc2_.dir == 1 && _loc5_ >= 0 && _loc5_ <= _loc10_) && Math.abs(_loc6_) <= _loc11_)
                  {
                     this.hitNpc(this.npc[_loc3_],_loc8_);
                     if(_loc7_)
                     {
                        _loc9_++;
                     }
                  }
               }
               _loc3_++;
            }
            if(_loc2_.type == Enemy.TYPE_SKELETON2)
            {
               (_loc2_ as EnemySkeleton2).absorbHp(Math.ceil(_loc9_ * 0.05 * _loc2_.maxHp));
            }
            else if(_loc2_.type == Enemy.TYPE_SKELETON3)
            {
               (_loc2_ as EnemySkeleton3).absorbHp(Math.ceil(_loc9_ * 0.05 * _loc2_.maxHp));
            }
            else if(_loc2_.type == Enemy.TYPE_MINIBOSS2)
            {
               (_loc2_ as EnemyMiniboss2).absorbHp(Math.ceil(_loc9_ * 0.05 * _loc2_.maxHp));
            }
         }
      }
      
      private function onEnemyCharge(param1:Event) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Boolean = false;
         var _loc6_:int = 0;
         var _loc2_:Enemy = param1.currentTarget as Enemy;
         if(this.hero != null)
         {
            if(!_loc2_.chargeMark[0] && this.hero.state != "slide" && this.hero.state != "spin" && this.hero.state != "dead" && this.hero.state != "revive")
            {
               _loc3_ = Math.abs(this.hero.x - _loc2_.x);
               _loc4_ = Math.abs(this.hero.y - _loc2_.y);
               if(_loc3_ <= 50 && _loc4_ <= 30)
               {
                  _loc5_ = this.hitHero(_loc2_.damage,true,this.hero.scaleX != _loc2_.dir);
                  _loc2_.chargeHit(0);
               }
            }
         }
         _loc6_ = 1;
         while(_loc6_ <= 3)
         {
            if(this.npc[_loc6_] != null)
            {
               _loc3_ = Math.abs(this.npc[_loc6_].x - _loc2_.x);
               _loc4_ = Math.abs(this.npc[_loc6_].y - _loc2_.y);
               if(!_loc2_.chargeMark[_loc6_] && this.npc[_loc6_].state != "dead" && _loc3_ <= 50 && _loc4_ <= 30)
               {
                  _loc5_ = this.hitNpc(this.npc[_loc6_],_loc2_.damage);
                  _loc2_.chargeHit(_loc6_);
               }
            }
            _loc6_++;
         }
      }
      
      private function onEnemyEarthslam(param1:Event) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:Enemy = param1.currentTarget as Enemy;
         if(this.hero != null)
         {
            _loc4_ = this.hero.x - _loc2_.x;
            _loc5_ = this.hero.y - _loc2_.y;
            if(this.hero.state != "slide" && this.hero.state != "spin" && this.hero.state != "dead" && this.hero.state != "revive")
            {
               if(Math.abs(_loc4_) <= EnemyGolem3.earthslamWidth && Math.abs(_loc5_) <= EnemyGolem3.earthslamHeight)
               {
                  _loc3_ = _loc2_.damage;
                  if(_loc2_.isBoss)
                  {
                     _loc3_ *= 2;
                  }
                  this.hitHero(_loc3_);
               }
            }
         }
         _loc6_ = 1;
         while(_loc6_ <= 3)
         {
            if(this.npc[_loc6_] != null)
            {
               _loc4_ = this.npc[_loc6_].x - _loc2_.x;
               _loc5_ = this.npc[_loc6_].y - _loc2_.y;
               if(Math.abs(_loc4_) <= EnemyGolem3.earthslamWidth && Math.abs(_loc5_) <= EnemyGolem3.earthslamHeight)
               {
                  this.hitNpc(this.npc[_loc6_],_loc2_.damage);
               }
            }
            _loc6_++;
         }
      }
      
      private function onEnemyTeleport(param1:Event) : void
      {
         var _loc2_:Enemy = param1.currentTarget as Enemy;
         if(_loc2_.target.scaleX == -1)
         {
            _loc2_.x = _loc2_.target.x + 30;
         }
         else
         {
            _loc2_.x = _loc2_.target.x - 30;
         }
         _loc2_.y = _loc2_.target.y;
         _loc2_.scaleXTo(_loc2_.target.scaleX);
      }
      
      private function onEnemyDropItem(param1:Event) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Enemy = param1.currentTarget as Enemy;
         do
         {
            _loc3_ = 0;
            _loc4_ = Random.percent();
            if(_loc4_ <= 32)
            {
               _loc3_ = Item.HEAL;
            }
            else if(_loc4_ <= 53)
            {
               _loc3_ = Item.DAMAGE_UP;
            }
            else if(_loc4_ <= 74)
            {
               _loc3_ = Item.BLOCK_UP;
            }
            else if(_loc4_ <= 95)
            {
               _loc3_ = Item.SPEED_UP;
            }
            else if(_loc4_ <= 96)
            {
               _loc3_ = Achievement.unlocked[30] ? 0 : Item.SECRET_ITEM1;
            }
            else if(_loc4_ <= 97)
            {
               _loc3_ = Achievement.unlocked[31] ? 0 : Item.SECRET_ITEM2;
            }
            else if(_loc4_ <= 98)
            {
               _loc3_ = Achievement.unlocked[32] ? 0 : Item.SECRET_ITEM3;
            }
            else if(_loc4_ <= 99)
            {
               _loc3_ = Achievement.unlocked[33] ? 0 : Item.SECRET_ITEM4;
            }
            else
            {
               _loc3_ = Achievement.unlocked[34] ? 0 : Item.SECRET_ITEM5;
            }
         }
         while(_loc3_ == 0);
         this.addItem(_loc3_,_loc2_.x,_loc2_.y);
      }
      
      private function onEnemyDead(param1:Event) : void
      {
         var _loc2_:Enemy = null;
         try
         {
            _loc2_ = param1.currentTarget as Enemy;
            this.depthObjects.splice(this.depthObjects.indexOf(_loc2_),1);
            this.container.removeChild(_loc2_);
         }
         catch(e:Error)
         {
         }
      }
      
      private function onDarkLordCastFireball(param1:Event) : void
      {
         var _loc3_:Fireball = null;
         var _loc2_:int = 1;
         while(_loc2_ <= this.enemyDarkLord.fireballUnit)
         {
            _loc3_ = new Fireball();
            this.container.addChild(_loc3_);
            _loc3_.x = this.enemyDarkLord.x;
            _loc3_.y = this.enemyDarkLord.y;
            this.fireballs.push(_loc3_);
            this.depthObjects.push(_loc3_);
            _loc3_.addEventListener(EventList.COMPLETE,this.fireballComplete,false,0,true);
            _loc2_++;
         }
      }
      
      private function fireballComplete(param1:Event) : void
      {
         if(!running)
         {
            return;
         }
         var _loc2_:Fireball = param1.currentTarget as Fireball;
         _loc2_.removeEventListener(EventList.COMPLETE,this.fireballComplete);
         this.container.removeChild(_loc2_);
         this.depthObjects.splice(this.depthObjects.indexOf(_loc2_),1);
         this.fireballs.splice(this.fireballs.indexOf(_loc2_),1);
      }
      
      private function onDarkLordCastFireground(param1:Event) : void
      {
         var _loc3_:Fireground = null;
         var _loc4_:int = 0;
         var _loc5_:MovieClip = null;
         this.firegroundExploded = false;
         var _loc2_:int = 1;
         while(_loc2_ <= this.enemyDarkLord.firegroundUnit)
         {
            do
            {
               _loc4_ = Random.integer(0,3);
               if(_loc4_ == 0)
               {
                  _loc5_ = this.hero;
               }
               else
               {
                  _loc5_ = this.npc[_loc4_];
               }
            }
            while(_loc5_ == null);
            _loc3_ = new Fireground();
            this.container.addChildAt(_loc3_,this.container.getChildIndex(this.background) + 1);
            _loc3_.x = _loc5_.x + Random.integer(-100,100);
            _loc3_.y = _loc5_.y + Random.integer(-80,80);
            this.firegrounds.push(_loc3_);
            _loc3_.addEventListener(EventList.TRIGGER,this.firegroundTrigger,false,0,true);
            _loc3_.addEventListener(EventList.COMPLETE,this.firegroundComplete,false,0,true);
            _loc2_++;
         }
      }
      
      private function firegroundTrigger(param1:Event) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         this.firegroundExploded = true;
         var _loc4_:Fireground = param1.currentTarget as Fireground;
         this.depthObjects.push(_loc4_);
         if(this.hero != null)
         {
            _loc2_ = _loc4_.x - this.hero.x;
            _loc3_ = _loc4_.y - this.hero.y;
            if(Math.abs(_loc2_) <= 50 && Math.abs(_loc3_) <= 20)
            {
               this.hitHero(this.enemyDarkLord.firegroundDamage,true,true);
            }
         }
         var _loc5_:int = 1;
         while(_loc5_ <= 3)
         {
            if(this.npc[_loc5_] != null)
            {
               _loc2_ = _loc4_.x - this.npc[_loc5_].x;
               _loc3_ = _loc4_.y - this.npc[_loc5_].y;
               if(Math.abs(_loc2_) <= 50 && Math.abs(_loc3_) <= 20)
               {
                  this.hitNpc(this.npc[_loc5_],this.enemyDarkLord.firegroundDamage);
               }
            }
            _loc5_++;
         }
      }
      
      private function firegroundComplete(param1:Event) : void
      {
         var _loc2_:Fireground = param1.currentTarget as Fireground;
         _loc2_.removeEventListener(EventList.TRIGGER,this.firegroundTrigger);
         _loc2_.removeEventListener(EventList.COMPLETE,this.firegroundComplete);
         this.container.removeChild(_loc2_);
         this.depthObjects.splice(this.depthObjects.indexOf(_loc2_),1);
         this.firegrounds.splice(this.firegrounds.indexOf(_loc2_),1);
      }
      
      private function onDarkLordCastFirestrike(param1:Event) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(this.hero != null)
         {
            _loc2_ = this.hero.x - this.enemyDarkLord.x;
            _loc3_ = this.hero.y - this.enemyDarkLord.y;
            if((this.enemyDarkLord.scaleX == -1 && _loc2_ < 0 && _loc2_ > -100 || this.enemyDarkLord.scaleX == 1 && _loc2_ > 0 && _loc2_ < 100) && Math.abs(_loc3_) <= 40)
            {
               this.hitHero(this.enemyDarkLord.firestrikeDamage,true,true);
            }
         }
         var _loc4_:int = 1;
         while(_loc4_ <= 3)
         {
            if(this.npc[_loc4_] != null)
            {
               _loc2_ = this.npc[_loc4_].x - this.enemyDarkLord.x;
               _loc3_ = this.npc[_loc4_].y - this.enemyDarkLord.y;
               if((this.enemyDarkLord.scaleX == -1 && _loc2_ < 0 && _loc2_ > -100 || this.enemyDarkLord.scaleX == 1 && _loc2_ > 0 && _loc2_ < 100) && Math.abs(_loc3_) <= 40)
               {
                  this.hitNpc(this.npc[_loc4_],this.enemyDarkLord.firestrikeDamage);
               }
            }
            _loc4_++;
         }
      }
      
      private function onDarkLordSummon(param1:Event) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 1;
         while(_loc4_ <= this.enemyDarkLord.summonedUnit)
         {
            do
            {
               _loc2_ = Random.percent();
               if(_loc2_ <= 45)
               {
                  _loc3_ = Enemy.TYPE_PIG3;
               }
               else if(_loc2_ <= 55)
               {
                  _loc3_ = Enemy.TYPE_SKELETON3;
               }
               else if(_loc2_ <= 70)
               {
                  _loc3_ = Enemy.TYPE_MURLOC3;
               }
               else if(_loc2_ <= 85)
               {
                  _loc3_ = Enemy.TYPE_LANCER3;
               }
               else if(_loc2_ <= 90)
               {
                  _loc3_ = Enemy.TYPE_GOLEM3;
               }
               else
               {
                  _loc3_ = Enemy.TYPE_KNIGHT3;
               }
               if(_loc3_ == Enemy.TYPE_GOLEM3)
               {
                  _loc5_ = 0;
                  _loc4_ = 0;
                  while(_loc4_ < this.enemies.length)
                  {
                     if(this.enemies[_loc4_].type == Enemy.TYPE_GOLEM3)
                     {
                        _loc5_++;
                     }
                     _loc4_++;
                  }
               }
            }
            while(_loc3_ == Enemy.TYPE_GOLEM3 && _loc5_ >= 1);
            this.addEnemy(_loc3_);
            _loc4_++;
         }
      }
      
      private function onDarkLordDestroy(param1:Event) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.enemies.length)
         {
            if(this.enemies[_loc2_].type != Enemy.TYPE_GHOST && this.enemies[_loc2_].state != "dead")
            {
               this.enemies[_loc2_].hp = 0;
               this.enemies[_loc2_].changeState("dead");
               this.enemies[_loc2_].hpBar.visible = false;
            }
            _loc2_++;
         }
      }
      
      private function checkEnemyTarget(param1:Enemy) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Npc = null;
         if(param1.type == Enemy.TYPE_DARKLORD)
         {
            return;
         }
         if(param1.target == this.hero)
         {
            if(this.hero.state == "revive")
            {
               do
               {
                  _loc2_ = Random.integer(1,3);
                  param1.target = this.npc[_loc2_];
               }
               while(param1.target == null);
            }
         }
         else
         {
            _loc3_ = param1.target as Npc;
            if(_loc3_.state == "dead")
            {
               do
               {
                  _loc2_ = Random.integer(0,3);
                  param1.target = _loc2_ == 0 ? this.hero : this.npc[_loc2_];
               }
               while(param1.target == null || param1.target == this.hero && this.hero.state == "revive");
            }
         }
      }
      
      private function noAvailableTarget() : Boolean
      {
         return (this.hero == null || this.hero.state == "dead" || this.hero.state == "revive") && this.npc[1] == null && this.npc[2] == null && this.npc[3] == null;
      }
      
      private function checkTargetChange(param1:Enemy, param2:MovieClip) : void
      {
         if(param1.state != "dead" && !param1.changedTarget && param1.target != param2 && param1.type != Enemy.TYPE_DARKLORD)
         {
            if(!param1.isBoss && Random.successionRate(50))
            {
               param1.changedTarget = true;
               param1.target = param2;
            }
            else if(param1.isBoss)
            {
               param1.changedTarget = true;
               param1.target = param2;
               param1.resetTmChangeTarget();
            }
         }
      }
      
      private function addSpear(param1:int, param2:int, param3:int, param4:int, param5:int) : void
      {
         var _loc6_:Spear = new Spear(param1,param2,param3,param4,param5);
         this.container.addChild(_loc6_);
         this.spears.push(_loc6_);
         _loc6_.addEventListener(EventList.COMPLETE,this.spearComplete,false,0,true);
      }
      
      private function spearComplete(param1:Event) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(!running)
         {
            return;
         }
         var _loc2_:Spear = param1.currentTarget as Spear;
         var _loc5_:int = Math.abs(_loc2_.rotation) > 90 ? -1 : 1;
         if(this.hero != null)
         {
            _loc3_ = _loc2_.targetX - this.hero.x;
            _loc4_ = _loc2_.targetY - (this.hero.y - 30);
            if(this.hero.state != "slide" && this.hero.state != "spin" && this.hero.state != "dead" && this.hero.state != "revive")
            {
               if(Math.abs(_loc3_) <= 10 && Math.abs(_loc4_) <= 10)
               {
                  this.hitHero(_loc2_.damage,true,this.hero.scaleX != _loc5_);
               }
            }
         }
         var _loc6_:int = 1;
         while(_loc6_ <= 3)
         {
            if(this.npc[_loc6_] != null)
            {
               _loc3_ = _loc2_.targetX - this.npc[_loc6_].x;
               _loc4_ = _loc2_.targetY - (this.npc[_loc6_].y - 30);
               if(Math.abs(_loc3_) <= 10 && Math.abs(_loc4_) <= 10)
               {
                  this.hitNpc(this.npc[_loc6_],_loc2_.damage);
               }
            }
            _loc6_++;
         }
         this.container.removeChild(_loc2_);
         this.spears.splice(this.spears.indexOf(_loc2_),1);
      }
      
      private function addNtDamage(param1:Enemy, param2:int, param3:int, param4:int) : void
      {
         this.ntDamage[this.cntNtDamage].activate();
         this.ntDamage[this.cntNtDamage].gotoAndStop(param3);
         this.ntDamage[this.cntNtDamage]._mc.gotoAndPlay(1);
         this.ntDamage[this.cntNtDamage]._mc._mc.gotoAndStop(param4);
         this.ntDamage[this.cntNtDamage]._mc._mc._txt.text = "-" + param2;
         this.ntDamage[this.cntNtDamage].x = param1.x;
         this.ntDamage[this.cntNtDamage].y = param1.y - Enemy.ntPosVal[param1.type];
         this.container.setChildIndex(this.ntDamage[this.cntNtDamage],this.container.numChildren - 1);
         if(++this.cntNtDamage >= this.ntDamage.length)
         {
            this.cntNtDamage = 0;
         }
      }
      
      private function addItem(param1:int, param2:int, param3:int) : void
      {
         if(this.items.length >= 5)
         {
            return;
         }
         var _loc4_:Item = new Item(param1);
         this.container.addChild(_loc4_);
         this.items.push(_loc4_);
         this.depthObjects.push(_loc4_);
         _loc4_.x = param2;
         _loc4_.y = param3;
         _loc4_.addEventListener(EventList.DESTROY,this.onItemDestroy,false,0,true);
      }
      
      private function removeItem(param1:Item) : void
      {
         this.depthObjects.splice(this.depthObjects.indexOf(param1),1);
         this.items.splice(this.items.indexOf(param1),1);
         param1.removeEventListener(EventList.DESTROY,this.onItemDestroy);
         this.container.removeChild(param1);
         param1.destroy();
         param1 = null;
      }
      
      private function getItem(param1:Item) : void
      {
         var _loc2_:int = 0;
         switch(param1.type)
         {
            case Item.HEAL:
               if(this.hero != null)
               {
                  this.hero.incHp(this.hero.maxHp * Item.values[Item.HEAL]);
               }
               _loc2_ = 1;
               while(_loc2_ <= 3)
               {
                  if(this.npc[_loc2_] != null)
                  {
                     this.npc[_loc2_].incHp(this.npc[_loc2_].maxHp * Item.values[Item.HEAL]);
                  }
                  _loc2_++;
               }
               Audio.playSfx(SfxHeal);
               Achievement.incValue(12);
               break;
            case Item.DAMAGE_UP:
               this.damageUp();
               Achievement.incValue(9);
               break;
            case Item.BLOCK_UP:
               this.blockUp();
               Achievement.incValue(11);
               break;
            case Item.SPEED_UP:
               this.speedUp();
               Achievement.incValue(10);
               break;
            case Item.SECRET_ITEM1:
               Achievement.unlock(30);
               break;
            case Item.SECRET_ITEM2:
               Achievement.unlock(31);
               break;
            case Item.SECRET_ITEM3:
               Achievement.unlock(32);
               break;
            case Item.SECRET_ITEM4:
               Achievement.unlock(33);
               break;
            case Item.SECRET_ITEM5:
               Achievement.unlock(34);
         }
         this.items.splice(this.items.indexOf(param1),1);
         param1.gotoAndPlay("vanish");
         Audio.playSfx(SfxItem);
      }
      
      private function onItemDestroy(param1:Event) : void
      {
         this.removeItem(param1.currentTarget as Item);
      }
      
      private function enterFrame(param1:Event) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:Enemy = null;
         var _loc11_:Enemy = null;
         var _loc12_:Number = NaN;
         var _loc13_:int = 0;
         var _loc14_:Boolean = false;
         var _loc15_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc17_:NpcArcher = null;
         var _loc18_:int = 0;
         if(paused)
         {
            return;
         }
         _loc2_ = 0;
         while(_loc2_ < this.enemies.length)
         {
            this.enemies[_loc2_].update();
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < this.fireballs.length)
         {
            this.fireballs[_loc2_].update();
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < this.spears.length)
         {
            this.spears[_loc2_].update();
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < this.arrows.length)
         {
            this.arrows[_loc2_].update();
            _loc2_++;
         }
         if(!running)
         {
            return;
         }
         --this.cntChain;
         if(this.cntChain <= 0)
         {
            this.cntChain = 0;
            this.chain = 0;
            this.hud.chain_mc.visible = false;
         }
         this.hud.chain_mc.chainbar_mc.setPercent(this.cntChain / this.maxCntChain);
         _loc2_ = 1;
         while(_loc2_ <= Skill.QTY)
         {
            this.skills[_loc2_].update();
            _loc2_++;
         }
         if(this.hero != null)
         {
            if((this.hero.xdir != Hero.NULL || this.hero.ydir != Hero.NULL) && this.hero.state == "idle")
            {
               this.hero.changeState("move");
            }
            if((this.hero.state == "move" || this.hero.state == "slide") && !this.sandOnDelay)
            {
               this.sandOnDelay = true;
               this.tmSand.reset();
               this.tmSand.start();
               if(++this.cntSand > 2)
               {
                  this.cntSand = 0;
               }
               this.eSandVec[this.cntSand].x = this.hero.x;
               this.eSandVec[this.cntSand].y = this.hero.y;
               this.eSandVec[this.cntSand].scaleX = this.hero.scaleX;
               this.eSandVec[this.cntSand].activate();
               this.eSandVec[this.cntSand].gotoAndPlay(1);
            }
            _loc6_ = this.container.x + this.hero.x;
            _loc7_ = this.container.y + this.hero.y;
            this.hero.update(this.onSpeedUp);
            if(this.hero.onWave)
            {
               _loc14_ = false;
               this.hero.waveLength += this.hero.waveLengthIncrement;
               if(++this.hero.cntWave >= this.hero.nWave)
               {
                  this.hero.onWave = false;
               }
               _loc2_ = 0;
               while(_loc2_ < this.enemies.length)
               {
                  _loc10_ = this.enemies[_loc2_];
                  _loc4_ = this.hero.x - _loc10_.x;
                  _loc5_ = this.hero.y - _loc10_.y;
                  if((this.hero.waveDir == -1 && _loc4_ > this.hero.prevWaveLength && _loc4_ <= this.hero.waveLength || this.hero.waveDir == 1 && _loc4_ < -this.hero.prevWaveLength && _loc4_ >= -this.hero.waveLength) && Math.abs(_loc5_) <= 20 && _loc10_.state != "revive" && _loc10_.state != "up" && _loc10_.state != "in" && _loc10_.state != "out")
                  {
                     _loc14_ = true;
                     _loc9_ = this.hitEnemy(_loc10_,this.hero,this.hero.damage * 2,100,true);
                     this.addNtDamage(_loc10_,_loc9_,5,2);
                  }
                  _loc2_++;
               }
               if(_loc14_)
               {
                  if(!this.sfxHitDelayed)
                  {
                     Audio.playSfx(SfxSpinHit);
                     this.sfxHitDelayed = true;
                     this.tmHit.reset();
                     this.tmHit.start();
                  }
               }
               this.hero.prevWaveLength = this.hero.waveLength;
            }
            if(this.hero.state == "slide")
            {
               this.movementSpeed = this.hero.speed * 1.1;
            }
            else
            {
               this.movementSpeed = this.hero.speed;
            }
            if(this.onSpeedUp)
            {
               this.movementSpeed += this.movementSpeed * Item.values[Item.SPEED_UP];
            }
            if((this.hero.xdir == Hero.LEFT || this.hero.slideXDir == Hero.LEFT) && this.hero.x >= 200 && _loc6_ <= 200)
            {
               this.container.x += this.movementSpeed;
               if(this.container.x > 0)
               {
                  this.container.x = 0;
               }
            }
            else if((this.hero.xdir == Hero.RIGHT || this.hero.slideXDir == Hero.RIGHT) && this.hero.x <= 850 && _loc6_ >= 500)
            {
               this.container.x -= this.movementSpeed;
               if(this.container.x < -350)
               {
                  this.container.x = -350;
               }
            }
            if((this.hero.ydir == Hero.UP || this.hero.slideYDir == Hero.UP) && this.hero.y >= 100 && _loc7_ <= 100)
            {
               this.container.y += this.movementSpeed;
               if(this.container.y > 0)
               {
                  this.container.y = 0;
               }
            }
            else if((this.hero.ydir == Hero.DOWN || this.hero.slideYDir == Hero.DOWN) && this.hero.y <= 500 && _loc7_ >= 300)
            {
               this.container.y -= this.movementSpeed;
               if(this.container.y < -100)
               {
                  this.container.y = -100;
               }
            }
         }
         else
         {
            if(mouseX < 100)
            {
               this.container.x += 8;
               if(this.container.x > 0)
               {
                  this.container.x = 0;
               }
            }
            else if(mouseX > 600)
            {
               this.container.x -= 8;
               if(this.container.x < -350)
               {
                  this.container.x = -350;
               }
            }
            if(mouseY < 75)
            {
               this.container.y += 8;
               if(this.container.y > 0)
               {
                  this.container.y = 0;
               }
            }
            else if(mouseY > 325)
            {
               this.container.y -= 8;
               if(this.container.y < -100)
               {
                  this.container.y = -100;
               }
            }
         }
         _loc2_ = 0;
         while(_loc2_ < this.enemies.length)
         {
            _loc10_ = this.enemies[_loc2_];
            _loc10_.update();
            if(_loc10_.state == "idle" || _loc10_.state == "move")
            {
               if(_loc10_.type == Enemy.TYPE_GHOST)
               {
                  _loc4_ = this.hero.x - _loc10_.x;
                  _loc5_ = this.hero.y - _loc10_.y;
                  if(Math.abs(_loc4_) <= 50 && Math.abs(_loc5_) <= 30)
                  {
                     _loc10_.changeState("vanish");
                     this.removeEnemy(_loc10_);
                     Achievement.incValue(5);
                  }
                  else if(_loc10_.state != "idle")
                  {
                     _loc10_.move(_loc10_.vx,_loc10_.vy);
                  }
               }
               else if(this.noAvailableTarget())
               {
                  _loc10_.changeState("idle");
               }
               else if(running)
               {
                  this.checkEnemyTarget(_loc10_);
                  _loc4_ = _loc10_.target.x - _loc10_.x;
                  _loc5_ = _loc10_.target.y - _loc10_.y;
                  if(_loc10_.type == Enemy.TYPE_DARKLORD && (_loc10_.state == "idle" || _loc10_.state == "move"))
                  {
                     if(Math.abs(_loc4_) > 200 || Math.abs(_loc5_) > 70)
                     {
                        _loc12_ = Math.atan2(_loc5_,_loc4_);
                        _loc15_ = Math.cos(_loc12_);
                        _loc16_ = Math.sin(_loc12_);
                        _loc10_.move(_loc15_,_loc16_);
                        _loc10_.scaleXTo(_loc15_ < 0 ? -1 : 1);
                     }
                     else if(Math.abs(_loc4_) > 170 || Math.abs(_loc5_) > 50)
                     {
                        _loc10_.scaleXTo(_loc4_ < 0 ? -1 : 1);
                        _loc10_.changeState("idle");
                     }
                     else
                     {
                        _loc12_ = Math.atan2(_loc5_,_loc4_);
                        _loc15_ = -Math.cos(_loc12_);
                        _loc16_ = -Math.sin(_loc12_);
                        _loc10_.move(_loc15_,_loc16_);
                        _loc10_.scaleXTo(_loc15_ > 0 ? -1 : 1);
                     }
                  }
                  else if(_loc10_.type == Enemy.TYPE_LANCER1 || _loc10_.type == Enemy.TYPE_LANCER2 || _loc10_.type == Enemy.TYPE_LANCER3)
                  {
                     if(Math.abs(_loc4_) > _loc10_.attackRange || Math.abs(_loc5_) > _loc10_.attackRange / 3 || !_loc10_.isActive)
                     {
                        _loc12_ = Math.atan2(_loc5_,_loc4_);
                        _loc10_.move(Math.cos(_loc12_),Math.sin(_loc12_));
                     }
                     else if(Math.abs(_loc4_) > _loc10_.attackRange - 30 || Math.abs(_loc5_) > _loc10_.attackRange / 4)
                     {
                        _loc10_.scaleXTo(_loc4_ < 0 ? -1 : 1);
                        if(!_loc10_.attackDelayed)
                        {
                           _loc10_.targetX = _loc10_.target.x;
                           _loc10_.targetY = _loc10_.target.y - 25;
                           _loc10_.attack();
                        }
                        else
                        {
                           _loc10_.changeState("idle");
                        }
                     }
                     else
                     {
                        _loc12_ = Math.atan2(_loc5_,_loc4_);
                        _loc10_.move(-Math.cos(_loc12_),-Math.sin(_loc12_));
                     }
                  }
                  else if(_loc10_.type == Enemy.TYPE_MURLOC2 && Math.abs(_loc4_) <= 75 && Math.abs(_loc5_) <= 75 && !(_loc10_ as EnemyMurloc2).chargeDelayed)
                  {
                     (_loc10_ as EnemyMurloc2).charge(_loc10_.target.x - _loc10_.target.scaleX * 50,_loc10_.target.y + _loc5_ / 3);
                  }
                  else if(_loc10_.type == Enemy.TYPE_MURLOC3 && Math.abs(_loc4_) <= 150 && Math.abs(_loc5_) <= 75 && !(_loc10_ as EnemyMurloc3).chargeDelayed)
                  {
                     (_loc10_ as EnemyMurloc3).charge(_loc10_.target.x - _loc10_.target.scaleX * 50,_loc10_.target.y + _loc5_ / 3);
                  }
                  else if(_loc10_.type == Enemy.TYPE_KNIGHT3 && (_loc10_ as EnemyKnight3).ableToTeleport)
                  {
                     (_loc10_ as EnemyKnight3).teleport();
                  }
                  else if(_loc10_.type == Enemy.TYPE_MINIBOSS4 && (_loc10_ as EnemyMiniboss4).ableToTeleport)
                  {
                     (_loc10_ as EnemyMiniboss4).teleport();
                  }
                  else if(_loc10_.type == Enemy.TYPE_GOLEM3 && (_loc10_.dir == -1 && _loc4_ <= 0 && _loc4_ >= -120 || _loc10_.dir == 1 && _loc4_ >= 0 && _loc4_ <= 120) && Math.abs(_loc5_) <= 10)
                  {
                     if(!_loc10_.attackDelayed)
                     {
                        if((_loc10_ as EnemyGolem3).ableToEarthslam)
                        {
                           (_loc10_ as EnemyGolem3).earthslam();
                        }
                        else
                        {
                           _loc10_.attack();
                        }
                     }
                     else
                     {
                        _loc10_.changeState("idle");
                     }
                  }
                  else if(_loc10_.type == Enemy.TYPE_MINIBOSS3 && (_loc10_.dir == -1 && _loc4_ <= 0 && _loc4_ >= -120 || _loc10_.dir == 1 && _loc4_ >= 0 && _loc4_ <= 120) && Math.abs(_loc5_) <= 10)
                  {
                     if(!_loc10_.attackDelayed)
                     {
                        if((_loc10_ as EnemyMiniboss3).ableToEarthslam)
                        {
                           (_loc10_ as EnemyMiniboss3).earthslam();
                        }
                        else
                        {
                           _loc10_.attack();
                        }
                     }
                     else
                     {
                        _loc10_.changeState("idle");
                     }
                  }
                  else if((_loc10_.dir == -1 && _loc4_ <= 0 && _loc4_ >= -50 || _loc10_.dir == 1 && _loc4_ >= 0 && _loc4_ <= 50) && Math.abs(_loc5_) <= 10)
                  {
                     if(!_loc10_.attackDelayed)
                     {
                        _loc10_.attack();
                     }
                     else
                     {
                        _loc10_.changeState("idle");
                     }
                  }
                  else
                  {
                     _loc12_ = Math.atan2(_loc5_,_loc4_);
                     _loc10_.move(Math.cos(_loc12_),Math.sin(_loc12_));
                  }
               }
            }
            _loc3_ = _loc2_ + 1;
            while(_loc3_ < this.enemies.length)
            {
               _loc11_ = this.enemies[_loc3_];
               this.collision(_loc10_,_loc11_);
               _loc3_++;
            }
            _loc2_++;
         }
         if(running)
         {
            _loc2_ = 1;
            while(_loc2_ <= 3)
            {
               if(this.npc[_loc2_] != null)
               {
                  this.npc[_loc2_].update();
                  this.checkNpcTarget(this.npc[_loc2_]);
                  if(this.npc[_loc2_].state == "idle" || this.npc[_loc2_].state == "move")
                  {
                     if(this.npc[_loc2_].type == Npc.TYPE_ARCHER)
                     {
                        _loc17_ = this.npc[_loc2_] as NpcArcher;
                        if(this.npc[_loc2_].target != null)
                        {
                           _loc4_ = this.npc[_loc2_].target.x - this.npc[_loc2_].x;
                           _loc5_ = this.npc[_loc2_].target.y - this.npc[_loc2_].y;
                           if((this.npc[_loc2_].scaleX == -1 && _loc4_ <= 0 && _loc4_ >= -_loc17_.superVisionRange || this.npc[_loc2_].scaleX == 1 && _loc4_ >= 0 && _loc4_ <= _loc17_.superVisionRange) && Math.abs(_loc5_) <= 5)
                           {
                              if(!this.npc[_loc2_].attackDelayed)
                              {
                                 Arrow.target = this.npc[_loc2_].target;
                                 if(this.npc[_loc2_].hasUlti && this.npc[_loc2_].chargeIsFull() && this.npc[_loc2_].type == Npc.TYPE_ARCHER && (this.npc[_loc2_].target.state == "idle" || this.npc[_loc2_].target.state == "move"))
                                 {
                                    this.npc[_loc2_].target.lockToIdle = true;
                                    this.npc[_loc2_].ulti();
                                    Achievement.incValue(40);
                                 }
                                 else
                                 {
                                    this.npc[_loc2_].attack();
                                 }
                              }
                              else
                              {
                                 this.npc[_loc2_].changeState("idle");
                              }
                           }
                           else
                           {
                              if(_loc4_ > 0)
                              {
                                 if(this.npc[_loc2_].target.x - _loc17_.superVisionRange > 30)
                                 {
                                    _loc4_ -= _loc17_.superVisionRange;
                                 }
                                 else
                                 {
                                    _loc4_ += _loc17_.superVisionRange;
                                 }
                              }
                              else if(this.npc[_loc2_].target.x + _loc17_.superVisionRange < 1020)
                              {
                                 _loc4_ += _loc17_.superVisionRange;
                              }
                              else
                              {
                                 _loc4_ -= _loc17_.superVisionRange;
                              }
                              _loc12_ = Math.atan2(_loc5_,_loc4_);
                              this.npc[_loc2_].move(Math.cos(_loc12_),Math.sin(_loc12_),this.onSpeedUp);
                           }
                        }
                     }
                     else if(this.npc[_loc2_].target != null)
                     {
                        _loc4_ = this.npc[_loc2_].target.x - this.npc[_loc2_].x;
                        _loc5_ = this.npc[_loc2_].target.y - this.npc[_loc2_].y;
                        if((this.npc[_loc2_].scaleX == -1 && _loc4_ <= 0 && _loc4_ >= -30 || this.npc[_loc2_].scaleX == 1 && _loc4_ >= 0 && _loc4_ <= 30) && Math.abs(_loc5_) <= 10)
                        {
                           if(!this.npc[_loc2_].attackDelayed)
                           {
                              if(this.npc[_loc2_].hasUlti && this.npc[_loc2_].chargeIsFull())
                              {
                                 this.npc[_loc2_].ulti();
                                 if(this.npc[_loc2_].type == Npc.TYPE_BARBARIAN)
                                 {
                                    Achievement.incValue(38);
                                 }
                                 else
                                 {
                                    Achievement.incValue(39);
                                 }
                              }
                              else
                              {
                                 this.npc[_loc2_].attack();
                              }
                           }
                           else
                           {
                              this.npc[_loc2_].changeState("idle");
                           }
                        }
                        else
                        {
                           _loc12_ = Math.atan2(_loc5_,_loc4_);
                           this.npc[_loc2_].move(Math.cos(_loc12_),Math.sin(_loc12_),this.onSpeedUp);
                        }
                     }
                  }
               }
               _loc2_++;
            }
         }
         _loc2_ = 0;
         while(_loc2_ < this.items.length)
         {
            _loc4_ = this.hero.x - this.items[_loc2_].x;
            _loc5_ = this.hero.y - this.items[_loc2_].y;
            if(Math.abs(_loc4_) < 20 && Math.abs(_loc5_) < 20)
            {
               this.getItem(this.items[_loc2_]);
            }
            _loc2_++;
         }
         _loc2_ = 0;
         for(; _loc2_ < this.fireballs.length; _loc2_++)
         {
            if(this.hero != null)
            {
               _loc4_ = this.fireballs[_loc2_].x - this.hero.x;
               _loc5_ = this.fireballs[_loc2_].y - (this.hero.y - 30);
               if(Math.abs(_loc4_) <= 30 && Math.abs(_loc5_) <= 30)
               {
                  _loc18_ = Math.abs(this.fireballs[_loc2_].rotation) > 90 ? -1 : 1;
                  this.fireballs[_loc2_].removeEventListener(EventList.COMPLETE,this.fireballComplete);
                  this.container.removeChild(this.fireballs[_loc2_]);
                  this.depthObjects.splice(this.depthObjects.indexOf(this.fireballs[_loc2_]),1);
                  this.fireballs.splice(this.fireballs.indexOf(this.fireballs[_loc2_]),1);
                  this.hitHero(this.enemyDarkLord.fireballDamage,true,this.hero.scaleX != _loc18_,true);
                  continue;
               }
            }
            _loc3_ = 1;
            while(_loc3_ <= 3)
            {
               if(this.npc[_loc3_] != null)
               {
                  _loc4_ = this.fireballs[_loc2_].x - this.npc[_loc3_].x;
                  _loc5_ = this.fireballs[_loc2_].y - (this.npc[_loc3_].y - 30);
                  if(Math.abs(_loc4_) <= 30 && Math.abs(_loc5_) <= 30)
                  {
                     this.hitNpc(this.npc[_loc3_],this.enemyDarkLord.fireballDamage,true);
                     this.container.removeChild(this.fireballs[_loc2_]);
                     this.depthObjects.splice(this.depthObjects.indexOf(this.fireballs[_loc2_]),1);
                     this.fireballs.splice(this.fireballs.indexOf(this.fireballs[_loc2_]),1);
                     break;
                  }
               }
               _loc3_++;
            }
         }
         this.sortDepth();
      }
      
      private function movementKeyDown(param1:KeyboardEvent) : void
      {
         if(!running || paused)
         {
            return;
         }
         switch(param1.keyCode)
         {
            case Keyboard.A:
            case Keyboard.LEFT:
               if(this.hero.xdir == Hero.NULL)
               {
                  if(!this.leftSlideTap)
                  {
                     this.leftSlideTap = true;
                     this.rightSlideTap = this.upSlideTap = this.downSlideTap = false;
                     this.tmSlide.reset();
                     this.tmSlide.start();
                  }
                  else if(this.hero.state != "slide" && !this.hero.onAttack() && !this.hero.onSpin() && this.hero.state != "revive")
                  {
                     this.hero.slideDir = "left";
                     this.hero.slideXDir = Hero.LEFT;
                     this.hero.slideYDir = Hero.NULL;
                     this.hero.changeState("slide");
                     this.leftSlideTap = this.rightSlideTap = this.upSlideTap = this.downSlideTap = false;
                     Audio.playSfx(SfxSlide);
                     Achievement.incValue(2);
                  }
               }
               if(this.hero.slideDir == "up" || this.hero.slideDir == "down")
               {
                  this.hero.slideXDir = Hero.LEFT;
               }
               this.hero.xdir = Hero.LEFT;
               if(this.tmMove != null)
               {
                  this.tmMove.reset();
               }
               break;
            case Keyboard.D:
            case Keyboard.RIGHT:
               if(this.hero.xdir == Hero.NULL)
               {
                  if(!this.rightSlideTap)
                  {
                     this.rightSlideTap = true;
                     this.leftSlideTap = this.upSlideTap = this.downSlideTap = false;
                     this.tmSlide.reset();
                     this.tmSlide.start();
                  }
                  else if(this.hero.state != "slide" && !this.hero.onAttack() && !this.hero.onSpin() && this.hero.state != "revive")
                  {
                     this.hero.slideDir = "right";
                     this.hero.slideXDir = Hero.RIGHT;
                     this.hero.slideYDir = Hero.NULL;
                     this.hero.changeState("slide");
                     this.leftSlideTap = this.rightSlideTap = this.upSlideTap = this.downSlideTap = false;
                     Audio.playSfx(SfxSlide);
                     Achievement.incValue(2);
                  }
               }
               if(this.hero.slideDir == "up" || this.hero.slideDir == "down")
               {
                  this.hero.slideXDir = Hero.RIGHT;
               }
               this.hero.xdir = Hero.RIGHT;
               if(this.tmMove != null)
               {
                  this.tmMove.reset();
               }
               break;
            case Keyboard.W:
            case Keyboard.UP:
               if(this.hero.ydir == Hero.NULL)
               {
                  if(!this.upSlideTap)
                  {
                     this.upSlideTap = true;
                     this.leftSlideTap = this.rightSlideTap = this.downSlideTap = false;
                     this.tmSlide.reset();
                     this.tmSlide.start();
                  }
                  else if(this.hero.state != "slide" && !this.hero.onAttack() && !this.hero.onSpin() && this.hero.state != "revive")
                  {
                     this.hero.slideDir = "up";
                     this.hero.slideXDir = Hero.NULL;
                     this.hero.slideYDir = Hero.UP;
                     this.hero.changeState("slide");
                     this.leftSlideTap = this.rightSlideTap = this.upSlideTap = this.downSlideTap = false;
                     Audio.playSfx(SfxSlide);
                     Achievement.incValue(2);
                  }
               }
               if(this.hero.slideDir == "left" || this.hero.slideDir == "right")
               {
                  this.hero.slideYDir = Hero.UP;
               }
               this.hero.ydir = Hero.UP;
               if(this.tmMove != null)
               {
                  this.tmMove.reset();
               }
               break;
            case Keyboard.S:
            case Keyboard.DOWN:
               if(this.hero.ydir == Hero.NULL)
               {
                  if(!this.downSlideTap)
                  {
                     this.downSlideTap = true;
                     this.leftSlideTap = this.rightSlideTap = this.upSlideTap = false;
                     this.tmSlide.reset();
                     this.tmSlide.start();
                  }
                  else if(this.hero.state != "slide" && !this.hero.onAttack() && !this.hero.onSpin() && this.hero.state != "revive")
                  {
                     this.hero.slideDir = "down";
                     this.hero.slideXDir = Hero.NULL;
                     this.hero.slideYDir = Hero.DOWN;
                     this.hero.changeState("slide");
                     this.leftSlideTap = this.rightSlideTap = this.upSlideTap = this.downSlideTap = false;
                     Audio.playSfx(SfxSlide);
                     Achievement.incValue(2);
                  }
               }
               if(this.hero.slideDir == "left" || this.hero.slideDir == "right")
               {
                  this.hero.slideYDir = Hero.DOWN;
               }
               this.hero.ydir = Hero.DOWN;
               if(this.tmMove != null)
               {
                  this.tmMove.reset();
               }
         }
      }
      
      private function movementKeyUp(param1:KeyboardEvent = null) : void
      {
         if(!running || paused)
         {
            return;
         }
         switch(param1.keyCode)
         {
            case Keyboard.A:
            case Keyboard.LEFT:
               if(this.hero.xdir == Hero.LEFT)
               {
                  this.hero.xdir = Hero.NULL;
               }
               break;
            case Keyboard.D:
            case Keyboard.RIGHT:
               if(this.hero.xdir == Hero.RIGHT)
               {
                  this.hero.xdir = Hero.NULL;
               }
               break;
            case Keyboard.W:
            case Keyboard.UP:
               if(this.hero.ydir == Hero.UP)
               {
                  this.hero.ydir = Hero.NULL;
               }
               break;
            case Keyboard.S:
            case Keyboard.DOWN:
               if(this.hero.ydir == Hero.DOWN)
               {
                  this.hero.ydir = Hero.NULL;
               }
         }
         if(this.hero.xdir == Hero.NULL && this.hero.ydir == Hero.NULL && this.hero.state == "move")
         {
            this.hero.changeState("idle");
            if(this.tmMove != null)
            {
               this.tmMove.start();
            }
         }
      }
      
      private function keyDown(param1:KeyboardEvent) : void
      {
         var _loc2_:int = 0;
         if(!running || paused)
         {
            return;
         }
         switch(param1.keyCode)
         {
            case Keyboard.J:
            case Keyboard.Z:
               if(!this.attackKeyPress && (this.hero.state == "idle" || this.hero.state == "move"))
               {
                  this.hero.attack();
                  this.attackKeyPress = true;
                  this.skills[Skill.ATTACK].activate();
               }
               break;
            case Keyboard.K:
            case Keyboard.X:
               if(StatusHero.levelOf(StatusHero.DAMAGE) == 0)
               {
                  return;
               }
               if(!this.skills[Skill.SONIC_WAVE].onCooldown && (this.hero.state == "idle" || this.hero.state == "move"))
               {
                  this.skills[Skill.SONIC_WAVE].activate();
                  this.hero.changeState("fire_" + StatusHero.levelOf(StatusHero.DAMAGE));
                  this.sonicWave.x = this.hero.x;
                  this.sonicWave.y = this.hero.y + 1;
                  this.sonicWave.scaleX = this.hero.scaleX;
                  this.sonicWave.activate();
                  this.sonicWave.gotoAndPlay("type_" + StatusHero.levelOf(StatusHero.DAMAGE));
                  this.hero.setWaveLength();
                  this.hud.introskill_mc.visible = false;
                  Audio.playSfx(getDefinitionByName("SfxVoYell" + Random.integer(1,4)) as Class);
                  Audio.playSfx(getDefinitionByName("SfxSonicWave" + StatusHero.levelOf(StatusHero.DAMAGE)) as Class);
                  Achievement.incValue(28);
               }
               break;
            case Keyboard.L:
            case Keyboard.C:
               _loc2_ = StatusHero.levelOf(StatusHero.DAMAGE);
               if(_loc2_ >= 3)
               {
                  if(!this.skills[Skill.SPIN].onCooldown && (this.hero.state == "idle" || this.hero.state == "move"))
                  {
                     this.skills[Skill.SPIN].activate();
                     this.hero.changeState("spin_" + _loc2_);
                     this.hud.introskill_mc.visible = false;
                     Audio.playSfx(getDefinitionByName("SfxVoYell" + Random.integer(1,4)) as Class);
                     Achievement.incValue(29);
                  }
               }
         }
      }
      
      private function keyUp(param1:KeyboardEvent) : void
      {
         if(!running || paused)
         {
            return;
         }
         this.attackKeyPress = false;
      }
      
      private function tmQuestTick(param1:TimerEvent) : void
      {
         this.hud.time_txt.text = this.timeStringOf(this.tmQuest.repeatCount - this.tmQuest.currentCount);
      }
      
      private function tmQuestComplete(param1:TimerEvent) : void
      {
         if(this.hero != null)
         {
            this.hero.decHp(int.MAX_VALUE);
            this.hero.destroy();
         }
         var _loc2_:int = 1;
         while(_loc2_ <= 3)
         {
            if(this.npc[_loc2_] != null)
            {
               this.npc[_loc2_].decHp(int.MAX_VALUE);
               this.npc[_loc2_].destroy();
               this.removeNpc(this.npc[_loc2_]);
            }
            _loc2_++;
         }
         this.lose();
      }
      
      private function tmMoveComplete(param1:TimerEvent) : void
      {
         Achievement.unlock(8);
      }
      
      private function tmGhostTick(param1:TimerEvent) : void
      {
         var _loc2_:Enemy = null;
         if(Random.successionRate(20 + Rune.giftsChanceBonus) || !Data.introGhost)
         {
            if(Rune.levelOf(Rune.GIFTS) == 0)
            {
               _loc2_ = new EnemyGhost1();
            }
            else
            {
               _loc2_ = new EnemyGhost2();
            }
            this.container.addChild(_loc2_);
            this.enemies.push(_loc2_);
            this.depthObjects.push(_loc2_);
            _loc2_.addEventListener(EventList.DROP_ITEM,this.onEnemyDropItem,false,0,true);
            _loc2_.addEventListener(EventList.DEAD,this.onEnemyDead,false,0,true);
            if(!Data.introGhost)
            {
               Main.initIntroGhost();
               Data.introGhost = true;
            }
         }
      }
      
      private function tmSandComplete(param1:TimerEvent) : void
      {
         this.sandOnDelay = false;
      }
      
      private function tmSlideComplete(param1:TimerEvent) : void
      {
         this.leftSlideTap = this.rightSlideTap = this.upSlideTap = this.downSlideTap = false;
      }
      
      private function tmHitComplete(param1:TimerEvent) : void
      {
         this.sfxHitDelayed = false;
      }
      
      private function sortDepth() : void
      {
         var _loc2_:DisplayObject = null;
         var _loc1_:int = 1;
         if(!this.firegroundExploded)
         {
            _loc1_ += this.firegrounds.length;
         }
         this.depthObjects.sortOn("y",Array.NUMERIC | Array.DESCENDING);
         for each(_loc2_ in this.depthObjects)
         {
            if(this.container.contains(_loc2_))
            {
               this.container.setChildIndex(_loc2_,_loc1_);
            }
         }
      }
      
      private function collision(param1:MovieClip, param2:MovieClip, param3:uint = 1) : void
      {
         var _loc6_:Rectangle = null;
         var _loc7_:Number = NaN;
         var _loc4_:Rectangle = param1.getHitRect();
         var _loc5_:Rectangle = param2.getHitRect();
         _loc6_ = _loc4_.intersection(_loc5_);
         if(_loc6_.width > _loc6_.height)
         {
            if(_loc5_.y + _loc5_.height * 0.5 < _loc4_.y + _loc4_.height * 0.5)
            {
               _loc7_ = param2.y - _loc6_.height;
               if(_loc7_ >= 135)
               {
                  param2.y = _loc7_;
               }
            }
            else
            {
               _loc7_ = param2.y + _loc6_.height;
               if(_loc7_ <= 480)
               {
                  param2.y = _loc7_;
               }
            }
         }
         else if(_loc5_.x + _loc5_.width * 0.5 < _loc4_.x + _loc4_.width * 0.5)
         {
            _loc7_ = param2.x - _loc6_.width;
            if(_loc7_ >= 30)
            {
               param2.x = _loc7_;
            }
         }
         else
         {
            _loc7_ = param2.x + _loc6_.width;
            if(_loc7_ <= 1020)
            {
               param2.x = _loc7_;
            }
         }
      }
      
      public function timeStringOf(param1:int) : String
      {
         var _loc2_:String = null;
         var _loc3_:int = 0;
         _loc3_ = param1 / 60;
         if(_loc3_ < 10)
         {
            _loc2_ = "0" + _loc3_;
         }
         else
         {
            _loc2_ = "" + _loc3_;
         }
         _loc2_ += ":";
         _loc3_ = param1 % 60;
         if(_loc3_ < 10)
         {
            _loc2_ += "0" + _loc3_;
         }
         else
         {
            _loc2_ += "" + _loc3_;
         }
         return _loc2_;
      }
      
      private function onClickPause(param1:MouseEvent) : void
      {
         if(!running || MessageBox.isActive())
         {
            return;
         }
         if(!paused && Main.pauseUI == null && !preVictory)
         {
            Main.initPauseUI();
            this.pause();
         }
         else if(paused && Main.pauseUI != null)
         {
            Main.closePauseUI();
            this.resume();
         }
         Audio.playSfx(SfxClick);
      }
      
      private function onClickHtp(param1:MouseEvent) : void
      {
         if(!running || MessageBox.isActive())
         {
            return;
         }
         if(!paused)
         {
            if(Main.pauseUI == null)
            {
               Main.initHtp();
               this.pause();
            }
         }
         else if(Main.pauseUI != null)
         {
            Main.closeHtp();
            this.resume();
         }
         Audio.playSfx(SfxClick);
      }
   }
}

