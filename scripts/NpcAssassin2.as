package
{
   import firebeast.Audio;
   import firebeast.EventList;
   import firebeast.Random;
   import flash.events.Event;
   import flash.utils.getDefinitionByName;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2680")]
   public dynamic class NpcAssassin2 extends NpcAssassin
   {
      
      public function NpcAssassin2()
      {
         super();
         addFrameScript(32,this.frame33,54,this.frame55,59,this.frame60,66,this.frame67,71,this.frame72,78,this.frame79,83,this.frame84,87,this.frame88,95,this.frame96,96,this.frame97,103,this.frame104,106,this.frame107,113,this.frame114,116,this.frame117,123,this.frame124,126,this.frame127,133,this.frame134,136,this.frame137,143,this.frame144,146,this.frame147,154,this.frame155,155,this.frame156,354,this.frame355,487,this.frame488);
      }
      
      internal function frame33() : *
      {
         gotoAndPlay("idle");
      }
      
      internal function frame55() : *
      {
         gotoAndPlay("move");
      }
      
      internal function frame60() : *
      {
         dispatchEvent(new Event(EventList.ATTACK));
         Audio.playSfx(SfxAssassinAttack);
      }
      
      internal function frame67() : *
      {
         changeState("move");
      }
      
      internal function frame72() : *
      {
         dispatchEvent(new Event(EventList.ATTACK));
         Audio.playSfx(SfxAssassinAttack);
      }
      
      internal function frame79() : *
      {
         changeState("move");
      }
      
      internal function frame84() : *
      {
         dispatchEvent(new Event(EventList.ATTACK));
         Audio.playSfx(SfxAssassinAttack);
      }
      
      internal function frame88() : *
      {
         dispatchEvent(new Event(EventList.ATTACK));
         Audio.playSfx(SfxAssassinAttack);
      }
      
      internal function frame96() : *
      {
         changeState("move");
      }
      
      internal function frame97() : *
      {
         Audio.playSfx(SfxAssassinUlti);
         Audio.playSfx(SfxVoAssassinUlti);
      }
      
      internal function frame104() : *
      {
         dispatchEvent(new Event(EventList.ULTI));
         Audio.playSfx(getDefinitionByName("SfxAssassinUltiHit" + Random.integer(1,3)) as Class);
      }
      
      internal function frame107() : *
      {
         dispatchEvent(new Event(EventList.ULTI));
         Audio.playSfx(getDefinitionByName("SfxAssassinUltiHit" + Random.integer(1,3)) as Class);
      }
      
      internal function frame114() : *
      {
         dispatchEvent(new Event(EventList.ULTI));
         Audio.playSfx(getDefinitionByName("SfxAssassinUltiHit" + Random.integer(1,3)) as Class);
      }
      
      internal function frame117() : *
      {
         dispatchEvent(new Event(EventList.ULTI));
         Audio.playSfx(getDefinitionByName("SfxAssassinUltiHit" + Random.integer(1,3)) as Class);
      }
      
      internal function frame124() : *
      {
         dispatchEvent(new Event(EventList.ULTI));
         Audio.playSfx(getDefinitionByName("SfxAssassinUltiHit" + Random.integer(1,3)) as Class);
      }
      
      internal function frame127() : *
      {
         dispatchEvent(new Event(EventList.ULTI));
         Audio.playSfx(getDefinitionByName("SfxAssassinUltiHit" + Random.integer(1,3)) as Class);
      }
      
      internal function frame134() : *
      {
         dispatchEvent(new Event(EventList.ULTI));
         Audio.playSfx(getDefinitionByName("SfxAssassinUltiHit" + Random.integer(1,3)) as Class);
      }
      
      internal function frame137() : *
      {
         dispatchEvent(new Event(EventList.ULTI));
         Audio.playSfx(getDefinitionByName("SfxAssassinUltiHit" + Random.integer(1,3)) as Class);
      }
      
      internal function frame144() : *
      {
         dispatchEvent(new Event(EventList.ULTI));
         Audio.playSfx(getDefinitionByName("SfxAssassinUltiHit" + Random.integer(1,3)) as Class);
      }
      
      internal function frame147() : *
      {
         dispatchEvent(new Event(EventList.ULTI));
         Audio.playSfx(getDefinitionByName("SfxAssassinUltiHit" + Random.integer(1,3)) as Class);
      }
      
      internal function frame155() : *
      {
         changeState("move");
      }
      
      internal function frame156() : *
      {
         Audio.playSfx(SfxAssassinDead);
      }
      
      internal function frame355() : *
      {
         stop();
         visible = false;
      }
      
      internal function frame488() : *
      {
         changeState("idle");
      }
   }
}

