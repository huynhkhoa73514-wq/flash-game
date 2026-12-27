package
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2371")]
   public dynamic class QuestSummary extends MovieClip
   {
      
      public var joinus_btn:SimpleButton;
      
      public var walkthrough_btn:SimpleButton;
      
      public var _mc:MovieClip;
      
      public var sponsor_btn:SimpleButton;
      
      public function QuestSummary()
      {
         super();
         addFrameScript(7,this.frame8,13,this.frame14);
      }
      
      internal function frame8() : *
      {
         stop();
      }
      
      internal function frame14() : *
      {
         stop();
         visible = false;
      }
   }
}

