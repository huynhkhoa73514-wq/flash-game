package
{
   import adobe.utils.*;
   import firebeast.Audio;
   import firebeast.EventList;
   import flash.accessibility.*;
   import flash.desktop.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.filters.*;
   import flash.geom.*;
   import flash.globalization.*;
   import flash.media.*;
   import flash.net.*;
   import flash.net.drm.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.sampler.*;
   import flash.sensors.*;
   import flash.system.*;
   import flash.text.*;
   import flash.text.engine.*;
   import flash.text.ime.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol5915")]
   public dynamic class Ending extends MovieClip
   {
      
      public var tips_mc:MovieClip;
      
      public var check_btn:SimpleButton;
      
      public function Ending()
      {
         super();
         addFrameScript(190,this.frame191,321,this.frame322);
      }
      
      public function closeTips(param1:MouseEvent = null) : *
      {
         stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.keyClose);
         gotoAndPlay(currentFrame + 1);
         Audio.playSfx(SfxClick);
      }
      
      public function openLink(param1:MouseEvent) : *
      {
         navigateToURL(new URLRequest("http://www.swartag.com/?redirect=sentry-knight-cr&ref=mighty-knight"),"_blank");
      }
      
      public function keyClose(param1:KeyboardEvent) : *
      {
         if(param1.keyCode == Keyboard.SPACE)
         {
            this.closeTips();
         }
      }
      
      internal function frame191() : *
      {
         stop();
         this.tips_mc._mc.ok_btn.addEventListener(MouseEvent.CLICK,this.closeTips,false,0,true);
         this.tips_mc._mc.gif_btn.addEventListener(MouseEvent.CLICK,this.openLink,false,0,true);
         stage.addEventListener(KeyboardEvent.KEY_DOWN,this.keyClose,false,0,true);
      }
      
      internal function frame322() : *
      {
         stop();
         dispatchEvent(new Event(EventList.COMPLETE));
      }
   }
}

