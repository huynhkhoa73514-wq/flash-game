package
{
   import firebeast.EventList;
   import firebeast.ReuseObject;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2252")]
   public dynamic class SonicWave extends ReuseObject
   {
      
      public function SonicWave()
      {
         super();
         addFrameScript(20,this.frame21,43,this.frame44,68,this.frame69,95,this.frame96,124,this.frame125);
      }
      
      internal function frame21() : *
      {
         deactivate();
         dispatchEvent(new Event(EventList.TRIGGER));
      }
      
      internal function frame44() : *
      {
         deactivate();
         dispatchEvent(new Event(EventList.TRIGGER));
      }
      
      internal function frame69() : *
      {
         deactivate();
         dispatchEvent(new Event(EventList.TRIGGER));
      }
      
      internal function frame96() : *
      {
         deactivate();
         dispatchEvent(new Event(EventList.TRIGGER));
      }
      
      internal function frame125() : *
      {
         deactivate();
         dispatchEvent(new Event(EventList.TRIGGER));
      }
   }
}

