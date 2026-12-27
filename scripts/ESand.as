package
{
   import firebeast.ReuseObject;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol5920")]
   public dynamic class ESand extends ReuseObject
   {
      
      public function ESand()
      {
         super();
         addFrameScript(8,this.frame9);
      }
      
      internal function frame9() : *
      {
         stop();
      }
   }
}

