package
{
   import firebeast.Audio;
   import firebeast.Data;
   import firebeast.EventList;
   import firebeast.Lib;
   import fl.motion.Color;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.ui.Keyboard;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2355")]
   public class RuneShop extends MovieClip
   {
      
      public var _mc:MovieClip;
      
      private var gold:int;
      
      private var colorTransform:Color;
      
      private var usedFreeRune:Boolean;
      
      private var numberCounter:NumberCounter;
      
      public function RuneShop()
      {
         super();
         addFrameScript(7,this.frame8,13,this.frame14);
         Rune.init();
         this.numberCounter = new NumberCounter();
         this.gold = Data.gold;
         this.colorTransform = new Color();
         this._mc.reset_btn.addEventListener(MouseEvent.CLICK,this.onClickReset,false,0,true);
         this._mc.start_btn.addEventListener(MouseEvent.CLICK,this.onClickStart,false,0,true);
         this._mc.introfreerune_mc.visible = false;
         this.usedFreeRune = Data.usedFreeRune;
         if(!Data.introFreeRune)
         {
            this._mc.introfreerune_mc.visible = true;
            Data.introFreeRune = true;
            addEventListener(MouseEvent.CLICK,this.onClick,false,0,true);
         }
         this.update();
         addEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage,false,0,true);
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
         stage.addEventListener(KeyboardEvent.KEY_DOWN,this.keyStart,false,0,true);
      }
      
      private function update(param1:Boolean = false) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:SimpleButton = null;
         var _loc4_:int = 0;
         var _loc5_:int = 1;
         while(_loc5_ <= 5)
         {
            _loc2_ = this._mc.getChildByName("rune" + _loc5_ + "_mc") as MovieClip;
            _loc4_ = Rune.priceOf(_loc5_,Rune.levelOf(_loc5_) + 1);
            _loc2_.icon_mc.gotoAndStop(_loc5_);
            _loc2_.name_txt.text = Rune.names[_loc5_].toUpperCase();
            _loc2_.description_txt.text = Rune.descriptions[_loc5_];
            _loc2_.effect_txt.text = Rune.effectOf(_loc5_);
            if(!param1)
            {
               _loc2_.level_mc.gotoAndStop("level" + Rune.levelOf(_loc5_));
            }
            this.resetTransform(_loc2_.buy_mc);
            if(this.isAvailable(_loc5_))
            {
               if(this.usedFreeRune)
               {
                  if(Rune.levelOf(_loc5_) < Rune.maxLevel)
                  {
                     _loc2_.buy_mc.gotoAndStop(1);
                     _loc2_.buy_mc.price_txt.mouseEnabled = false;
                     _loc2_.buy_mc.price_txt.text = Lib.cashStringOf(_loc4_);
                     if(_loc4_ <= this.gold)
                     {
                        _loc2_.buy_mc.gotoAndStop(1);
                        _loc2_.buy_mc._btn.addEventListener(MouseEvent.CLICK,this.buyRune,false,0,true);
                     }
                     else
                     {
                        _loc2_.buy_mc.gotoAndStop(2);
                        this.setTransform(_loc2_.buy_mc,12757890,0.45);
                     }
                  }
                  else
                  {
                     _loc2_.buy_mc.gotoAndStop(3);
                  }
               }
               else
               {
                  _loc2_.buy_mc.gotoAndStop(5);
                  _loc2_.buy_mc._btn.addEventListener(MouseEvent.CLICK,this.buyRune,false,0,true);
               }
            }
            else
            {
               _loc2_.buy_mc.gotoAndStop(4);
            }
            _loc5_++;
         }
         if(!param1)
         {
            this._mc.gold_mc._txt.text = Lib.cashStringOf(this.gold);
         }
      }
      
      private function buyRune(param1:MouseEvent) : void
      {
         var _loc6_:int = 0;
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.parent.parent.name;
         var _loc4_:int = int(_loc3_.substr(4,1));
         var _loc5_:int = this.gold;
         (_loc2_.parent.parent.getChildByName("level_mc") as MovieClip).gotoAndPlay("level" + Rune.levelOf(_loc4_));
         if(this.usedFreeRune)
         {
            _loc6_ = Rune.priceOf(_loc4_,Rune.levelOf(_loc4_) + 1);
            this.gold -= _loc6_;
         }
         else
         {
            this.usedFreeRune = true;
         }
         Rune.incLevel(_loc4_);
         Rune.init();
         this.numberCounter.start(this._mc.gold_mc._txt,_loc5_,this.gold,0.5);
         this.update(true);
         Audio.playSfx(SfxBuy);
      }
      
      private function onClickReset(param1:MouseEvent) : void
      {
         Rune.resetLevels();
         Rune.init();
         this.gold = Data.gold;
         this.usedFreeRune = Data.usedFreeRune;
         this.update();
         Audio.playSfx(SfxClick);
      }
      
      private function onClickStart(param1:MouseEvent = null) : void
      {
         this._mc.reset_btn.removeEventListener(MouseEvent.CLICK,this.onClickReset);
         this._mc.start_btn.removeEventListener(MouseEvent.CLICK,this.onClickStart);
         stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.keyStart);
         Data.gold = this.gold;
         Data.usedFreeRune = this.usedFreeRune;
         Data.save();
         gotoAndPlay("hide");
         Audio.playSfx(SfxClick2);
         var _loc2_:int = 0;
         var _loc3_:int = 1;
         while(_loc3_ <= 5)
         {
            _loc2_ += Rune.levelOf(_loc3_);
            _loc3_++;
         }
         Achievement.incValue(25,_loc2_);
         if(_loc2_ == 15)
         {
            Achievement.unlock(23);
         }
      }
      
      private function keyStart(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == Keyboard.SPACE)
         {
            this.onClickStart();
         }
      }
      
      private function isAvailable(param1:int) : Boolean
      {
         var _loc2_:Boolean = true;
         if(LevelDesign.isQuest)
         {
            if(param1 == Rune.REGEN && LevelDesign.mode == LevelDesign.MODE_SUDDENDEATH)
            {
               _loc2_ = false;
            }
            if(param1 == Rune.IMMORTAL && (LevelDesign.mode == LevelDesign.MODE_SUDDENDEATH || !LevelDesign.questChars[0]))
            {
               _loc2_ = false;
            }
            if(param1 == Rune.VITALITY && LevelDesign.mode == LevelDesign.MODE_SUDDENDEATH)
            {
               _loc2_ = false;
            }
            if(param1 == Rune.GIFTS)
            {
               _loc2_ = false;
            }
         }
         return _loc2_;
      }
      
      public function setTransform(param1:MovieClip, param2:int, param3:Number = 0.6) : void
      {
         this.colorTransform.setTint(param2,param3);
         param1.transform.colorTransform = this.colorTransform;
      }
      
      private function resetTransform(param1:MovieClip) : void
      {
         if(this.colorTransform != null)
         {
            this.colorTransform.setTint(0,0);
            param1.transform.colorTransform = this.colorTransform;
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         removeEventListener(MouseEvent.CLICK,this.onClick);
         this._mc.introfreerune_mc.visible = false;
      }
      
      internal function frame8() : *
      {
         stop();
      }
      
      internal function frame14() : *
      {
         stop();
         visible = false;
         dispatchEvent(new Event(EventList.COMPLETE));
      }
   }
}

