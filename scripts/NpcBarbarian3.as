package
{
   import firebeast.Audio;
   import firebeast.EventList;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2596")]
   public dynamic class NpcBarbarian3 extends NpcBarbarian
   {
      
      public function NpcBarbarian3()
      {
         super();
         addFrameScript(37,this.frame38,59,this.frame60,68,this.frame69,82,this.frame83,89,this.frame90,97,this.frame98,98,this.frame99,104,this.frame105,118,this.frame119,119,this.frame120,318,this.frame319,449,this.frame450);
      }
      
      internal function frame38() : *
      {
         gotoAndPlay("idle");
      }
      
      internal function frame60() : *
      {
         gotoAndPlay("move");
      }
      
      internal function frame69() : *
      {
         dispatchEvent(new Event(EventList.ATTACK));
         Audio.playSfx(SfxAxeAttack);
      }
      
      internal function frame83() : *
      {
         changeState("idle");
      }
      
      internal function frame90() : *
      {
         Audio.playSfx(SfxBarbarianSpecial);
      }
      
      internal function frame98() : *
      {
         changeState("idle");
      }
      
      internal function frame99() : *
      {
         Audio.playSfx(SfxBarbarianUlti);
         Audio.playSfx(SfxVoBarbarianUlti);
      }
      
      internal function frame105() : *
      {
         dispatchEvent(new Event(EventList.ULTI));
      }
      
      internal function frame119() : *
      {
         changeState("idle");
      }
      
      internal function frame120() : *
      {
         Audio.playSfx(SfxBarbarianDead);
      }
      
      internal function frame319() : *
      {
         stop();
         visible = false;
      }
      
      internal function frame450() : *
      {
         changeState("idle");
      }
   }
}

