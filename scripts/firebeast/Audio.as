package firebeast
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundMixer;
   import flash.media.SoundTransform;
   
   public class Audio
   {
      
      private static var bgmClass:Class;
      
      private static var bgm:Sound;
      
      private static var bgmIdx:int;
      
      private static var sfxClass:Class;
      
      private static var sfx:Sound;
      
      private static var sfxIdx:int;
      
      private static var tmpBgmVol:Number;
      
      private static var tmpSfxVol:Number;
      
      private static var tmpVol:Number;
      
      private static var fadeInIdx:uint;
      
      private static var fadeInTime:Number;
      
      private static var fadeInVol:Number;
      
      private static var fadeOutIdx:uint;
      
      private static var fadeOutTime:Number;
      
      private static var fadeOutVol:Number;
      
      private static var fadeOutDestroy:Boolean;
      
      private static var _soundObjects:Vector.<MovieClip> = Vector.<MovieClip>([]);
      
      private static var bgmChannelVec:Vector.<SoundChannel> = Vector.<SoundChannel>([null,null,null,null,null,null,null,null,null]);
      
      private static var bgmTransform:SoundTransform = new SoundTransform();
      
      private static var sfxChannelVec:Vector.<SoundChannel> = Vector.<SoundChannel>([]);
      
      private static var sfxTransform:SoundTransform = new SoundTransform();
      
      private static const sfxMaxChannel:uint = 25;
      
      private static var isPause:Boolean = false;
      
      private static var bgmPausePosition:Vector.<Number> = Vector.<Number>([]);
      
      private static var bgmMute:Boolean = false;
      
      private static var sfxMute:Boolean = false;
      
      private static var soundMute:Boolean = false;
      
      private static var fadeInTimer:CustomTimer = new CustomTimer(10);
      
      private static var fadeOutTimer:CustomTimer = new CustomTimer(10);
      
      private static var soundTransform:SoundTransform = new SoundTransform();
      
      private static var fadeInTransform:SoundTransform = new SoundTransform();
      
      private static var fadeOutTransform:SoundTransform = new SoundTransform();
      
      public static const BGM_TITLE:int = 0;
      
      public static const BGM_GAMEPLAY:int = 0;
      
      public static const BGM_MENU:int = 7;
      
      public static const BGM_SUMMARY:int = 8;
      
      private static var bgmList:Vector.<Class> = Vector.<Class>([BgmTitle,BgmGameplay1,BgmGameplay2,BgmGameplay3,BgmGameplay4,BgmGameplay5,BgmGameplay6,BgmMenu,BgmSummary]);
      
      private static var loopTime:Vector.<uint> = Vector.<uint>([0,0,0,0,0,0,27145,0,0]);
      
      public function Audio()
      {
         super();
      }
      
      public static function playBgm(param1:uint, param2:Boolean = false, param3:Boolean = false) : *
      {
         var _loc5_:SoundChannel = null;
         var _loc6_:SoundTransform = null;
         bgmClass = bgmList[param1];
         bgm = new bgmClass();
         var _loc4_:int = param2 && loopTime[param1] == 0 ? int.MAX_VALUE : 0;
         if(param3)
         {
            _loc6_ = new SoundTransform();
            _loc6_.volume = 0;
            _loc5_ = bgm.play(0,_loc4_,_loc6_);
         }
         else
         {
            _loc5_ = bgm.play(0,_loc4_,bgmTransform);
         }
         bgmChannelVec[param1] = _loc5_;
         if(!bgmChannelVec[param1])
         {
            return;
         }
         if(param2)
         {
            if(loopTime[param1] != 0)
            {
               _loc5_.addEventListener(Event.SOUND_COMPLETE,_loopBgm,false,0,true);
            }
         }
         else
         {
            _loc5_.addEventListener(Event.SOUND_COMPLETE,_onBgmComplete,false,0,true);
         }
      }
      
      private static function _loopBgm(param1:Event) : void
      {
         var _loc2_:SoundChannel = param1.currentTarget as SoundChannel;
         var _loc3_:SoundTransform = _loc2_.soundTransform;
         _loc2_.removeEventListener(Event.SOUND_COMPLETE,_loopBgm);
         bgmIdx = bgmChannelVec.indexOf(_loc2_);
         if(bgmIdx < 0 || bgmIdx >= bgmChannelVec.length)
         {
            return;
         }
         destroyBgm(bgmIdx);
         bgmClass = bgmList[bgmIdx];
         bgm = new bgmClass();
         bgmChannelVec[bgmIdx] = bgm.play(loopTime[bgmIdx],int.MAX_VALUE,_loc3_);
      }
      
      private static function _onBgmComplete(param1:Event) : void
      {
         var _loc2_:SoundChannel = param1.currentTarget as SoundChannel;
         _loc2_.removeEventListener(Event.SOUND_COMPLETE,_onBgmComplete);
         bgmIdx = bgmChannelVec.indexOf(_loc2_);
         if(bgmIdx >= 0 && bgmIdx < bgmChannelVec.length)
         {
            destroyBgm(bgmIdx);
         }
      }
      
      public static function destroyBgm(param1:uint) : void
      {
         if(!bgmChannelVec[param1])
         {
            return;
         }
         bgmChannelVec[param1].removeEventListener(Event.SOUND_COMPLETE,_loopBgm);
         bgmChannelVec[param1].removeEventListener(Event.SOUND_COMPLETE,_onBgmComplete);
         bgmChannelVec[param1].stop();
         bgmChannelVec[param1] = null;
      }
      
      public static function destroyAllBgm() : void
      {
         var _loc1_:uint = bgmChannelVec.length;
         var _loc2_:uint = 0;
         while(_loc2_ < _loc1_)
         {
            destroyBgm(_loc2_);
            _loc2_++;
         }
      }
      
      public static function bgmIsPlaying(param1:uint) : Boolean
      {
         return bgmChannelVec[param1];
      }
      
      public static function playSfx(param1:Class, param2:Number = 0) : void
      {
         var _loc3_:int = 0;
         if(sfxChannelVec.length < sfxMaxChannel)
         {
            sfx = new param1();
            _loc3_ = sfxChannelVec.push(sfx.play(param2,0,sfxTransform)) - 1;
            if(!sfxChannelVec[_loc3_])
            {
               return;
            }
            sfxChannelVec[_loc3_].addEventListener(Event.SOUND_COMPLETE,_onSfxComplete,false,0,true);
         }
      }
      
      public static function playRandomSfx(... rest) : void
      {
         playSfx(rest[Random.integer(0,rest.length - 1)]);
      }
      
      private static function _onSfxComplete(param1:Event) : void
      {
         var _loc2_:SoundChannel = param1.currentTarget as SoundChannel;
         _loc2_.removeEventListener(Event.SOUND_COMPLETE,_onSfxComplete);
         sfxIdx = sfxChannelVec.indexOf(_loc2_);
         _destroySfx(sfxIdx);
      }
      
      private static function _destroySfx(param1:int) : void
      {
         if(!sfxChannelVec[param1])
         {
            return;
         }
         sfxChannelVec[param1].stop();
         sfxChannelVec[param1] = null;
         sfxChannelVec.splice(param1,1);
      }
      
      public static function pause() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:int = 0;
         isPause = true;
         fadeInTimer.pause();
         fadeOutTimer.pause();
         _loc1_ = bgmChannelVec.length;
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            bgmPausePosition[_loc2_] = -1;
            if(bgmChannelVec[_loc2_])
            {
               bgmPausePosition[_loc2_] = bgmChannelVec[_loc2_].position;
               bgmChannelVec[_loc2_].stop();
            }
            _loc2_++;
         }
      }
      
      public static function resume() : void
      {
         isPause = false;
         fadeInTimer.resume();
         fadeOutTimer.resume();
         var _loc1_:uint = bgmChannelVec.length;
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            if(bgmPausePosition[_loc2_] != -1)
            {
               bgm = null;
               bgmClass = bgmList[_loc2_];
               bgm = new bgmClass();
               bgmChannelVec[_loc2_] = bgm.play(bgmPausePosition[_loc2_],0,bgmTransform);
               if(loopTime[_loc2_] != -1)
               {
                  bgmChannelVec[_loc2_].addEventListener(Event.SOUND_COMPLETE,_loopBgm,false,0,true);
               }
               else
               {
                  bgmChannelVec[_loc2_].addEventListener(Event.SOUND_COMPLETE,_onBgmComplete,false,0,true);
               }
            }
            _loc2_++;
         }
      }
      
      public static function muteBgm() : void
      {
         if(!bgmIsMute)
         {
            tmpBgmVol = bgmTransform.volume * 100;
            setBgmVolume(0);
         }
      }
      
      public static function unmuteBgm() : void
      {
         if(bgmIsMute)
         {
            setBgmVolume(tmpBgmVol);
         }
      }
      
      public static function muteSfx() : void
      {
         if(!sfxIsMute)
         {
            tmpSfxVol = sfxTransform.volume * 100;
            setSfxVolume(0);
         }
      }
      
      public static function unmuteSfx() : void
      {
         if(sfxIsMute)
         {
            setSfxVolume(tmpSfxVol);
         }
      }
      
      public static function mute() : void
      {
         var _loc1_:* = undefined;
         if(!soundMute)
         {
            tmpVol = soundTransform.volume * 100;
            setVolume(0);
         }
         else
         {
            setVolume(tmpVol);
         }
      }
      
      public static function addSoundObject(param1:MovieClip) : void
      {
         _soundObjects.push(param1);
         param1.soundTransform = sfxTransform;
      }
      
      public static function deleteSoundObject(param1:MovieClip) : void
      {
         var _loc2_:int = _soundObjects.indexOf(param1);
         if(_loc2_ != -1)
         {
            _soundObjects[_loc2_] = null;
         }
      }
      
      public static function deleteAllSoundObject() : void
      {
         var _loc1_:int = int(_soundObjects.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _soundObjects[_loc2_] = null;
            _loc2_++;
         }
         _soundObjects = Vector.<MovieClip>([]);
      }
      
      public static function setBgmVolume(param1:int) : void
      {
         var _loc2_:uint = 0;
         if(param1 <= 0)
         {
            param1 = 0;
            bgmMute = true;
         }
         else
         {
            if(param1 > 100)
            {
               param1 = 100;
            }
            bgmMute = false;
         }
         bgmTransform.volume = param1 / 100;
         _loc2_ = bgmChannelVec.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(bgmChannelVec[_loc3_])
            {
               bgmChannelVec[_loc3_].soundTransform = bgmTransform;
            }
            _loc3_++;
         }
      }
      
      public static function setSfxVolume(param1:int) : void
      {
         var _loc2_:uint = 0;
         if(param1 <= 0)
         {
            param1 = 0;
            sfxMute = true;
         }
         else
         {
            if(param1 > 100)
            {
               param1 = 100;
            }
            sfxMute = false;
         }
         sfxTransform.volume = param1 / 100;
         _loc2_ = sfxChannelVec.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(sfxChannelVec[_loc3_])
            {
               sfxChannelVec[_loc3_].soundTransform = sfxTransform;
            }
            _loc3_++;
         }
         _loc2_ = _soundObjects.length;
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            if(_soundObjects[_loc3_] != null)
            {
               _soundObjects[_loc3_].soundTransform = sfxTransform;
            }
            _loc3_++;
         }
      }
      
      public static function setVolume(param1:int) : void
      {
         if(param1 <= 0)
         {
            param1 = 0;
            soundMute = bgmMute = sfxMute = true;
         }
         else
         {
            if(param1 > 100)
            {
               param1 = 100;
            }
            soundMute = bgmMute = sfxMute = false;
         }
         soundTransform.volume = param1 / 100;
         SoundMixer.soundTransform = soundTransform;
      }
      
      public static function fadeIn(param1:uint, param2:Number, param3:Number = 1) : void
      {
         fadeInIdx = param1;
         fadeInVol = param3;
         fadeInTransform.volume = 0;
         fadeInTime = param2;
         fadeInTimer.repeatCount = param2 * 1000 / fadeInTimer.delay;
         fadeInTimer.addEventListener(TimerEvent.TIMER,_onFadeInUpdate);
         fadeInTimer.addEventListener(TimerEvent.TIMER_COMPLETE,_onFadeInComplete);
         fadeInTimer.reset();
         fadeInTimer.start();
      }
      
      private static function _onFadeInUpdate(param1:TimerEvent) : void
      {
         if(!bgmChannelVec[fadeInIdx])
         {
            return;
         }
         fadeInTransform.volume += fadeInTimer.delay / (fadeInTime * 1000) * fadeInVol;
         if(bgmMute)
         {
            bgmChannelVec[fadeInIdx].soundTransform = bgmTransform;
         }
         else
         {
            bgmChannelVec[fadeInIdx].soundTransform = fadeInTransform;
         }
      }
      
      private static function _onFadeInComplete(param1:TimerEvent) : void
      {
         fadeInTimer.removeEventListener(TimerEvent.TIMER,_onFadeInUpdate);
         fadeInTimer.removeEventListener(TimerEvent.TIMER_COMPLETE,_onFadeInComplete);
         if(!bgmChannelVec[fadeInIdx])
         {
            return;
         }
         fadeInTransform.volume = 1;
         if(bgmMute)
         {
            bgmChannelVec[fadeInIdx].soundTransform = bgmTransform;
         }
         else
         {
            bgmChannelVec[fadeInIdx].soundTransform = fadeInTransform;
         }
      }
      
      public static function fadeOut(param1:uint, param2:Number, param3:Number = 0, param4:Boolean = true) : void
      {
         fadeOutIdx = param1;
         fadeOutVol = param3;
         fadeOutDestroy = param4;
         if(!bgmChannelVec[fadeOutIdx])
         {
            return;
         }
         fadeOutTransform.volume = 1;
         if(bgmMute)
         {
            bgmChannelVec[fadeOutIdx].soundTransform = bgmTransform;
         }
         else
         {
            bgmChannelVec[fadeOutIdx].soundTransform = fadeOutTransform;
         }
         fadeOutTime = param2;
         fadeOutTimer.repeatCount = param2 * 1000 / fadeOutTimer.delay;
         fadeOutTimer.addEventListener(TimerEvent.TIMER,_onFadeOutUpdate);
         fadeOutTimer.addEventListener(TimerEvent.TIMER_COMPLETE,_onFadeOutComplete);
         fadeOutTimer.reset();
         fadeOutTimer.start();
      }
      
      private static function _onFadeOutUpdate(param1:TimerEvent) : void
      {
         if(!bgmChannelVec[fadeOutIdx])
         {
            return;
         }
         fadeOutTransform.volume -= fadeOutTimer.delay / (fadeOutTime * 1000) * (1 - fadeOutVol);
         if(bgmMute)
         {
            bgmChannelVec[fadeOutIdx].soundTransform = bgmTransform;
         }
         else
         {
            bgmChannelVec[fadeOutIdx].soundTransform = fadeOutTransform;
         }
      }
      
      private static function _onFadeOutComplete(param1:TimerEvent) : void
      {
         fadeOutTimer.removeEventListener(TimerEvent.TIMER,_onFadeOutUpdate);
         fadeOutTimer.removeEventListener(TimerEvent.TIMER_COMPLETE,_onFadeOutComplete);
         if(!bgmChannelVec[fadeOutIdx])
         {
            return;
         }
         fadeOutTransform.volume = fadeOutVol;
         bgmChannelVec[fadeOutIdx].soundTransform = fadeOutTransform;
         if(fadeOutDestroy)
         {
            destroyBgm(fadeOutIdx);
         }
      }
      
      public static function get bgmIsMute() : Boolean
      {
         return bgmMute;
      }
      
      public static function get sfxIsMute() : Boolean
      {
         return sfxMute;
      }
      
      public static function get soundIsMute() : Boolean
      {
         return soundMute;
      }
   }
}

