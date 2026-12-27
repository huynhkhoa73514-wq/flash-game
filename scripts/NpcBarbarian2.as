package
{
   import firebeast.Audio;
   import firebeast.EventList;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2618")]
   public dynamic class NpcBarbarian2 extends NpcBarbarian
   {
      
      public function NpcBarbarian2()
      {
         super();
         addFrameScript(37,this.frame38,59,this.frame60,68,this.frame69,82,this.frame83,89,this.frame90,97,this.frame98,98,this.frame99,104,this.frame105,117,this.frame118,118,this.frame119,317,this.frame318,448,this.frame449);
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
      
      internal function frame118() : *
      {
         changeState("idle");
      }
      
      internal function frame119() : *
      {
         Audio.playSfx(SfxBarbarianDead);
      }
      
      internal function frame318() : *
      {
         stop();
         visible = false;
      }
      
      internal function frame449() : *
      {
         changeState("idle");
      }
   }
}

