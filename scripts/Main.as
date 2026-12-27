package
{
   import com.newgrounds.API;
   import firebeast.Audio;
   import firebeast.Cheat;
   import firebeast.CustomContextMenu;
   import firebeast.Data;
   import firebeast.EventList;
   import firebeast.Lib;
   import firebeast.MessageBox;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.ProgressEvent;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.system.Security;
   import flash.ui.Keyboard;
   
   [SWF(width="700",height="400",backgroundColor="#ffffff",frameRate="30")]
   public class Main extends MovieClip
   {
      
      private static var stage:Stage;
      
      private static var container:Sprite;
      
      public static var game:Game;
      
      private static var ui:UI;
      
      public static var pauseUI:PauseUI;
      
      public static var htp:Htp;
      
      public static var opening:Opening;
      
      public static var ending:Ending;
      
      public static var introBasic:IntroBasic;
      
      public static var introRune:IntroRune;
      
      public static var introNpc:IntroNpc;
      
      public static var introGhost:IntroGhost;
      
      public static var introCamera:IntroCamera;
      
      private static var transition:Transition;
      
      private static var ntAchievement:NtAchievement;
      
      public static const FRAME_RATE:int = 30;
      
      public var sponsor_mc:MovieClip;
      
      public var firebeast_mc:MovieClip;
      
      public var preloader_mc:MovieClip;
      
      public function Main()
      {
         super();
         if(stage)
         {
            this.initPreloader();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,this.initPreloader);
         }
      }
      
      public static function openDeveloperLink(param1:Event = null) : void
      {
         navigateToURL(new URLRequest("http://www.firebeaststudio.com"),"_blank");
      }
      
      public static function openSponsorLinkLoading(param1:Event = null) : void
      {
         navigateToURL(new URLRequest("http://www.swartag.com/?ref=mighty-knight&area=logo-loading"),"_blank");
      }
      
      public static function openSponsorLinkMain(param1:Event = null) : void
      {
         navigateToURL(new URLRequest("http://www.swartag.com/?ref=mighty-knight&area=logo-main"),"_blank");
      }
      
      public static function openSponsorLinkGame(param1:Event = null) : void
      {
         navigateToURL(new URLRequest("http://www.swartag.com/?ref=mighty-knight&area=logo-game"),"_blank");
      }
      
      public static function openSponsorLinkMoreGold(param1:Event = null) : void
      {
         navigateToURL(new URLRequest("http://www.swartag.com/?ref=mighty-knight&area=more-gold"),"_blank");
      }
      
      public static function openSponsorLinkPause(param1:Event = null) : void
      {
         navigateToURL(new URLRequest("http://www.swartag.com/?ref=mighty-knight&area=logo-pause"),"_blank");
      }
      
      public static function openSponsorLinkPausePlayMore(param1:Event = null) : void
      {
         navigateToURL(new URLRequest("http://www.swartag.com/?ref=mighty-knight&area=play-more-pause"),"_blank");
      }
      
      public static function openSponsorLinkWin(param1:Event = null) : void
      {
         navigateToURL(new URLRequest("http://www.swartag.com/?ref=mighty-knight&area=logo-win"),"_blank");
      }
      
      public static function openSponsorLinkWinPlayMore(param1:Event = null) : void
      {
         navigateToURL(new URLRequest("http://www.swartag.com/?ref=mighty-knight&area=play-more-win"),"_blank");
      }
      
      public static function openSponsorLinkDefeat(param1:Event = null) : void
      {
         navigateToURL(new URLRequest("http://www.swartag.com/?ref=mighty-knight&area=logo-defeat"),"_blank");
      }
      
      public static function openSponsorLinkDefeatPlayMore(param1:Event = null) : void
      {
         navigateToURL(new URLRequest("http://www.swartag.com/?ref=mighty-knight&area=play-more-defeat"),"_blank");
      }
      
      public static function openSponsorLinkIntro(param1:Event = null) : void
      {
         navigateToURL(new URLRequest("http://www.swartag.com/?ref=mighty-knight&area=intro"),"_blank");
      }
      
      public static function openSponsorLinkEnding(param1:Event = null) : void
      {
         navigateToURL(new URLRequest("http://www.swartag.com/?ref=mighty-knight&area=finish"),"_blank");
      }
      
      public static function openSponsorJoinUs(param1:Event = null) : void
      {
         navigateToURL(new URLRequest("https://www.facebook.com/swartag"),"_blank");
      }
      
      public static function openSponsorWalkthrough(param1:Event = null) : void
      {
         navigateToURL(new URLRequest("http://www.swartag.com/?redirect=mighty-knight-walkthrough"),"_blank");
      }
      
      private static function init(param1:Event = null) : void
      {
         stage.addEventListener(Event.DEACTIVATE,deactiveHandler);
         MessageBox.init(stage);
         Cheat.init(stage);
         container = new Sprite();
         stage.addChild(container);
         container.tabEnabled = false;
         container.tabChildren = false;
         container.focusRect = false;
         CustomContextMenu.init(container);
         initUI(UI.PAGE_TITLE);
      }
      
      private static function deactiveHandler(param1:Event) : void
      {
         if(!Game.running || MessageBox.isActive())
         {
            return;
         }
         if(!Game.paused && pauseUI == null && !Game.preVictory)
         {
            initPauseUI();
            game.pause();
         }
      }
      
      private static function initUI(param1:int) : void
      {
         ui = new UI();
         container.addChild(ui);
         ui.navigate(param1);
      }
      
      public static function destroyUI() : void
      {
         ui.destroy();
         container.removeChild(ui);
         ui = null;
      }
      
      public static function initGame() : void
      {
         LevelDesign.init(ui.selectedStage,ui.isQuest);
         game = new Game();
         container.addChild(game);
         game.init();
         stage.addEventListener(KeyboardEvent.KEY_DOWN,keyDown,false,0,true);
      }
      
      private static function destroyGame() : void
      {
         stage.removeEventListener(KeyboardEvent.KEY_DOWN,keyDown);
         game.destroy();
         container.removeChild(game);
         game = null;
      }
      
      private static function keyDown(param1:KeyboardEvent) : void
      {
         if(!Game.running || MessageBox.isActive())
         {
            return;
         }
         if(param1.keyCode == Keyboard.P)
         {
            if(!Game.paused && pauseUI == null && !Game.preVictory)
            {
               initPauseUI();
               game.pause();
            }
            else if(Game.paused && pauseUI != null)
            {
               closePauseUI();
               game.resume();
            }
         }
      }
      
      public static function initPauseUI() : void
      {
         pauseUI = new PauseUI();
         container.addChild(pauseUI);
         pauseUI._mc.resume_btn.addEventListener(MouseEvent.CLICK,onClickPauseUI,false,0,true);
         pauseUI._mc.quit_btn.addEventListener(MouseEvent.CLICK,onClickPauseUI,false,0,true);
         pauseUI._mc.restart_btn.addEventListener(MouseEvent.CLICK,onClickPauseUI,false,0,true);
         pauseUI._mc.walkthrough_btn.addEventListener(MouseEvent.CLICK,onClickPauseUI,false,0,true);
         pauseUI._mc.moregames_btn.addEventListener(MouseEvent.CLICK,onClickPauseUI,false,0,true);
         pauseUI.sponsor_btn.addEventListener(MouseEvent.CLICK,openSponsorLinkPause,false,0,true);
         pauseUI.walkthrough_btn.addEventListener(MouseEvent.CLICK,openSponsorWalkthrough,false,0,true);
         pauseUI.joinus_btn.addEventListener(MouseEvent.CLICK,openSponsorJoinUs,false,0,true);
         pauseUI.addEventListener(EventList.COMPLETE,destroyPauseUI,false,0,true);
         pauseUI._mc.introquality_mc.visible = false;
         if(!Data.introQuality)
         {
            Data.introQuality = true;
            pauseUI._mc.introquality_mc.visible = true;
            pauseUI.addEventListener(MouseEvent.CLICK,onClick,false,0,true);
            Data.save();
         }
      }
      
      private static function destroyPauseUI(param1:Event) : void
      {
         pauseUI.removeEventListener(EventList.COMPLETE,destroyPauseUI);
         container.removeChild(pauseUI);
         pauseUI = null;
      }
      
      public static function closePauseUI() : void
      {
         pauseUI.gotoAndPlay("hide");
         pauseUI._mc.resume_btn.removeEventListener(MouseEvent.CLICK,onClickPauseUI);
         pauseUI._mc.quit_btn.removeEventListener(MouseEvent.CLICK,onClickPauseUI);
         pauseUI._mc.restart_btn.removeEventListener(MouseEvent.CLICK,onClickPauseUI);
      }
      
      private static function onClickPauseUI(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name.substring(0,_loc2_.name.indexOf("_btn")))
         {
            case "resume":
               closePauseUI();
               game.resume();
               break;
            case "quit":
               MessageBox.show("ARE THEY TOO STRONG FOR YOU?\nSURE YOU WANT TO QUIT?",MessageBox.YES_NO);
               MessageBox.addCallback(MessageBox.BUTTON_YES,quitGame);
               break;
            case "restart":
               MessageBox.show("SURE YOU WANT TO RESTART?\nYOU WILL LOSE ALL CURRENT PROGRESS.",MessageBox.YES_NO);
               MessageBox.addCallback(MessageBox.BUTTON_YES,restartGame);
               break;
            case "walkthrough":
               openSponsorWalkthrough();
               break;
            case "moregames":
               openSponsorLinkPausePlayMore();
         }
         Audio.playSfx(SfxClick);
      }
      
      private static function onClick(param1:MouseEvent) : void
      {
         pauseUI.removeEventListener(MouseEvent.CLICK,onClick);
         pauseUI._mc.introquality_mc.visible = false;
      }
      
      public static function initHtp() : void
      {
         htp = new Htp();
         container.addChild(htp);
         htp._mc.gotoAndStop(1);
         htp._mc.ok_btn.addEventListener(MouseEvent.CLICK,closeHtp,false,0,true);
         htp.addEventListener(EventList.COMPLETE,destroyHtp,false,0,true);
         showHtp(1);
         Achievement.unlock(26);
      }
      
      private static function destroyHtp(param1:Event) : void
      {
         htp.removeEventListener(EventList.COMPLETE,destroyHtp);
         container.removeChild(htp);
         htp = null;
      }
      
      public static function closeHtp(param1:MouseEvent = null) : void
      {
         htp.gotoAndPlay("hide");
         htp._mc.ok_btn.removeEventListener(MouseEvent.CLICK,closeHtp);
         Audio.playSfx(SfxClick);
         game.resume();
      }
      
      private static function onClickHtpPage(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget.parent as MovieClip;
         var _loc3_:int = int(_loc2_.name.substr(4,1));
         showHtp(_loc3_);
         Audio.playSfx(SfxClick);
      }
      
      private static function showHtp(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:MovieClip = null;
         htp._mc.gotoAndStop(param1);
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            _loc3_ = htp._mc.getChildByName("page" + _loc2_ + "_mc") as MovieClip;
            if(_loc2_ != param1)
            {
               _loc3_.gotoAndStop(1);
               _loc3_._btn.addEventListener(MouseEvent.CLICK,onClickHtpPage,false,0,true);
            }
            else
            {
               _loc3_.gotoAndStop(2);
            }
            _loc2_++;
         }
      }
      
      public static function initIntroBasic() : void
      {
         introBasic = new IntroBasic();
         container.addChild(introBasic);
         introBasic._mc.gotoAndStop(1);
         introBasic._mc.skip_btn.addEventListener(MouseEvent.CLICK,closeIntroBasic,false,0,true);
         introBasic._mc.next_btn.addEventListener(MouseEvent.CLICK,nextIntroBasic,false,0,true);
         introBasic.addEventListener(EventList.COMPLETE,destroyIntroBasic,false,0,true);
      }
      
      private static function destroyIntroBasic(param1:Event) : void
      {
         introBasic.removeEventListener(EventList.COMPLETE,destroyIntroBasic);
         container.removeChild(introBasic);
         introBasic = null;
         game.start();
      }
      
      public static function closeIntroBasic(param1:MouseEvent) : void
      {
         introBasic.gotoAndPlay("hide");
         Audio.playSfx(SfxClick);
      }
      
      private static function nextIntroBasic(param1:MouseEvent) : void
      {
         introBasic._mc.nextFrame();
         if(introBasic._mc.currentFrame == introBasic._mc.totalFrames)
         {
            introBasic._mc.ok_btn.addEventListener(MouseEvent.CLICK,closeIntroBasic,false,0,true);
         }
         Audio.playSfx(SfxClick);
      }
      
      public static function initIntroRune() : void
      {
         introRune = new IntroRune();
         container.addChild(introRune);
         stage.addEventListener(KeyboardEvent.KEY_DOWN,keyCloseIntroRune,false,0,true);
         introRune._mc.ok_btn.addEventListener(MouseEvent.CLICK,closeIntroRune,false,0,true);
         introRune.addEventListener(EventList.COMPLETE,destroyIntroRune,false,0,true);
      }
      
      private static function destroyIntroRune(param1:Event) : void
      {
         introRune.removeEventListener(EventList.COMPLETE,destroyIntroRune);
         container.removeChild(introRune);
         introRune = null;
         game.initRuneShop();
      }
      
      public static function closeIntroRune(param1:MouseEvent = null) : void
      {
         introRune.gotoAndPlay("hide");
         stage.removeEventListener(KeyboardEvent.KEY_DOWN,keyCloseIntroRune);
         introRune._mc.ok_btn.removeEventListener(MouseEvent.CLICK,closeIntroRune);
         Audio.playSfx(SfxClick);
      }
      
      public static function keyCloseIntroRune(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == Keyboard.SPACE)
         {
            closeIntroRune();
         }
      }
      
      public static function initIntroNpc(param1:int) : void
      {
         introNpc = new IntroNpc();
         container.addChild(introNpc);
         introNpc._mc.gotoAndStop(param1);
         stage.addEventListener(KeyboardEvent.KEY_DOWN,keyCloseIntroNpc,false,0,true);
         introNpc._mc.ok_btn.addEventListener(MouseEvent.CLICK,closeIntroNpc,false,0,true);
         introNpc.addEventListener(EventList.COMPLETE,destroyIntroNpc,false,0,true);
         game.pause();
      }
      
      private static function destroyIntroNpc(param1:Event) : void
      {
         introNpc.removeEventListener(EventList.COMPLETE,destroyIntroNpc);
         container.removeChild(introNpc);
         introNpc = null;
      }
      
      public static function closeIntroNpc(param1:MouseEvent = null) : void
      {
         introNpc.gotoAndPlay("hide");
         stage.removeEventListener(KeyboardEvent.KEY_DOWN,keyCloseIntroNpc);
         introNpc._mc.ok_btn.removeEventListener(MouseEvent.CLICK,closeIntroNpc);
         Audio.playSfx(SfxClick);
         game.resume();
      }
      
      public static function keyCloseIntroNpc(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == Keyboard.SPACE)
         {
            closeIntroNpc();
         }
      }
      
      public static function initIntroGhost() : void
      {
         introGhost = new IntroGhost();
         container.addChild(introGhost);
         introGhost._mc.ok_btn.addEventListener(MouseEvent.CLICK,closeIntroGhost,false,0,true);
         stage.addEventListener(KeyboardEvent.KEY_DOWN,keyCloseIntroGhost,false,0,true);
         introGhost.addEventListener(EventList.COMPLETE,destroyIntroGhost,false,0,true);
         game.pause();
      }
      
      private static function destroyIntroGhost(param1:Event) : void
      {
         introGhost.removeEventListener(EventList.COMPLETE,destroyIntroGhost);
         container.removeChild(introGhost);
         introGhost = null;
      }
      
      public static function closeIntroGhost(param1:MouseEvent = null) : void
      {
         introGhost.gotoAndPlay("hide");
         stage.removeEventListener(KeyboardEvent.KEY_DOWN,keyCloseIntroGhost);
         introGhost._mc.ok_btn.removeEventListener(MouseEvent.CLICK,closeIntroGhost);
         Audio.playSfx(SfxClick);
         game.resume();
      }
      
      public static function keyCloseIntroGhost(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == Keyboard.SPACE)
         {
            closeIntroGhost();
         }
      }
      
      public static function initIntroCamera() : void
      {
         introCamera = new IntroCamera();
         container.addChild(introCamera);
         introCamera.ok_btn.addEventListener(MouseEvent.CLICK,closeIntroCamera,false,0,true);
         stage.addEventListener(KeyboardEvent.KEY_DOWN,keyCloseIntroCamera,false,0,true);
         game.pause();
      }
      
      public static function closeIntroCamera(param1:MouseEvent = null) : void
      {
         stage.removeEventListener(KeyboardEvent.KEY_DOWN,keyCloseIntroCamera);
         introCamera.ok_btn.removeEventListener(MouseEvent.CLICK,closeIntroCamera);
         container.removeChild(introCamera);
         introCamera = null;
         Audio.playSfx(SfxClick);
         game.resume();
      }
      
      public static function keyCloseIntroCamera(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == Keyboard.SPACE)
         {
            closeIntroCamera();
         }
      }
      
      public static function initOpening() : void
      {
         opening = new Opening();
         container.addChild(opening);
         opening.ok_btn.addEventListener(MouseEvent.CLICK,onClickOpening,false,0,true);
      }
      
      public static function destroyOpening() : void
      {
         opening.ok_btn.removeEventListener(MouseEvent.CLICK,onClickOpening);
         container.removeChild(opening);
         opening = null;
      }
      
      public static function onClickOpening(param1:MouseEvent) : void
      {
         Audio.fadeOut(Audio.BGM_TITLE,0.5);
         addTransition(openingToGame);
         Audio.playSfx(SfxClick);
      }
      
      public static function initEnding() : void
      {
         ending = new Ending();
         container.addChild(ending);
         ending.addEventListener(EventList.COMPLETE,onCompleteEnding,false,0,true);
         ending.check_btn.addEventListener(MouseEvent.CLICK,openSponsorLinkEnding,false,0,true);
      }
      
      public static function destroyEnding() : void
      {
         ending.removeEventListener(EventList.COMPLETE,onCompleteEnding);
         container.removeChild(ending);
         ending = null;
      }
      
      public static function onCompleteEnding(param1:Event) : void
      {
         ending.removeEventListener(EventList.COMPLETE,onCompleteEnding);
         addTransition(endingToMenu);
      }
      
      private static function quitGame() : void
      {
         closePauseUI();
         addTransition(gameToMenu);
      }
      
      public static function restartGame() : void
      {
         closePauseUI();
         addTransition(game.restart);
      }
      
      public static function addTransition(param1:Function, param2:Array = null) : void
      {
         transition = new Transition();
         stage.addChild(transition);
         transition.show(param1,param2);
         transition.addEventListener(EventList.COMPLETE,transitionComplete,false,0,true);
      }
      
      private static function transitionComplete(param1:Event) : void
      {
         transition.removeEventListener(EventList.COMPLETE,transitionComplete);
         stage.removeChild(transition);
         transition = null;
      }
      
      public static function onTransition() : Boolean
      {
         return transition != null;
      }
      
      public static function menuToGame() : void
      {
         initGame();
         destroyUI();
      }
      
      public static function gameToMenu() : void
      {
         destroyGame();
         initUI(UI.PAGE_STAGESELECT);
      }
      
      public static function openingToGame() : void
      {
         destroyOpening();
         initGame();
         destroyUI();
      }
      
      public static function endingToMenu() : void
      {
         destroyEnding();
         destroyGame();
         initUI(UI.PAGE_STAGESELECT);
      }
      
      public static function initNtAchievement(param1:int) : void
      {
         ntAchievement = new NtAchievement();
         container.addChild(ntAchievement);
         ntAchievement._mc.icon_mc.gotoAndStop(param1);
         ntAchievement._mc.title_txt.text = Achievement.titles[param1].toUpperCase();
         ntAchievement._mc.reward_txt.text = Lib.cashStringOf(Achievement.rewards[param1]);
         ntAchievement.addEventListener(EventList.COMPLETE,ntAchievementComplete,false,0,true);
         Audio.playSfx(SfxAchievement);
      }
      
      private static function ntAchievementComplete(param1:Event) : void
      {
         ntAchievement.removeEventListener(EventList.COMPLETE,ntAchievementComplete);
         container.removeChild(ntAchievement);
         ntAchievement = null;
      }
      
      private function initPreloader(param1:Event = null) : void
      {
         stage = this.stage;
         gotoAndStop("preloader");
         this.preloader_mc.firebeast_mc.buttonMode = true;
         this.preloader_mc.firebeast_mc.addEventListener(MouseEvent.CLICK,openDeveloperLink,false,0,true);
         this.preloader_mc.sponsor_mc.buttonMode = true;
         this.preloader_mc.sponsor_mc.addEventListener(MouseEvent.CLICK,openSponsorLinkLoading,false,0,true);
         this.loaderInfo.addEventListener(ProgressEvent.PROGRESS,this.onLoaderProgress,false,0,true);
         this.loaderInfo.addEventListener(Event.COMPLETE,this.onLoaderComplete,false,0,true);
         Security.allowDomain("*");
         API.connect(root,"36675:xAlyJgIe","BTfb2s7FzelUll3NcMjYTQh9aLfqi6dt");
      }
      
      private function onLoaderProgress(param1:ProgressEvent) : void
      {
         this.preloader_mc.byte_txt.text = int(this.loaderInfo.bytesLoaded / 1000) + "  / " + int(this.loaderInfo.bytesTotal / 1000) + " KB";
         this.preloader_mc.loadingbar_mc.mask_mc.x = this.loaderInfo.bytesLoaded / this.loaderInfo.bytesTotal * this.preloader_mc.loadingbar_mc.mask_mc.width;
      }
      
      private function onLoaderComplete(param1:Event) : void
      {
         var _loc2_:String = "newgrounds.com";
         var _loc3_:String = this.root.loaderInfo.url.split("/")[2];
         this.preloader_mc.gotoAndStop(2);
         this.preloader_mc.play_btn.addEventListener(MouseEvent.CLICK,this.playSponsorSplash,false,0,true);
      }
      
      private function playSponsorSplash(param1:Event = null) : void
      {
         this.preloader_mc.removeChild(this.preloader_mc.adBox);
         gotoAndStop("sponsor_splash");
         this.sponsor_mc.buttonMode = true;
         this.sponsor_mc.addEventListener(MouseEvent.CLICK,openSponsorLinkIntro,false,0,true);
         this.sponsor_mc.addFrameScript(this.sponsor_mc.totalFrames - 1,this.playFirebeastSplash);
      }
      
      private function playFirebeastSplash(param1:Event = null) : void
      {
         this.sponsor_mc.stop();
         gotoAndStop("firebeast_splash");
         this.firebeast_mc.buttonMode = true;
         this.firebeast_mc.addEventListener(MouseEvent.CLICK,openDeveloperLink,false,0,true);
         this.firebeast_mc.addFrameScript(this.firebeast_mc.totalFrames - 1,this.playGame);
      }
      
      private function playGame(param1:Event = null) : void
      {
         this.firebeast_mc.stop();
         gotoAndStop("game");
         init();
      }
   }
}

