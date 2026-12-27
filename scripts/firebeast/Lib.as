package firebeast
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   
   public class Lib
   {
      
      public function Lib()
      {
         super();
      }
      
      public static function bringToFront(param1:DisplayObject, param2:int = 1) : void
      {
         var _loc3_:DisplayObjectContainer = param1.parent;
         _loc3_.setChildIndex(param1,_loc3_.numChildren - param2);
      }
      
      public static function stopAnimation(param1:MovieClip) : void
      {
         var _loc2_:DisplayObject = null;
         var _loc3_:int = 0;
         param1.stop();
         while(_loc3_ < param1.numChildren)
         {
            _loc2_ = param1.getChildAt(_loc3_);
            if(_loc2_ is MovieClip)
            {
               stopAnimation(_loc2_ as MovieClip);
            }
            _loc3_++;
         }
      }
      
      public static function playAnimation(param1:MovieClip) : void
      {
         var _loc2_:DisplayObject = null;
         var _loc3_:int = 0;
         while(_loc3_ < param1.numChildren)
         {
            _loc2_ = param1.getChildAt(_loc3_);
            if(_loc2_ is MovieClip)
            {
               playAnimation(_loc2_ as MovieClip);
            }
            _loc3_++;
         }
         param1.play();
      }
      
      public static function cashStringOf(param1:int) : String
      {
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc2_:String = "";
         if(param1 == 0)
         {
            return "0";
         }
         while(param1 > 0)
         {
            _loc3_ = param1 % 1000;
            if(param1 / 1000 >= 1)
            {
               if(_loc3_ < 10)
               {
                  _loc4_ = "00" + _loc3_;
               }
               else if(_loc3_ < 100)
               {
                  _loc4_ = "0" + _loc3_;
               }
               else
               {
                  _loc4_ = String(_loc3_);
               }
               _loc2_ = "," + _loc4_ + _loc2_;
            }
            else
            {
               _loc2_ = _loc3_ + _loc2_;
            }
            param1 /= 1000;
         }
         return _loc2_;
      }
      
      public static function hitTestPointToRect(param1:int, param2:int, param3:DisplayObject) : Boolean
      {
         return param1 >= param3.x && param1 <= param3.x + param3.width && param2 >= param3.y && param2 <= param3.y + param3.height;
      }
      
      public static function hitTestRectToRect(param1:DisplayObject, param2:DisplayObject) : Boolean
      {
         return param1.x + param1.width >= param2.x && param1.x <= param2.x + param2.width && param1.y + param1.height >= param2.y && param1.y <= param2.y + param2.height;
      }
      
      public static function removeAllChildOf(param1:MovieClip) : void
      {
         while(param1.numChildren > 0)
         {
            param1.removeChild(param1.getChildAt(0));
         }
      }
   }
}

