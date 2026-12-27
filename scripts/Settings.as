package
{
   import firebeast.Audio;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.display.StageQuality;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol317")]
   public class Settings extends Sprite
   {
      
      public var medium_mc:MovieClip;
      
      public var low_mc:MovieClip;
      
      public var onsfx_mc:MovieClip;
      
      public var onbgm_mc:MovieClip;
      
      public var offbgm_mc:MovieClip;
      
      public var offsfx_mc:MovieClip;
      
      public var high_mc:MovieClip;
      
      public function Settings()
      {
         super();
         this.offbgm_mc.gotoAndStop(1);
         this.onbgm_mc.gotoAndStop(1);
         this.offbgm_mc.addEventListener(MouseEvent.CLICK,this.onClickSettings,false,0,true);
         this.onbgm_mc.addEventListener(MouseEvent.CLICK,this.onClickSettings,false,0,true);
         if(Audio.bgmIsMute)
         {
            this.offbgm_mc.gotoAndStop(2);
         }
         else
         {
            this.onbgm_mc.gotoAndStop(2);
         }
         this.offsfx_mc.gotoAndStop(1);
         this.onsfx_mc.gotoAndStop(1);
         this.offsfx_mc.addEventListener(MouseEvent.CLICK,this.onClickSettings,false,0,true);
         this.onsfx_mc.addEventListener(MouseEvent.CLICK,this.onClickSettings,false,0,true);
         if(Audio.sfxIsMute)
         {
            this.offsfx_mc.gotoAndStop(2);
         }
         else
         {
            this.onsfx_mc.gotoAndStop(2);
         }
         this.low_mc.gotoAndStop(1);
         this.medium_mc.gotoAndStop(1);
         this.high_mc.gotoAndStop(1);
         this.low_mc.addEventListener(MouseEvent.CLICK,this.onClickSettings,false,0,true);
         this.medium_mc.addEventListener(MouseEvent.CLICK,this.onClickSettings,false,0,true);
         this.high_mc.addEventListener(MouseEvent.CLICK,this.onClickSettings,false,0,true);
         addEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage,false,0,true);
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
         if(stage.quality == StageQuality.LOW.toUpperCase())
         {
            this.low_mc.gotoAndStop(2);
         }
         else if(stage.quality == StageQuality.MEDIUM.toUpperCase())
         {
            this.medium_mc.gotoAndStop(2);
         }
         else
         {
            this.high_mc.gotoAndStop(2);
         }
      }
      
      private function onClickSettings(param1:MouseEvent) : void
      {
         var _loc2_:String = param1.currentTarget.name;
         switch(_loc2_.substring(0,_loc2_.indexOf("_mc")))
         {
            case "offbgm":
               Audio.muteBgm();
               this.offbgm_mc.gotoAndStop(2);
               this.onbgm_mc.gotoAndStop(1);
               break;
            case "onbgm":
               Audio.unmuteBgm();
               this.onbgm_mc.gotoAndStop(2);
               this.offbgm_mc.gotoAndStop(1);
               break;
            case "offsfx":
               Audio.muteSfx();
               this.offsfx_mc.gotoAndStop(2);
               this.onsfx_mc.gotoAndStop(1);
               break;
            case "onsfx":
               Audio.unmuteSfx();
               this.onsfx_mc.gotoAndStop(2);
               this.offsfx_mc.gotoAndStop(1);
               break;
            case "low":
               stage.quality = StageQuality.LOW;
               this.low_mc.gotoAndStop(2);
               this.medium_mc.gotoAndStop(1);
               this.high_mc.gotoAndStop(1);
               break;
            case "medium":
               stage.quality = StageQuality.MEDIUM;
               this.medium_mc.gotoAndStop(2);
               this.low_mc.gotoAndStop(1);
               this.high_mc.gotoAndStop(1);
               break;
            case "high":
               stage.quality = StageQuality.HIGH;
               this.high_mc.gotoAndStop(2);
               this.low_mc.gotoAndStop(1);
               this.medium_mc.gotoAndStop(1);
         }
         Audio.playSfx(SfxClick);
      }
   }
}

