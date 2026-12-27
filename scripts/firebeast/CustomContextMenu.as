package firebeast
{
   import flash.display.Sprite;
   import flash.events.ContextMenuEvent;
   import flash.ui.ContextMenu;
   
   public class CustomContextMenu
   {
      
      private static var container:Sprite;
      
      private static var contextMenu:ContextMenu;
      
      private static var deactiveListener:Function;
      
      public function CustomContextMenu()
      {
         super();
      }
      
      public static function init(param1:Sprite) : void
      {
         container = param1;
         contextMenu = new ContextMenu();
         contextMenu.addEventListener(ContextMenuEvent.MENU_SELECT,deactiveHandler);
         hideHiddenMenuItem();
      }
      
      public static function hideHiddenMenuItem() : void
      {
         contextMenu.customItems = [];
         contextMenu.hideBuiltInItems();
         container.contextMenu = contextMenu;
      }
      
      private static function deactiveHandler(param1:ContextMenuEvent) : void
      {
         if(!Game.running || MessageBox.isActive())
         {
            return;
         }
         if(!Game.paused && Main.pauseUI == null && !Game.preVictory)
         {
            Main.initPauseUI();
            Main.game.pause();
         }
      }
   }
}

