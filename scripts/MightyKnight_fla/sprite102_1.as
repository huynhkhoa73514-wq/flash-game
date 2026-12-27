package MightyKnight_fla
{
   import CPMStar.AdLoader;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol35")]
   public dynamic class sprite102_1 extends MovieClip
   {
      
      public var sponsor_mc:MovieClip;
      
      public var firebeast_mc:MovieClip;
      
      public var adBox:MovieClip;
      
      public var byte_txt:TextField;
      
      public var loadingbar_mc:MovieClip;
      
      public var play_btn:SimpleButton;
      
      public var CPMStarPoolID:int;
      
      public var CPMStarSubPoolID:int;
      
      public var ad:DisplayObject;
      
      public function sprite102_1()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         stop();
         this.CPMStarPoolID = 56069;
         this.CPMStarSubPoolID = 10;
         this.ad = AdLoader.LoadAd(this.CPMStarPoolID,this.CPMStarSubPoolID);
         this.adBox.addChild(this.ad);
      }
   }
}

