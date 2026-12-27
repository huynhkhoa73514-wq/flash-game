package
{
   import firebeast.Audio;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2852")]
   public dynamic class EnemyGhost1 extends EnemyGhost
   {
      
      public function EnemyGhost1()
      {
         super();
         addFrameScript(18,this.frame19,42,this.frame43,58,this.frame59,59,this.frame60,88,this.frame89,98,this.frame99);
      }
      
      internal function frame19() : *
      {
         if(state != "dead")
         {
            gotoAndPlay("move");
         }
      }
      
      internal function frame43() : *
      {
         changeState("move");
      }
      
      internal function frame59() : *
      {
         deadComplete();
      }
      
      internal function frame60() : *
      {
         Audio.playSfx(SfxGhostVanish);
      }
      
      internal function frame89() : *
      {
         dropItem();
      }
      
      internal function frame99() : *
      {
         deadComplete();
      }
   }
}

