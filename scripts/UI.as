package
{
   import Prototype_fla.titleanima_1396;
   import com.greensock.TweenLite;
   import com.greensock.easing.Back;
   import firebeast.Audio;
   import firebeast.Data;
   import firebeast.EventList;
   import firebeast.Lib;
   import firebeast.MessageBox;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2033")]
   public class UI extends MovieClip
   {
      
      public static const PAGE_TITLE:int = 1;
      
      public static const PAGE_STORAGE:int = 2;
      
      public static const PAGE_CREDITS:int = 3;
      
      public static const PAGE_STAGESELECT:int = 4;
      
      public static const PAGE_NAVIGATION:int = 5;
      
      public static const PAGE_UPGRADES:int = 1;
      
      public static const PAGE_ACHIEVEMENTS:int = 2;
      
      public static const PAGE_COMPENDIUM:int = 3;
      
      public static const PAGE_SUPPORT:int = 4;
      
      public var stage12_mc:MovieClip;
      
      public var path_mc:MovieClip;
      
      public var settings_btn:SimpleButton;
      
      public var stage13_mc:MovieClip;
      
      public var stage8_mc:MovieClip;
      
      public var stage10_mc:MovieClip;
      
      public var stage9_mc:MovieClip;
      
      public var joinus_btn:SimpleButton;
      
      public var upgrades_mc:MovieClip;
      
      public var stage11_mc:MovieClip;
      
      public var introfreeupgrade_mc:MovieClip;
      
      public var excupgrades_mc:MovieClip;
      
      public var introtabnpc_mc:MovieClip;
      
      public var stage14_mc:MovieClip;
      
      public var credits_mc:MovieClip;
      
      public var introupgrade_mc:MovieClip;
      
      public var mainmenu_btn:SimpleButton;
      
      public var stage15_mc:MovieClip;
      
      public var stage2_mc:MovieClip;
      
      public var settings_mc:MovieClip;
      
      public var stageselect_mc:MovieClip;
      
      public var stage3_mc:MovieClip;
      
      public var credits_btn:SimpleButton;
      
      public var stage1_mc:MovieClip;
      
      public var host_btn:SimpleButton;
      
      public var stage_mc:MovieClip;
      
      public var stage6_mc:MovieClip;
      
      public var introachievement_mc:MovieClip;
      
      public var excachievements_mc:MovieClip;
      
      public var support_mc:MovieClip;
      
      public var walkthrough_btn:SimpleButton;
      
      public var stage7_mc:MovieClip;
      
      public var moregames_btn:SimpleButton;
      
      public var window_mc:MovieClip;
      
      public var compendium_mc:MovieClip;
      
      public var stage4_mc:MovieClip;
      
      public var play_btn:SimpleButton;
      
      public var introskill_mc:MovieClip;
      
      public var stage5_mc:MovieClip;
      
      public var saveslot_mc:titleanima_1396;
      
      public var sponsor_btn:SimpleButton;
      
      public var blocker_mc:MovieClip;
      
      public var achievements_mc:MovieClip;
      
      private var buttons:Vector.<SimpleButton>;
      
      private var prevPage:int;
      
      private var curPage:int;
      
      private var curAchievementPage:int;
      
      private var curUpgradeType:int;
      
      private var curCompendiumPage:int;
      
      private var selectedCompendiumPic:int;
      
      private var i:int;
      
      private var len:int;
      
      private var curStage:int;
      
      private var curSubStage:int;
      
      public var selectedStage:int;
      
      public var isQuest:Boolean;
      
      private var numberCounter:NumberCounter;
      
      public function UI()
      {
         super();
         this.buttons = Vector.<SimpleButton>([]);
         this.numberCounter = new NumberCounter();
         this.settings_mc.visible = false;
         this.settings_mc._mc.ok_btn.addEventListener(MouseEvent.CLICK,this.closeSettings,false,0,true);
         this.settings_btn.addEventListener(MouseEvent.CLICK,this.openSettings,false,0,true);
      }
      
      public function destroy() : void
      {
      }
      
      public function navigate(param1:int, param2:Boolean = false) : void
      {
         this.len = this.buttons.length;
         this.i = 0;
         while(this.i < this.len)
         {
            this.buttons[this.i].removeEventListener(MouseEvent.CLICK,this.mouseClickHandler);
            ++this.i;
         }
         if(!param2)
         {
            this.showPage(param1);
         }
         else
         {
            Main.addTransition(this.showPage,[param1]);
         }
      }
      
      private function showPage(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:MovieClip = null;
         this.prevPage = this.curPage;
         this.curPage = param1;
         gotoAndStop(this.curPage);
         switch(this.curPage)
         {
            case PAGE_TITLE:
               if(this.prevPage != PAGE_CREDITS)
               {
                  this.credits_mc.visible = false;
               }
               if(Audio.bgmIsPlaying(Audio.BGM_MENU))
               {
                  Audio.fadeOut(Audio.BGM_MENU,0.5);
               }
               if(!Audio.bgmIsPlaying(Audio.BGM_TITLE))
               {
                  Audio.playBgm(Audio.BGM_TITLE,true,true);
                  Audio.fadeIn(Audio.BGM_TITLE,0.5);
               }
               this.saveslot_mc.visible = false;
               this.buttons = Vector.<SimpleButton>([this.play_btn,this.credits_btn,this.moregames_btn,this.sponsor_btn,this.joinus_btn,this.host_btn]);
               break;
            case PAGE_STORAGE:
               this.saveslot_mc.visible = true;
               this.saveslot_mc.gotoAndPlay("show");
               _loc2_ = 1;
               while(_loc2_ <= 3)
               {
                  _loc3_ = this.saveslot_mc.getChildByName("slot" + _loc2_ + "_mc") as MovieClip;
                  _loc3_._mc.mouseEnabled = false;
                  _loc3_._mc.mouseChildren = false;
                  _loc3_._mc.slot_mc.gotoAndStop(_loc2_);
                  Data.open(_loc2_);
                  if(!Data.hasSavedGame())
                  {
                     _loc3_.delete_btn.visible = false;
                     _loc3_._mc.gotoAndStop(1);
                     _loc3_._btn.addEventListener(MouseEvent.CLICK,this.createSlot,false,0,true);
                  }
                  else
                  {
                     Data.load();
                     _loc3_.delete_btn.visible = true;
                     _loc3_._mc.gotoAndStop(2);
                     _loc3_._btn.addEventListener(MouseEvent.CLICK,this.loadSlot,false,0,true);
                     _loc3_._mc.stage_txt.text = "STAGE " + Data.stageUnlocked;
                     _loc3_._mc.quest_txt.text = Data.numberQuestCleared + "/30";
                     _loc3_._mc.achievement_txt.text = Achievement.numberUnlocked + "/" + Achievement.QTY;
                     _loc3_.delete_btn.addEventListener(MouseEvent.CLICK,this.confirmDelete,false,0,true);
                  }
                  _loc2_++;
               }
               this.buttons = Vector.<SimpleButton>([this.saveslot_mc.closestorage_btn]);
               break;
            case PAGE_CREDITS:
               this.credits_mc.visible = true;
               this.credits_mc.mouseEnabled = true;
               this.credits_mc.gotoAndPlay("show");
               this.buttons = Vector.<SimpleButton>([this.credits_mc._mc.closecredits_btn]);
               break;
            case PAGE_STAGESELECT:
               this.stageselect_mc.gotoAndStop(2);
               this.upgrades_mc.gotoAndStop(1);
               this.achievements_mc.gotoAndStop(1);
               this.compendium_mc.gotoAndStop(1);
               this.support_mc.gotoAndStop(1);
               if(Audio.bgmIsPlaying(Audio.BGM_TITLE))
               {
                  Audio.fadeOut(Audio.BGM_TITLE,0.5);
               }
               if(!Audio.bgmIsPlaying(Audio.BGM_MENU))
               {
                  Audio.playBgm(Audio.BGM_MENU,true,true);
                  Audio.fadeIn(Audio.BGM_MENU,0.5);
               }
               this.stage_mc.visible = false;
               this.buttons = Vector.<SimpleButton>([this.upgrades_mc.upgrades_btn,this.achievements_mc.achievements_btn,this.compendium_mc.compendium_btn,this.support_mc.support_btn,this.mainmenu_btn,this.moregames_btn,this.walkthrough_btn,this.joinus_btn]);
               this.updateStage();
               this.excupgrades_mc.mouseEnabled = this.excupgrades_mc.mouseChildren = this.excachievements_mc.mouseEnabled = this.excachievements_mc.mouseChildren = false;
               this.excupgrades_mc.visible = this.upgradeAvailable();
               this.excachievements_mc.visible = this.achievementAvailable();
               break;
            case PAGE_NAVIGATION:
               this.stageselect_mc.gotoAndStop(1);
               this.upgrades_mc.gotoAndStop(1);
               this.achievements_mc.gotoAndStop(1);
               this.compendium_mc.gotoAndStop(1);
               this.support_mc.gotoAndStop(1);
               this.buttons = Vector.<SimpleButton>([this.stageselect_mc.stageselect_btn,this.upgrades_mc.upgrades_btn,this.achievements_mc.achievements_btn,this.compendium_mc.compendium_btn,this.support_mc.support_btn,this.mainmenu_btn,this.moregames_btn]);
               this.excupgrades_mc.mouseEnabled = this.excupgrades_mc.mouseChildren = this.excachievements_mc.mouseEnabled = this.excachievements_mc.mouseChildren = false;
               this.excupgrades_mc.visible = this.upgradeAvailable();
               this.excachievements_mc.visible = this.achievementAvailable();
               this.introskill_mc.visible = false;
               this.introfreeupgrade_mc.visible = false;
               this.introtabnpc_mc.visible = false;
         }
         this.len = this.buttons.length;
         _loc2_ = 0;
         while(_loc2_ < this.len)
         {
            this.buttons[_loc2_].addEventListener(MouseEvent.CLICK,this.mouseClickHandler,false,0,true);
            _loc2_++;
         }
      }
      
      public function openWindow(param1:int) : void
      {
         var _loc2_:MovieClip = null;
         this.stageselect_mc.gotoAndStop(1);
         this.upgrades_mc.gotoAndStop(1);
         this.achievements_mc.gotoAndStop(1);
         this.compendium_mc.gotoAndStop(1);
         this.support_mc.gotoAndStop(1);
         this.window_mc.gotoAndStop(param1);
         switch(param1)
         {
            case PAGE_UPGRADES:
               this.upgrades_mc.gotoAndStop(2);
               this.showUpgrade(0);
               break;
            case PAGE_ACHIEVEMENTS:
               this.achievements_mc.gotoAndStop(2);
               this.showAchievement(1);
               break;
            case PAGE_COMPENDIUM:
               this.compendium_mc.gotoAndStop(2);
               this.showCompendium(1);
               _loc2_ = this.window_mc.getChildByName("pic1_mc") as MovieClip;
               _loc2_.border_mc.gotoAndStop(3);
               this.showCompendiumPic(1);
               break;
            case PAGE_SUPPORT:
               this.support_mc.gotoAndStop(2);
               this.window_mc.sponsor_btn.addEventListener(MouseEvent.CLICK,Main.openSponsorLinkMoreGold,false,0,true);
               this.window_mc.fbfacebook_mc.addEventListener(MouseEvent.CLICK,this.onClickLink,false,0,true);
               this.window_mc.fbtwitter_mc.addEventListener(MouseEvent.CLICK,this.onClickLink,false,0,true);
               this.window_mc.spfacebook_mc.addEventListener(MouseEvent.CLICK,this.onClickLink,false,0,true);
               this.window_mc.sptwitter_mc.addEventListener(MouseEvent.CLICK,this.onClickLink,false,0,true);
               this.window_mc.spweb_mc.addEventListener(MouseEvent.CLICK,this.onClickLink,false,0,true);
               this.window_mc.fbfacebook_mc.checklist_mc.visible = Data.likedFbFacebook;
               this.window_mc.fbtwitter_mc.checklist_mc.visible = Data.followedFbTwitter;
               this.window_mc.spfacebook_mc.checklist_mc.visible = Data.likedSpFacebook;
               this.window_mc.sptwitter_mc.checklist_mc.visible = Data.followedSpTwitter;
               this.window_mc.spweb_mc.checklist_mc.visible = Data.visitedSpWeb;
         }
      }
      
      private function openSettings(param1:MouseEvent) : void
      {
         this.settings_mc.visible = true;
         this.settings_mc.mouseEnabled = true;
         this.settings_mc.gotoAndPlay("show");
         Audio.playSfx(SfxClick);
      }
      
      private function closeSettings(param1:MouseEvent) : void
      {
         this.settings_mc.mouseEnabled = false;
         this.settings_mc.gotoAndPlay("hide");
         Audio.playSfx(SfxClick);
      }
      
      private function mouseClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         _loc2_ = (param1.currentTarget as SimpleButton).name;
         _loc2_ = _loc2_.substring(0,_loc2_.indexOf("_btn"));
         switch(_loc2_)
         {
            case "play":
               this.navigate(PAGE_STORAGE);
               Audio.playSfx(SfxClick);
               break;
            case "credits":
               this.navigate(PAGE_CREDITS);
               Audio.playSfx(SfxClick);
               break;
            case "closecredits":
               this.credits_mc.mouseEnabled = false;
               this.credits_mc.gotoAndPlay("hide");
               this.navigate(PAGE_TITLE);
               Audio.playSfx(SfxClick);
               break;
            case "closestorage":
               this.saveslot_mc.gotoAndPlay("hide");
               this.navigate(PAGE_TITLE);
               Audio.playSfx(SfxClick);
               break;
            case "stageselect":
               this.navigate(PAGE_STAGESELECT);
               Audio.playSfx(SfxClick2);
               break;
            case "upgrades":
               this.navigate(PAGE_NAVIGATION);
               this.openWindow(PAGE_UPGRADES);
               Audio.playSfx(SfxClick2);
               break;
            case "achievements":
               this.navigate(PAGE_NAVIGATION);
               this.openWindow(PAGE_ACHIEVEMENTS);
               Audio.playSfx(SfxClick2);
               break;
            case "compendium":
               this.navigate(PAGE_NAVIGATION);
               this.openWindow(PAGE_COMPENDIUM);
               Audio.playSfx(SfxClick2);
               break;
            case "support":
               this.navigate(PAGE_NAVIGATION);
               this.openWindow(PAGE_SUPPORT);
               Audio.playSfx(SfxClick2);
               break;
            case "moregames":
               if(this.curPage == PAGE_TITLE)
               {
                  navigateToURL(new URLRequest("http://www.swartag.com/?ref=mighty-knight&area=play-more-main"),"_blank");
               }
               else
               {
                  navigateToURL(new URLRequest("http://www.swartag.com/?ref=mighty-knight&area=play-more-world"),"_blank");
               }
               Audio.playSfx(SfxClick);
               break;
            case "sponsor":
               if(this.curPage == PAGE_TITLE)
               {
                  Main.openSponsorLinkMain();
               }
               Audio.playSfx(SfxClick);
               break;
            case "joinus":
               Main.openSponsorJoinUs();
               Audio.playSfx(SfxClick);
               break;
            case "host":
               navigateToURL(new URLRequest("http://www.swartag.com/?redirect=host-mighty-knight"),"_blank");
               Audio.playSfx(SfxClick);
               break;
            case "walkthrough":
               Main.openSponsorWalkthrough();
               Audio.playSfx(SfxClick);
               break;
            case "mainmenu":
               this.navigate(PAGE_TITLE,true);
               Audio.playSfx(SfxClick);
         }
      }
      
      private function createSlot(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget.parent as MovieClip;
         var _loc3_:int = int(_loc2_.name.substr(4,1));
         Data.open(_loc3_);
         Data.create();
         Data.save();
         this.selectedStage = 1;
         Main.addTransition(Main.initOpening);
         Audio.playSfx(SfxClick2);
      }
      
      private function loadSlot(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget.parent as MovieClip;
         var _loc3_:int = int(_loc2_.name.substr(4,1));
         Data.open(_loc3_);
         Data.load();
         this.navigate(PAGE_STAGESELECT,true);
         Audio.playSfx(SfxClick2);
      }
      
      private function confirmDelete(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget.parent as MovieClip;
         var _loc3_:int = int(_loc2_.name.substr(4,1));
         Data.open(_loc3_);
         MessageBox.show("DELETE CURRENT PROGRESS\nAND START A NEW ADVENTURE?",MessageBox.YES_NO);
         MessageBox.addCallback(MessageBox.BUTTON_YES,this.deleteSlot);
         Audio.playSfx(SfxClick);
      }
      
      private function deleteSlot() : void
      {
         Data.clear();
         var _loc1_:MovieClip = this.saveslot_mc.getChildByName("slot" + Data.slot + "_mc") as MovieClip;
         _loc1_.delete_btn.visible = false;
         _loc1_._mc.gotoAndStop(1);
         _loc1_._btn.removeEventListener(MouseEvent.CLICK,this.loadSlot);
         _loc1_._btn.addEventListener(MouseEvent.CLICK,this.createSlot,false,0,true);
      }
      
      private function updateStage() : void
      {
         var _loc1_:MovieClip = null;
         var _loc2_:int = 0;
         this.blocker_mc.visible = false;
         this.introupgrade_mc.visible = false;
         this.introachievement_mc.visible = false;
         this.path_mc.gotoAndStop("unlock" + Data.stageUnlocked);
         this.i = 1;
         while(this.i <= 15)
         {
            _loc1_ = getChildByName("stage" + this.i + "_mc") as MovieClip;
            if(this.i <= Data.stageUnlocked)
            {
               if(this.i <= Data.stageCleared)
               {
                  if(this.i < 15)
                  {
                     _loc1_.gotoAndStop("complete" + (this.numQuestCompleted(this.i) + 1));
                  }
                  else
                  {
                     _loc1_.gotoAndStop("complete3");
                  }
                  if(this.i == 3 || this.i == 6 || this.i == 9 || this.i == 12 || this.i == 15)
                  {
                     _loc1_._mc.gotoAndStop(2);
                  }
                  else
                  {
                     _loc1_._mc.gotoAndStop(1);
                  }
               }
               else
               {
                  _loc1_.gotoAndStop("complete0");
                  if(this.i == 3 || this.i == 6 || this.i == 9 || this.i == 12 || this.i == 15)
                  {
                     _loc1_._mc.gotoAndStop(2);
                  }
                  else
                  {
                     _loc1_._mc.gotoAndStop(1);
                  }
               }
               _loc1_.visible = true;
               _loc1_._mc._btn.addEventListener(MouseEvent.CLICK,this.onClickStage,false,0,true);
            }
            else
            {
               _loc1_.visible = false;
            }
            ++this.i;
         }
         if(Data.stageToAnimate != 0)
         {
            this.blocker_mc.visible = true;
            TweenLite.delayedCall(1,this.animateStage,[Data.stageToAnimate]);
         }
         else if(Data.questToAnimate != 0)
         {
            this.blocker_mc.visible = true;
            TweenLite.delayedCall(1,this.animateQuest,[Data.questToAnimate]);
         }
         else if(!Data.introUpgrade)
         {
            this.introupgrade_mc.visible = true;
            Data.introUpgrade = true;
         }
         else if(!Data.introAchievement && Data.stageCleared >= 2)
         {
            this.introachievement_mc.visible = true;
            Data.introAchievement = true;
         }
      }
      
      private function onClickStage(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget.parent.parent;
         var _loc3_:int = int(_loc2_.name.substring(5,_loc2_.name.indexOf("_mc")));
         this.showStage(_loc3_);
         Audio.playSfx(SfxClick);
      }
      
      private function showStage(param1:int) : void
      {
         var _loc2_:int = 0;
         this.curStage = param1;
         this.stage_mc.visible = true;
         this.stage_mc.gotoAndPlay("show");
         if(param1 <= 3)
         {
            _loc2_ = 1;
         }
         else if(param1 <= 6)
         {
            _loc2_ = 2;
         }
         else if(param1 <= 9)
         {
            _loc2_ = 3;
         }
         else if(param1 <= 12)
         {
            _loc2_ = 4;
         }
         else if(param1 <= 14)
         {
            _loc2_ = 5;
         }
         else
         {
            _loc2_ = 6;
         }
         this.stage_mc._mc.bg_mc.gotoAndStop(_loc2_);
         if(param1 != 15)
         {
            this.stage_mc._mc.bg_mc.stage_txt.text = "STAGE " + param1;
            this.stage_mc._mc.sub1_mc.visible = this.stage_mc._mc.sub2_mc.visible = true;
         }
         else
         {
            this.stage_mc._mc.sub1_mc.visible = this.stage_mc._mc.sub2_mc.visible = false;
         }
         this.stage_mc._mc.advance_btn.addEventListener(MouseEvent.CLICK,this.onClickAdvance,false,0,true);
         this.stage_mc._mc.close_btn.addEventListener(MouseEvent.CLICK,this.onClickCloseStage,false,0,true);
         this.showSubStage(0);
      }
      
      private function showSubStage(param1:int) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:Vector.<String> = null;
         var _loc8_:Vector.<String> = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         this.curSubStage = param1;
         _loc3_ = 0;
         while(_loc3_ <= 2)
         {
            _loc2_ = this.stage_mc._mc.getChildByName("sub" + _loc3_ + "_mc") as MovieClip;
            _loc2_.checklist_mc.mouseEnabled = false;
            _loc4_ = (this.curStage - 1) * 2 + _loc3_;
            _loc5_ = LevelDesign.questMode[_loc4_];
            if(_loc3_ != param1)
            {
               if(_loc3_ == 0)
               {
                  _loc2_.gotoAndStop(1);
                  _loc2_._btn.addEventListener(MouseEvent.CLICK,this.onClickSubStage,false,0,true);
                  _loc2_.checklist_mc.visible = this.curStage <= Data.stageCleared;
               }
               else
               {
                  if(this.curStage <= Data.stageCleared)
                  {
                     _loc2_.gotoAndStop(_loc5_);
                     _loc2_._btn.addEventListener(MouseEvent.CLICK,this.onClickSubStage,false,0,true);
                  }
                  else
                  {
                     _loc2_.gotoAndStop(7);
                  }
                  _loc2_.checklist_mc.visible = Data.questCleared[_loc4_];
               }
            }
            else if(_loc3_ == 0)
            {
               _loc2_.gotoAndStop(2);
               _loc2_.checklist_mc.visible = this.curStage <= Data.stageCleared;
            }
            else
            {
               _loc2_.gotoAndStop(_loc5_ + 3);
               _loc2_.checklist_mc.visible = Data.questCleared[_loc4_];
            }
            _loc3_++;
         }
         if(param1 == 0)
         {
            if(this.curStage <= 3)
            {
               _loc6_ = "Known as the endless plains, travelling deeply will only leave painful regret with no end in sight.";
            }
            else if(this.curStage <= 6)
            {
               _loc6_ = "Nature is only the beginning, deep in the forest lies the haunting creatures of chaos.";
            }
            else if(this.curStage <= 9)
            {
               _loc6_ = "A bizarre volcanic cave with eternal eruption caused by the unstable dark aura of The Dark Order.";
            }
            else if(this.curStage <= 12)
            {
               _loc6_ = "A connecting bridge that is guarded by a horde of monsters. It is said no human ever passed this bridge alive.";
            }
            else if(this.curStage <= 14)
            {
               _loc6_ = "It is believed that all of those demonic creatures were summoned here by the dark ritual.";
            }
            else
            {
               _loc6_ = "Your final battle is here in the most terrorizing realm in the castle. Could you make it back in one piece?";
            }
            this.stage_mc._mc.description_txt.text = _loc6_;
            this.stage_mc._mc.reward_txt.text = Lib.cashStringOf(LevelDesign.rewards[this.curStage]);
            this.stage_mc._mc.questspec_mc.visible = false;
         }
         else
         {
            _loc7_ = Vector.<String>([null,"Eliminate","Sudden Death","Time Attack"]);
            _loc8_ = Vector.<String>([null,"Eliminate all enemies.","Eliminate all enemies without getting hit.","Eliminate all enemies before time runs out."]);
            _loc9_ = (this.curStage - 1) * 2 + this.curSubStage;
            _loc5_ = LevelDesign.questMode[_loc9_];
            this.stage_mc._mc.description_txt.text = "Quest " + this.curSubStage + " - " + _loc7_[_loc5_] + "\n" + _loc8_[_loc5_];
            this.stage_mc._mc.reward_txt.text = Lib.cashStringOf(LevelDesign.questRewards[_loc9_]);
            this.stage_mc._mc.questspec_mc.visible = true;
            _loc10_ = 1;
            _loc3_ = 1;
            while(_loc3_ <= 4)
            {
               (this.stage_mc._mc.questspec_mc.getChildByName("char" + _loc3_ + "_mc") as MovieClip).visible = false;
               _loc3_++;
            }
            _loc3_ = 0;
            while(_loc3_ <= 3)
            {
               if(LevelDesign.questChars[_loc9_][_loc3_])
               {
                  _loc2_ = this.stage_mc._mc.questspec_mc.getChildByName("char" + _loc10_ + "_mc") as MovieClip;
                  _loc2_.visible = true;
                  _loc2_.gotoAndStop(_loc3_ + 1);
                  this.stage_mc._mc.questspec_mc.maxlevel_txt.text = LevelDesign.questMaxLevels[_loc9_];
                  _loc10_++;
               }
               _loc3_++;
            }
         }
      }
      
      private function onClickSubStage(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget.parent;
         var _loc3_:int = int(_loc2_.name.substring(3,_loc2_.name.indexOf("_mc")));
         this.showSubStage(_loc3_);
         Audio.playSfx(SfxClick);
      }
      
      private function onClickAdvance(param1:MouseEvent) : void
      {
         this.isQuest = this.curSubStage != 0;
         this.selectedStage = !this.isQuest ? this.curStage : int((this.curStage - 1) * 2 + this.curSubStage);
         Audio.playSfx(SfxClick2);
         Audio.fadeOut(Audio.BGM_MENU,0.5);
         Main.addTransition(Main.menuToGame);
      }
      
      private function onClickCloseStage(param1:MouseEvent) : void
      {
         this.stage_mc.gotoAndPlay("hide");
         Audio.playSfx(SfxClick);
      }
      
      private function animateStage(param1:int) : void
      {
         var _loc2_:MovieClip = null;
         _loc2_ = getChildByName("stage" + param1 + "_mc") as MovieClip;
         if(param1 < 15)
         {
            _loc2_.gotoAndPlay("complete0");
         }
         else
         {
            _loc2_.gotoAndPlay("completefinal");
            _loc2_._mc.gotoAndStop(2);
         }
         TweenLite.delayedCall(0.35,this.showPath);
         Audio.playSfx(SfxFlagClear);
      }
      
      private function showPath() : void
      {
         var _loc1_:int = Data.stageToAnimate;
         if(_loc1_ < 15)
         {
            this.path_mc.gotoAndPlay("unlock" + Data.stageToAnimate);
            this.path_mc.addEventListener(EventList.COMPLETE,this.animateComplete,false,0,true);
         }
         Data.stageToAnimate = 0;
         if(Data.stageUnlocked < 15)
         {
            ++Data.stageUnlocked;
         }
         if(Data.stageCleared < 15)
         {
            ++Data.stageCleared;
         }
         Data.save();
         if(_loc1_ == 15)
         {
            this.updateStage();
         }
      }
      
      private function animateQuest(param1:int) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:int = 0;
         _loc3_ = (param1 - 1) / 2 + 1;
         _loc2_ = getChildByName("stage" + _loc3_ + "_mc") as MovieClip;
         _loc2_.gotoAndPlay("complete" + (this.numQuestCompleted(_loc3_) + 1));
         _loc2_.addEventListener(EventList.COMPLETE,this.animateComplete,false,0,true);
         Data.questToAnimate = 0;
         Data.questCleared[param1] = true;
         Data.save();
         Audio.playSfx(SfxFlagClear);
      }
      
      private function numQuestCompleted(param1:int) : int
      {
         var _loc2_:int = 0;
         if(Data.questCleared[(param1 - 1) * 2 + 1])
         {
            _loc2_++;
         }
         if(Data.questCleared[(param1 - 1) * 2 + 2])
         {
            _loc2_++;
         }
         return _loc2_;
      }
      
      private function animateComplete(param1:Event) : void
      {
         param1.currentTarget.removeEventListener(EventList.COMPLETE,this.animateComplete);
         this.updateStage();
      }
      
      private function showUpgrade(param1:int, param2:Boolean = false) : void
      {
         var _loc3_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         if(!param2)
         {
            this.window_mc.gold_mc._txt.text = Lib.cashStringOf(Data.gold);
         }
         this.curUpgradeType = param1;
         _loc3_ = 1;
         while(_loc3_ <= 3)
         {
            _loc4_ = this.window_mc.tab_mc.getChildByName("lock" + _loc3_ + "_mc") as MovieClip;
            _loc4_.visible = !Data.introNpc[_loc3_];
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ <= 3)
         {
            _loc4_ = this.window_mc.tab_mc.getChildByName("char" + _loc3_ + "_mc") as MovieClip;
            if(_loc3_ != 0)
            {
               _loc4_.visible = Data.introNpc[_loc3_];
            }
            if(_loc3_ != param1)
            {
               _loc4_.gotoAndStop(1);
               _loc4_._btn.addEventListener(MouseEvent.CLICK,this.onClickUpgradeTab,false,0,true);
            }
            else
            {
               _loc4_.gotoAndStop(2);
            }
            _loc3_++;
         }
         if(param1 == 0)
         {
            _loc3_ = 1;
            while(_loc3_ <= 4)
            {
               _loc4_ = this.window_mc.getChildByName("upg" + _loc3_ + "_mc") as MovieClip;
               _loc4_.icon_mc.gotoAndStop(_loc3_);
               _loc4_.title_txt.text = StatusHero.titles[_loc3_].toUpperCase();
               _loc4_.description_txt.text = StatusHero.descriptions[_loc3_];
               _loc4_.bar_mc.gotoAndStop(StatusHero.levelOf(_loc3_) + 1);
               if(Data.usedFreeUpgrade)
               {
                  if(StatusHero.levelOf(_loc3_) < StatusHero.maxLevel)
                  {
                     _loc5_ = StatusHero.priceOf(_loc3_,StatusHero.levelOf(_loc3_) + 1);
                     _loc4_.price_txt.text = Lib.cashStringOf(_loc5_);
                     _loc4_.gold_mc.visible = true;
                     if(Data.gold >= _loc5_)
                     {
                        _loc4_.buy_mc.gotoAndStop(1);
                        _loc4_.buy_mc._btn.addEventListener(MouseEvent.CLICK,this.onClickBuyUpgrade,false,0,true);
                     }
                     else
                     {
                        _loc4_.buy_mc.gotoAndStop(2);
                     }
                  }
                  else
                  {
                     _loc4_.gold_mc.visible = false;
                     _loc4_.price_txt.text = "";
                     _loc4_.buy_mc.gotoAndStop(3);
                  }
               }
               else
               {
                  _loc4_.gold_mc.visible = false;
                  _loc4_.price_txt.text = "";
                  _loc4_.buy_mc.gotoAndStop(4);
                  _loc4_.buy_mc._btn.addEventListener(MouseEvent.CLICK,this.onClickBuyUpgrade,false,0,true);
               }
               _loc3_++;
            }
            this.window_mc.data_mc.name_txt.text = "DAVION SHIELDHEART";
            this.window_mc.data_mc.icon_mc.gotoAndStop(1);
            this.window_mc.data_mc.health_txt.text = String(StatusHero.currentValueOf(1));
            this.window_mc.data_mc.damage_txt.text = StatusHero.currentValueOf(2,0) + "-" + StatusHero.currentValueOf(2,1);
            this.window_mc.data_mc.block_txt.text = StatusHero.currentValueOf(3) + "%";
            this.window_mc.data_mc.speed_txt.text = String(StatusHero.currentValueOf(4));
            this.window_mc.icon_mc.gotoAndStop(1);
            if(!param2)
            {
               this.window_mc.icon_mc._mc.head_mc.gotoAndStop("level" + StatusHero.levelOf(StatusHero.HEALTH));
               this.window_mc.icon_mc._mc.body_mc.gotoAndStop("level" + StatusHero.levelOf(StatusHero.HEALTH));
               this.window_mc.icon_mc._mc.rightshoulder_mc.gotoAndStop("level" + StatusHero.levelOf(StatusHero.HEALTH));
               this.window_mc.icon_mc._mc.rightarm_mc.gotoAndStop("level" + StatusHero.levelOf(StatusHero.HEALTH));
               this.window_mc.icon_mc._mc.sword_mc.gotoAndStop("level" + StatusHero.levelOf(StatusHero.DAMAGE));
               this.window_mc.icon_mc._mc.shield_mc.gotoAndStop("level" + StatusHero.levelOf(StatusHero.BLOCK));
               this.window_mc.icon_mc._mc.righthip_mc.gotoAndStop("level" + StatusHero.levelOf(StatusHero.SPEED));
               this.window_mc.icon_mc._mc.lefthip_mc.gotoAndStop("level" + StatusHero.levelOf(StatusHero.SPEED));
               this.window_mc.icon_mc._mc.rightknee_mc.gotoAndStop("level" + StatusHero.levelOf(StatusHero.SPEED));
               this.window_mc.icon_mc._mc.leftknee_mc.gotoAndStop("level" + StatusHero.levelOf(StatusHero.SPEED));
               this.window_mc.icon_mc._mc.rightfoot_mc.gotoAndStop("level" + StatusHero.levelOf(StatusHero.SPEED));
               this.window_mc.icon_mc._mc.leftfoot_mc.gotoAndStop("level" + StatusHero.levelOf(StatusHero.SPEED));
            }
         }
         else
         {
            _loc3_ = 1;
            while(_loc3_ <= 4)
            {
               _loc4_ = this.window_mc.getChildByName("upg" + _loc3_ + "_mc") as MovieClip;
               _loc4_.icon_mc.gotoAndStop(param1 * 4 + _loc3_);
               _loc4_.title_txt.text = (StatusNpc.titles[param1][_loc3_] as String).toUpperCase();
               _loc4_.description_txt.text = StatusNpc.descriptions[param1][_loc3_];
               _loc4_.bar_mc.gotoAndStop(StatusNpc.levelOf(param1,_loc3_) + 1);
               if(Data.usedFreeUpgrade)
               {
                  if(!StatusNpc.isMax(param1,_loc3_))
                  {
                     _loc5_ = StatusNpc.priceOf(param1,_loc3_,StatusNpc.levelOf(param1,_loc3_) + 1);
                     _loc4_.price_txt.text = Lib.cashStringOf(_loc5_);
                     _loc4_.gold_mc.visible = true;
                     if(Data.gold >= _loc5_)
                     {
                        _loc4_.buy_mc.gotoAndStop(1);
                        _loc4_.buy_mc._btn.addEventListener(MouseEvent.CLICK,this.onClickBuyUpgrade,false,0,true);
                     }
                     else
                     {
                        _loc4_.buy_mc.gotoAndStop(2);
                     }
                  }
                  else
                  {
                     _loc4_.gold_mc.visible = false;
                     _loc4_.price_txt.text = "";
                     _loc4_.buy_mc.gotoAndStop(3);
                  }
               }
               else
               {
                  _loc4_.gold_mc.visible = false;
                  _loc4_.price_txt.text = "";
                  _loc4_.buy_mc.gotoAndStop(4);
                  _loc4_.buy_mc._btn.addEventListener(MouseEvent.CLICK,this.onClickBuyUpgrade,false,0,true);
               }
               _loc3_++;
            }
            this.window_mc.data_mc.name_txt.text = StatusNpc.names[param1].toUpperCase();
            this.window_mc.data_mc.icon_mc.gotoAndStop(param1 + 1);
            this.window_mc.data_mc.health_txt.text = String(StatusNpc.currentValueOf(param1,1));
            this.window_mc.data_mc.damage_txt.text = StatusNpc.currentValueOf(param1,2,0) + "-" + StatusNpc.currentValueOf(param1,2,1);
            this.window_mc.data_mc.block_txt.text = StatusNpc.currentValueOf(param1,3) + "%";
            this.window_mc.data_mc.speed_txt.text = String(StatusNpc.currentValueOf(param1,4));
            if(StatusNpc.levelOf(param1,1) < 2)
            {
               _loc6_ = 1;
            }
            else if(StatusNpc.levelOf(param1,1) < 5)
            {
               _loc6_ = 2;
            }
            else
            {
               _loc6_ = 3;
            }
            this.window_mc.icon_mc.gotoAndStop(param1 + 1);
            if(!param2)
            {
               this.window_mc.icon_mc._mc.gotoAndStop("level" + _loc6_);
            }
         }
         TweenLite.to(this.window_mc.tab_mc.border_mc,0.3,{
            "x":16 + param1 * 51.35,
            "ease":Back.easeOut
         });
         if(!Data.introFreeUpgrade)
         {
            this.introfreeupgrade_mc.visible = true;
            Data.introFreeUpgrade = true;
            TweenLite.delayedCall(0.3,addEventListener,[MouseEvent.CLICK,this.onClick,false,0,true]);
         }
         if(!Data.introTabNpc && Boolean(Data.introNpc[1]))
         {
            this.introtabnpc_mc.visible = true;
            Data.introTabNpc = true;
            TweenLite.delayedCall(0.3,addEventListener,[MouseEvent.CLICK,this.onClick,false,0,true]);
         }
      }
      
      private function onClickBuyUpgrade(param1:MouseEvent) : void
      {
         var _loc5_:int = 0;
         var _loc2_:MovieClip = param1.currentTarget.parent.parent as MovieClip;
         var _loc3_:int = int(_loc2_.name.substr(3,1));
         var _loc4_:int = Data.gold;
         if(this.curUpgradeType == 0)
         {
            if(_loc3_ == StatusHero.HEALTH)
            {
               this.window_mc.icon_mc._mc.head_mc.gotoAndPlay("level" + StatusHero.levelOf(StatusHero.HEALTH));
               this.window_mc.icon_mc._mc.body_mc.gotoAndPlay("level" + StatusHero.levelOf(StatusHero.HEALTH));
               this.window_mc.icon_mc._mc.rightshoulder_mc.gotoAndPlay("level" + StatusHero.levelOf(StatusHero.HEALTH));
               this.window_mc.icon_mc._mc.rightarm_mc.gotoAndPlay("level" + StatusHero.levelOf(StatusHero.HEALTH));
            }
            if(_loc3_ == StatusHero.DAMAGE)
            {
               this.window_mc.icon_mc._mc.sword_mc.gotoAndPlay("level" + StatusHero.levelOf(StatusHero.DAMAGE));
               if(StatusHero.levelOf(StatusHero.DAMAGE) == 0)
               {
                  this.showIntroSkill(1);
               }
               else if(StatusHero.levelOf(StatusHero.DAMAGE) == 2)
               {
                  this.showIntroSkill(2);
               }
            }
            if(_loc3_ == StatusHero.BLOCK)
            {
               this.window_mc.icon_mc._mc.shield_mc.gotoAndPlay("level" + StatusHero.levelOf(StatusHero.BLOCK));
            }
            if(_loc3_ == StatusHero.SPEED)
            {
               this.window_mc.icon_mc._mc.righthip_mc.gotoAndPlay("level" + StatusHero.levelOf(StatusHero.SPEED));
               this.window_mc.icon_mc._mc.lefthip_mc.gotoAndPlay("level" + StatusHero.levelOf(StatusHero.SPEED));
               this.window_mc.icon_mc._mc.rightknee_mc.gotoAndPlay("level" + StatusHero.levelOf(StatusHero.SPEED));
               this.window_mc.icon_mc._mc.leftknee_mc.gotoAndPlay("level" + StatusHero.levelOf(StatusHero.SPEED));
               this.window_mc.icon_mc._mc.rightfoot_mc.gotoAndPlay("level" + StatusHero.levelOf(StatusHero.SPEED));
               this.window_mc.icon_mc._mc.leftfoot_mc.gotoAndPlay("level" + StatusHero.levelOf(StatusHero.SPEED));
            }
            StatusHero.upgrade(_loc3_);
            if(Data.usedFreeUpgrade)
            {
               Data.gold -= StatusHero.priceOf(_loc3_,StatusHero.levelOf(_loc3_));
            }
            else
            {
               Data.usedFreeUpgrade = true;
            }
            Data.save();
         }
         else
         {
            if(_loc3_ == StatusNpc.STATUS)
            {
               _loc5_ = 0;
               if(StatusNpc.levelOf(this.curUpgradeType,StatusNpc.STATUS) == 1)
               {
                  _loc5_ = 1;
               }
               else if(StatusNpc.levelOf(this.curUpgradeType,StatusNpc.STATUS) == 4)
               {
                  _loc5_ = 2;
               }
               if(_loc5_ != 0)
               {
                  this.window_mc.icon_mc._mc.gotoAndPlay("level" + _loc5_);
               }
            }
            StatusNpc.upgrade(this.curUpgradeType,_loc3_);
            if(Data.usedFreeUpgrade)
            {
               Data.gold -= StatusNpc.priceOf(this.curUpgradeType,_loc3_,StatusNpc.levelOf(this.curUpgradeType,_loc3_));
            }
            else
            {
               Data.usedFreeUpgrade = true;
            }
            Data.save();
         }
         this.numberCounter.start(this.window_mc.gold_mc._txt,_loc4_,Data.gold,0.5);
         this.showUpgrade(this.curUpgradeType,true);
         this.excupgrades_mc.visible = this.upgradeAvailable();
         Audio.playSfx(SfxBuy);
      }
      
      private function onClickUpgradeTab(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget.parent as MovieClip;
         var _loc3_:int = int(_loc2_.name.substr(4,1));
         this.showUpgrade(_loc3_);
         Audio.playSfx(SfxClick);
      }
      
      private function upgradeAvailable() : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:Boolean = false;
         if(!Data.usedFreeUpgrade)
         {
            _loc1_ = true;
         }
         _loc3_ = 1;
         while(_loc3_ <= 4)
         {
            if(!StatusHero.isMax(_loc3_))
            {
               _loc2_ = StatusHero.priceOf(_loc3_,StatusHero.levelOf(_loc3_) + 1);
               if(Data.gold >= _loc2_)
               {
                  _loc1_ = true;
               }
            }
            _loc3_++;
         }
         _loc3_ = 1;
         while(_loc3_ <= 3)
         {
            if(Data.introNpc[_loc3_])
            {
               _loc4_ = 1;
               while(_loc4_ <= 4)
               {
                  if(!StatusNpc.isMax(_loc3_,_loc4_))
                  {
                     _loc2_ = StatusNpc.priceOf(_loc3_,_loc4_,StatusNpc.levelOf(_loc3_,_loc4_) + 1);
                     if(Data.gold >= _loc2_)
                     {
                        _loc1_ = true;
                     }
                  }
                  _loc4_++;
               }
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      private function achievementAvailable() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:Boolean = false;
         _loc2_ = 1;
         while(_loc2_ <= Achievement.QTY)
         {
            if(Boolean(Achievement.unlocked[_loc2_]) && !Achievement.claimed[_loc2_])
            {
               _loc1_ = true;
               break;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      private function showIntroSkill(param1:int) : void
      {
         this.introskill_mc.visible = true;
         this.introskill_mc.gotoAndPlay("show");
         this.introskill_mc._mc.gotoAndStop(param1);
         this.introskill_mc._mc.ok_btn.addEventListener(MouseEvent.CLICK,this.closeIntroSkill,false,0,true);
         Audio.playSfx(SfxNewSkill);
      }
      
      private function closeIntroSkill(param1:MouseEvent) : void
      {
         this.introskill_mc._mc.ok_btn.removeEventListener(MouseEvent.CLICK,this.closeIntroSkill);
         this.introskill_mc.gotoAndPlay("hide");
         Audio.playSfx(SfxClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(this.curPage == PAGE_NAVIGATION && this.window_mc.currentFrame == PAGE_UPGRADES)
         {
            this.introfreeupgrade_mc.visible = false;
            this.introtabnpc_mc.visible = false;
            removeEventListener(MouseEvent.CLICK,this.onClick);
         }
      }
      
      private function showAchievement(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc4_:int = 0;
         this.curAchievementPage = param1;
         this.window_mc.nunlocked_mc._txt.text = Achievement.numberUnlocked + " / " + Achievement.QTY;
         _loc2_ = 1;
         while(_loc2_ <= 5)
         {
            _loc3_ = this.window_mc.getChildByName("page" + _loc2_ + "_mc") as MovieClip;
            if(_loc2_ != param1)
            {
               _loc3_.gotoAndStop(1);
               _loc3_._btn.addEventListener(MouseEvent.CLICK,this.onClickAchievementPage,false,0,true);
            }
            else
            {
               _loc3_.gotoAndStop(2);
            }
            _loc3_ = this.window_mc.getChildByName("notif" + _loc2_ + "_mc") as MovieClip;
            _loc3_.mouseEnabled = false;
            _loc3_.visible = this.claimAvailable(_loc2_);
            _loc2_++;
         }
         _loc2_ = 1;
         while(_loc2_ <= 8)
         {
            _loc3_ = this.window_mc.getChildByName("ach" + _loc2_ + "_mc") as MovieClip;
            _loc4_ = (param1 - 1) * 8 + _loc2_;
            if(Achievement.unlocked[_loc4_])
            {
               _loc3_.gotoAndStop(_loc4_);
               if(Achievement.claimed[_loc4_])
               {
                  _loc3_.claim_mc.gotoAndStop(2);
                  _loc3_.claim_mc.checklist_mc.gotoAndStop(15);
               }
               else
               {
                  _loc3_.claim_mc.gotoAndStop(1);
                  _loc3_.claim_mc._btn.addEventListener(MouseEvent.CLICK,this.onClickClaim,false,0,true);
               }
            }
            else
            {
               _loc3_.gotoAndStop(_loc4_ + Achievement.QTY);
            }
            _loc3_.title_txt.text = Achievement.titles[_loc4_].toUpperCase();
            _loc3_.description_txt.text = Achievement.descriptions[_loc4_];
            _loc3_.reward_txt.text = Lib.cashStringOf(Achievement.rewards[_loc4_]);
            _loc2_++;
         }
      }
      
      private function onClickAchievementPage(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget.parent as MovieClip;
         var _loc3_:int = int(_loc2_.name.substr(4,1));
         this.showAchievement(_loc3_);
         Audio.playSfx(SfxClick);
      }
      
      private function onClickClaim(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget.parent.parent as MovieClip;
         (param1.currentTarget.parent as MovieClip).gotoAndStop(2);
         Achievement.claim(_loc2_.currentFrame);
         this.excachievements_mc.visible = this.achievementAvailable();
         _loc2_ = this.window_mc.getChildByName("notif" + this.curAchievementPage + "_mc") as MovieClip;
         _loc2_.visible = this.claimAvailable(this.curAchievementPage);
         Audio.playSfx(SfxBuy);
      }
      
      private function claimAvailable(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:int = 1;
         while(_loc3_ <= 8)
         {
            _loc2_ = (param1 - 1) * 8 + _loc3_;
            if(Boolean(Achievement.unlocked[_loc2_]) && !Achievement.claimed[_loc2_])
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      private function showCompendium(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc4_:int = 0;
         this.curCompendiumPage = param1;
         _loc2_ = 1;
         while(_loc2_ <= 2)
         {
            _loc3_ = this.window_mc.getChildByName("page" + _loc2_ + "_mc") as MovieClip;
            if(_loc2_ != param1)
            {
               _loc3_.gotoAndStop(1);
               _loc3_._btn.addEventListener(MouseEvent.CLICK,this.onClickCompendiumPage,false,0,true);
            }
            else
            {
               _loc3_.gotoAndStop(2);
            }
            _loc2_++;
         }
         _loc2_ = 1;
         while(_loc2_ <= 12)
         {
            _loc3_ = this.window_mc.getChildByName("pic" + _loc2_ + "_mc") as MovieClip;
            _loc4_ = (param1 - 1) * 12 + _loc2_;
            if(_loc4_ <= Enemy.VARIANT)
            {
               _loc3_.visible = true;
               if(Data.introEnemies[_loc4_])
               {
                  _loc3_.icon_mc.gotoAndStop(_loc4_);
                  if(_loc4_ == this.selectedCompendiumPic)
                  {
                     _loc3_.border_mc.gotoAndStop(3);
                  }
                  else
                  {
                     _loc3_.border_mc.gotoAndStop(1);
                  }
                  _loc3_.buttonMode = true;
                  _loc3_.addEventListener(MouseEvent.CLICK,this.onClickCompendiumPic,false,0,true);
                  _loc3_.addEventListener(MouseEvent.MOUSE_OVER,this.onOverCompendiumPic,false,0,true);
                  _loc3_.addEventListener(MouseEvent.MOUSE_OUT,this.onOutCompendiumPic,false,0,true);
               }
               else
               {
                  _loc3_.icon_mc.gotoAndStop(_loc3_.icon_mc.totalFrames);
                  _loc3_.border_mc.gotoAndStop(1);
                  _loc3_.buttonMode = false;
                  _loc3_.removeEventListener(MouseEvent.CLICK,this.onClickCompendiumPic);
                  _loc3_.removeEventListener(MouseEvent.MOUSE_OVER,this.onOverCompendiumPic);
                  _loc3_.removeEventListener(MouseEvent.MOUSE_OUT,this.onOutCompendiumPic);
               }
            }
            else
            {
               _loc3_.visible = false;
            }
            _loc2_++;
         }
      }
      
      private function onClickCompendiumPage(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget.parent as MovieClip;
         var _loc3_:int = int(_loc2_.name.substr(4,1));
         this.showCompendium(_loc3_);
         Audio.playSfx(SfxClick);
      }
      
      private function onOverCompendiumPic(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.border_mc.currentFrame != 3)
         {
            _loc2_.border_mc.gotoAndStop(2);
         }
      }
      
      private function onOutCompendiumPic(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.border_mc.currentFrame != 3)
         {
            _loc2_.border_mc.gotoAndStop(1);
         }
      }
      
      private function onClickCompendiumPic(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:MovieClip = param1.currentTarget as MovieClip;
         var _loc4_:int = int(_loc3_.name.substring(3,_loc3_.name.indexOf("_mc")));
         _loc4_ = (this.curCompendiumPage - 1) * 12 + _loc4_;
         if(Data.introEnemies[_loc4_])
         {
            _loc2_ = 1;
            while(_loc2_ <= 12)
            {
               _loc3_ = this.window_mc.getChildByName("pic" + _loc2_ + "_mc") as MovieClip;
               _loc3_.border_mc.gotoAndStop(1);
               _loc2_++;
            }
            _loc3_ = param1.currentTarget as MovieClip;
            _loc3_.border_mc.gotoAndStop(3);
            this.showCompendiumPic(_loc4_);
         }
         Audio.playSfx(SfxClick);
      }
      
      private function showCompendiumPic(param1:int) : void
      {
         this.selectedCompendiumPic = param1;
         this.window_mc.bigpic_mc._mc.gotoAndStop(param1);
         this.window_mc.name_txt.text = Enemy.names[param1].toUpperCase();
         this.window_mc.description_txt.text = Enemy.descriptions[param1];
         this.window_mc.health_txt.text = String(Enemy.hpVal[param1]);
         this.window_mc.damage_txt.text = String(Enemy.damageVal[param1]);
         this.window_mc.speed_txt.text = String(Enemy.speedVal[param1]);
         this.window_mc.gold_txt.text = Lib.cashStringOf(Enemy.goldVal[param1]);
         this.window_mc.ability_txt.text = Enemy.abilities[param1];
      }
      
      private function onClickLink(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         switch(_loc2_.name.substring(0,_loc2_.name.indexOf("_mc")))
         {
            case "fbfacebook":
               _loc3_ = "http://www.facebook.com/FirebeastStudio";
               if(!Data.likedFbFacebook)
               {
                  Data.gold += 2500;
                  Data.likedFbFacebook = true;
               }
               break;
            case "fbtwitter":
               _loc3_ = "http://www.twitter.com/FirebeastStudio";
               if(!Data.followedFbTwitter)
               {
                  Data.gold += 2000;
                  Data.followedFbTwitter = true;
               }
               break;
            case "spfacebook":
               _loc3_ = "https://www.facebook.com/swartag";
               if(!Data.likedSpFacebook)
               {
                  Data.gold += 2000;
                  Data.likedSpFacebook = true;
               }
               break;
            case "sptwitter":
               _loc3_ = "https://twitter.com/swartag";
               if(!Data.followedSpTwitter)
               {
                  Data.gold += 2000;
                  Data.followedSpTwitter = true;
               }
               break;
            case "spweb":
               _loc3_ = "http://www.swartag.com/?ref=mighty-knight&area=more-gold";
               if(!Data.visitedSpWeb)
               {
                  Data.gold += 2000;
                  Data.visitedSpWeb = true;
               }
         }
         Data.save();
         navigateToURL(new URLRequest(_loc3_),"_blank");
         _loc2_.checklist_mc.visible = true;
         Audio.playSfx(SfxClick);
      }
   }
}

