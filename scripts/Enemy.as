package
{
   import com.greensock.TweenLite;
   import firebeast.CustomTimer;
   import firebeast.EventList;
   import firebeast.HorizontalBar;
   import firebeast.Lib;
   import firebeast.Random;
   import fl.motion.Color;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   
   public class Enemy extends MovieClip
   {
      
      public static const VARIANT:int = 18;
      
      public static const LEFT:int = -1;
      
      public static const RIGHT:int = 1;
      
      public static const UP:int = -1;
      
      public static const DOWN:int = 1;
      
      public static const NULL:int = 0;
      
      public static const TARGET_HERO:int = 1;
      
      public static const TARGET_NPC:int = 2;
      
      public static const TYPE_PIG1:int = 1;
      
      public static const TYPE_SKELETON1:int = 2;
      
      public static const TYPE_MURLOC1:int = 3;
      
      public static const TYPE_LANCER1:int = 4;
      
      public static const TYPE_GOLEM1:int = 5;
      
      public static const TYPE_KNIGHT1:int = 6;
      
      public static const TYPE_PIG2:int = 7;
      
      public static const TYPE_SKELETON2:int = 8;
      
      public static const TYPE_MURLOC2:int = 9;
      
      public static const TYPE_LANCER2:int = 10;
      
      public static const TYPE_GOLEM2:int = 11;
      
      public static const TYPE_KNIGHT2:int = 12;
      
      public static const TYPE_PIG3:int = 13;
      
      public static const TYPE_SKELETON3:int = 14;
      
      public static const TYPE_MURLOC3:int = 15;
      
      public static const TYPE_LANCER3:int = 16;
      
      public static const TYPE_GOLEM3:int = 17;
      
      public static const TYPE_KNIGHT3:int = 18;
      
      public static const TYPE_GHOST:int = 19;
      
      public static const TYPE_MINIBOSS1:int = 20;
      
      public static const TYPE_MINIBOSS2:int = 21;
      
      public static const TYPE_MINIBOSS3:int = 22;
      
      public static const TYPE_MINIBOSS4:int = 23;
      
      public static const TYPE_DARKLORD:int = 24;
      
      public static const names:Vector.<String> = Vector.<String>([null,"Armed Hog","Bone Soldier","Amphibian","Outlander","Rock Titan","Spirit Knight","War Boar","Skelerior","Dartphibian","Berserker","Steel Titan","Doom Knight","Hedgeboar","Skull Overlord","Deathphibian","Tribal Warlord","Volcanic Titan","Sataknight"]);
      
      public static const descriptions:Vector.<String> = Vector.<String>([null,"A peon of The Dark Order, don\'t be fooled by its cuteness.","An ordinary undead transformation of the guilty soldiers.","A waterspawned unit that loves to crawl.","A coward fighter who specializes range attack.","A living stone that has a giant form. Titan cominnnng in!!!","An awesome spirit that requires no physical flesh to fight.","A high level boar designed for war, able to block some damage.","Guilty, avengeful and has an ability of Lifesteal.","A bigger amphibian with double hook, more aggressive and deadly.","A trained coward fighter that can impale lance in further distance.","A rock titan evolution that seems scarier and in fact much stronger.","A frightening spirit that teleports in a glimpse.","Spawned with metal spine to blocks even more damage.","A scary skeleton that rules the underworld.","The final transformation of amphibian with trembling agility.","A true war master that is known as the ancient sniper."
      ,"A rising creature upon volcanic disaster, brings the real threat to your journey.","The chaotic fighter with a set of lethal skills that could bring an end to this game."]);
      
      public static const abilities:Vector.<String> = Vector.<String>([null,"None","None","None","Range","None","None","Endure","Lifesteal","Charge","Range+","Super Health","Teleport","Endure+","Lifesteal\nReincarnation","Charge+","Range++","Super Health\nEarth Slam","Teleport\nCritical Bash"]);
      
      public static const hpVal:Vector.<int> = Vector.<int>([null,250,450,200,350,2000,700,1250,2250,1000,1750,10000,3500,6250,8000,5000,8750,50000,17500,1,5000,10000,40000,80000,500000]);
      
      public static const damageVal:Vector.<int> = Vector.<int>([null,50,70,60,40,200,100,200,280,240,160,800,400,1000,1400,1200,800,4000,2000,0,100,250,2000,1500,0]);
      
      public static const speedVal:Vector.<Number> = Vector.<Number>([null,1.6,2.1,2.5,2.15,1.1,2.75,2,2.6,3,2.65,1.5,3.5,2.4,3.1,3.5,3.15,1.9,4.25,2.75,3.1,3.6,3,3.85,2.6]);
      
      public static const attackSpeedVal:Vector.<Number> = Vector.<Number>([null,2.4,1.5,2.1,2.7,3.75,1.8,2.4,1.5,2.1,2.7,3.75,1.8,2.4,1.5,2.1,2.7,3.75,1.8,0,4.4,3,5,3.6,1]);
      
      public static const goldVal:Vector.<int> = Vector.<int>([null,2,4,6,8,20,12,10,20,30,40,100,60,50,100,60,50,100,150,200,500,300,0,0,0,0,0]);
      
      public static const ntPosVal:Vector.<int> = Vector.<int>([null,40,40,20,35,70,60,40,45,25,45,80,70,50,60,30,55,90,80,40,50,70,110,85,50]);
      
      public var hp:int;
      
      public var maxHp:int;
      
      public var damage:int;
      
      public var speed:Number;
      
      public var attackSpeed:Number;
      
      public var gold:int;
      
      public var type:int;
      
      public var state:String;
      
      public var attackDelayed:Boolean;
      
      public var attackRange:int;
      
      public var dir:int;
      
      public var isActive:Boolean;
      
      public var lockToIdle:Boolean;
      
      public var changedTarget:Boolean;
      
      public var isBoss:Boolean = false;
      
      public var chargeMark:Vector.<Boolean>;
      
      public var vx:Number;
      
      public var vy:Number;
      
      private var rad:Number;
      
      public var targetX:int;
      
      public var targetY:int;
      
      private var scale:Number;
      
      public var hpBar:HorizontalBar;
      
      public var target:MovieClip;
      
      protected var eHit:MovieClip;
      
      private var rect:Rectangle;
      
      private var colorTransform:Color;
      
      private var tmAttack:CustomTimer;
      
      private var tmChangeTarget:CustomTimer;
      
      public function Enemy(param1:int)
      {
         super();
         this.type = param1;
         this.hpBar = new EnemyHpBar();
         addChild(this.hpBar);
         this.hpBar.x = -(this.hpBar.getWidth() / 2);
         this.hpBar.y = -(ntPosVal[param1] + 30);
         this.hpBar.setPercent(1);
         this.hpBar.visible = param1 != TYPE_GHOST;
         if(!this.isBoss)
         {
            this.scale = 1;
         }
         else
         {
            switch(param1)
            {
               case TYPE_MINIBOSS1:
                  this.scale = 1.6;
                  break;
               case TYPE_MINIBOSS2:
                  this.scale = 1.3;
                  break;
               case TYPE_MINIBOSS3:
                  this.scale = 1.18;
                  break;
               case TYPE_MINIBOSS4:
                  this.scale = 1.2;
            }
            scaleX = scaleY = this.scale;
         }
         this.hp = this.maxHp = hpVal[param1];
         this.damage = damageVal[param1];
         this.speed = speedVal[param1];
         this.attackSpeed = attackSpeedVal[param1];
         this.gold = goldVal[param1];
         if(Random.boolean())
         {
            x = -50;
            this.dir = 1;
            scaleX = this.dir * this.scale;
         }
         else
         {
            x = 1100;
            this.dir = -1;
            scaleX = this.dir * this.scale;
         }
         y = Random.integer(135,430);
         if(param1 == TYPE_LANCER1 || param1 == TYPE_LANCER2 || param1 == TYPE_LANCER3)
         {
            y = Random.integer(200,400);
         }
         this.attackDelayed = false;
         this.isActive = false;
         this.lockToIdle = false;
         this.changedTarget = false;
         this.vx = this.vy = 0;
         this.colorTransform = new Color();
         this.rect = new Rectangle(0,0,40,10);
         this.eHit = getChildByName("ehit_mc") as MovieClip;
         this.eHit.visible = false;
         this.eHit.stop();
         this.tmAttack = new CustomTimer(this.attackSpeed * 1000,1);
         this.tmAttack.addEventListener(TimerEvent.TIMER_COMPLETE,this.tmAttackComplete,false,0,true);
         if(this.isBoss)
         {
            this.tmChangeTarget = new CustomTimer(7000,1);
            this.tmChangeTarget.addEventListener(TimerEvent.TIMER_COMPLETE,this.tmChangeTargetComplete,false,0,true);
            this.tmChangeTarget.start();
         }
         this.changeState("idle");
      }
      
      public function destroy() : void
      {
         this.chargeMark = null;
         removeChild(this.hpBar);
         this.hpBar = null;
         this.target = null;
         this.eHit = null;
         this.rect = null;
         this.colorTransform = null;
         this.tmAttack.stop();
         this.tmAttack.removeEventListener(TimerEvent.TIMER_COMPLETE,this.tmAttackComplete);
         this.tmAttack = null;
         if(this.tmChangeTarget != null)
         {
            this.tmChangeTarget.stop();
            this.tmChangeTarget.removeEventListener(TimerEvent.TIMER_COMPLETE,this.tmChangeTargetComplete);
            this.tmChangeTarget = null;
         }
      }
      
      public function setTarget(param1:MovieClip) : void
      {
         this.target = param1;
      }
      
      public function update() : void
      {
         this.hpBar.update();
      }
      
      public function move(param1:Number, param2:Number) : void
      {
         this.changeState("move");
         x += param1 * this.speed;
         y += param2 * this.speed;
         this.scaleXTo(param1 < 0 ? -1 : 1);
         if(this.isActive)
         {
            if(param1 < 0 && x < 30)
            {
               x = 30;
            }
            else if(param1 > 0 && x > 1020)
            {
               x = 1020;
            }
            if(param2 < 0 && y < 135)
            {
               y = 135;
            }
            else if(param2 > 0 && y > 480)
            {
               y = 480;
            }
         }
         else if(param1 < 0 && x < 1020 || param1 > 0 && x > 30)
         {
            this.isActive = true;
         }
      }
      
      public function attack() : void
      {
         this.attackDelayed = true;
         this.changeState("attack");
         this.tmAttack.reset();
         this.tmAttack.start();
      }
      
      protected function attackTrigger() : void
      {
         dispatchEvent(new Event(EventList.ATTACK));
      }
      
      private function tmAttackComplete(param1:TimerEvent) : void
      {
         this.attackDelayed = false;
      }
      
      protected function deadComplete() : void
      {
         stop();
         visible = false;
         dispatchEvent(new Event(EventList.DEAD));
      }
      
      public function changeState(param1:String) : void
      {
         if(this.state == "dead")
         {
            return;
         }
         if(this.lockToIdle && param1 != "idle")
         {
            this.changeState("idle");
         }
         else if(this.state != param1)
         {
            this.state = param1;
            gotoAndPlay(param1);
         }
      }
      
      public function resetTmChangeTarget() : void
      {
         this.tmChangeTarget.reset();
         this.tmChangeTarget.start();
      }
      
      private function tmChangeTargetComplete(param1:TimerEvent) : void
      {
         this.changedTarget = false;
      }
      
      public function decHp(param1:int, param2:int) : void
      {
         this.hp -= param1;
         if(this.hp <= 0)
         {
            this.hp = 0;
            this.changeState("dead");
            this.hpBar.visible = false;
         }
         else if(Random.successionRate(param2))
         {
            this.changeState("hit");
         }
         if(!this.eHit.visible)
         {
            this.eHit.visible = true;
            this.eHit.gotoAndPlay(1);
         }
         this.hpBar.setPercent(this.hp / this.maxHp);
      }
      
      public function knockback(param1:int, param2:Number, param3:Number) : void
      {
         TweenLite.to(this,0.1,{
            "x":x + param2 * param1,
            "y":y + param3 * param1
         });
      }
      
      public function chargeHit(param1:int) : void
      {
         this.chargeMark[param1] = true;
      }
      
      public function scaleXTo(param1:int) : void
      {
         this.dir = param1;
         this.scaleX = param1 * this.scale;
         this.hpBar.scaleX = param1;
         this.hpBar.x = -param1 * (this.hpBar.getWidth() / 2);
      }
      
      public function getHitRect() : Rectangle
      {
         this.rect.x = x - this.rect.width * 0.5;
         this.rect.y = y - this.rect.height * 0.5;
         return this.rect;
      }
      
      public function pause() : void
      {
         Lib.stopAnimation(this);
         this.tmAttack.pause();
         if(this.tmChangeTarget != null)
         {
            this.tmChangeTarget.pause();
         }
      }
      
      public function resume() : void
      {
         Lib.playAnimation(this);
         this.tmAttack.resume();
         if(this.tmChangeTarget != null)
         {
            this.tmChangeTarget.resume();
         }
      }
   }
}

