package
{
   import firebeast.Audio;
   import firebeast.EventList;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2723")]
   public dynamic class NpcArcher3 extends NpcArcher
   {
      
      public function NpcArcher3()
      {
         super();
         addFrameScript(42,this.frame43,64,this.frame65,70,this.frame71,85,this.frame86,86,this.frame87,97,this.frame98,99,this.frame100,101,this.frame102,107,this.frame108,108,this.frame109,307,this.frame308,438,this.frame439);
      }
      
      internal function frame43() : *
      {
         gotoAndPlay("idle");
      }
      
      internal function frame65() : *
      {
         gotoAndPlay("move");
      }
      
      internal function frame71() : *
      {
         dispatchEvent(new Event(EventList.ATTACK));
         Audio.playSfx(SfxArcherAttack);
      }
      
      internal function frame86() : *
      {
         changeState("move");
      }
      
      internal function frame87() : *
      {
         Audio.playSfx(SfxArcherUlti);
         Audio.playSfx(SfxVoArcherUlti);
      }
      
      internal function frame98() : *
      {
         dispatchEvent(new Event(EventList.ULTI));
         incRapidShotHit();
         Audio.playSfx(SfxArrow);
      }
      
      internal function frame100() : *
      {
         dispatchEvent(new Event(EventList.ULTI));
         incRapidShotHit();
         Audio.playSfx(SfxArrow);
      }
      
      internal function frame102() : *
      {
         dispatchEvent(new Event(EventList.ULTI));
         incRapidShotHit();
         Audio.playSfx(SfxArrow);
      }
      
      internal function frame108() : *
      {
         target.lockToIdle = false;
         changeState("idle");
      }
      
      internal function frame109() : *
      {
         Audio.playSfx(SfxArcherDead);
      }
      
      internal function frame308() : *
      {
         stop();
         visible = false;
      }
      
      internal function frame439() : *
      {
         changeState("idle");
      }
   }
}

