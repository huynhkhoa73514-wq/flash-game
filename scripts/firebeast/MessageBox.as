package firebeast
{
   import flash.display.DisplayObject;
   import flash.display.SimpleButton;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class MessageBox
   {
      
      private static var container:Stage;
      
      private static var messageDialog:MessageDialog;
      
      private static var callbackVec:Vector.<Function>;
      
      private static var selectedButton:int;
      
      public static const OK:int = 1;
      
      public static const YES_NO:int = 2;
      
      public static const BUTTON_OK:int = 0;
      
      public static const BUTTON_YES:int = 1;
      
      public static const BUTTON_NO:int = 2;
      
      private static const buttonName:Vector.<String> = Vector.<String>(["ok","yes","no"]);
      
      public function MessageBox()
      {
         super();
      }
      
      public static function init(param1:Stage) : void
      {
         container = param1;
      }
      
      public static function show(param1:String, param2:int) : void
      {
         var _loc4_:DisplayObject = null;
         messageDialog = new MessageDialog();
         container.addChild(messageDialog);
         messageDialog.addEventListener(EventList.COMPLETE,onCompleteMessageDialog,false,0,true);
         messageDialog._mc.message_txt.text = param1;
         messageDialog._mc.buttons_mc.gotoAndStop(param2);
         messageDialog.tabEnabled = false;
         messageDialog.tabChildren = false;
         var _loc3_:int = -1;
         while(++_loc3_ < messageDialog._mc.buttons_mc.numChildren)
         {
            _loc4_ = messageDialog._mc.buttons_mc.getChildAt(_loc3_);
            if(_loc4_ is SimpleButton)
            {
               _loc4_.addEventListener(MouseEvent.CLICK,onClick,false,0,true);
            }
         }
         callbackVec = Vector.<Function>([null,null,null]);
      }
      
      private static function dispose() : void
      {
         container.removeChild(messageDialog);
         messageDialog = null;
         callbackVec = null;
      }
      
      private static function onClick(param1:MouseEvent) : void
      {
         var _loc2_:String = param1.currentTarget.name;
         selectedButton = buttonName.indexOf(_loc2_.substring(0,_loc2_.indexOf("_btn")));
         if(callbackVec[selectedButton] != null)
         {
            callbackVec[selectedButton].call();
         }
         messageDialog.gotoAndPlay("hide");
         messageDialog.stage.focus = messageDialog.stage;
         Audio.playSfx(SfxClick);
      }
      
      private static function onCompleteMessageDialog(param1:Event) : void
      {
         messageDialog.removeEventListener(EventList.COMPLETE,onCompleteMessageDialog);
         dispose();
      }
      
      public static function addCallback(param1:int, param2:Function) : void
      {
         callbackVec[param1] = param2;
      }
      
      public static function isActive() : Boolean
      {
         return messageDialog != null;
      }
   }
}

