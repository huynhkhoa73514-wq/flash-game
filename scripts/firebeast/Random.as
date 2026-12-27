package firebeast
{
   public class Random
   {
      
      public function Random()
      {
         super();
      }
      
      public static function boolean() : Boolean
      {
         return Boolean(integer(0,1));
      }
      
      public static function direction() : int
      {
         return boolean() ? -1 : 1;
      }
      
      public static function integer(param1:int, param2:int) : int
      {
         return int(Math.random() * (1 + param2 - param1)) + param1;
      }
      
      public static function number(param1:Number, param2:Number) : Number
      {
         return Math.random() * (0.001 + param2 - param1) + param1;
      }
      
      public static function percent() : int
      {
         return integer(1,100);
      }
      
      public static function successionRate(param1:int) : Boolean
      {
         return percent() <= param1;
      }
   }
}

