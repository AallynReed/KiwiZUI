package
{
   public class Stash
   {

      public static const SPLIT:String = "|";

      private var names:Array = [];

      private var held:Object = {};

      public function Stash()
      {
         super();
      }

      public function read(raw:String) : void
      {
         var i:int = 0;
         this.names = raw == null || raw.length == 0 ? [] : raw.split(SPLIT);
         this.held = {};
         while(i < this.names.length)
         {
            this.held[this.names[i]] = true;
            i++;
         }
      }

      public function get text() : String
      {
         return this.names.join(SPLIT);
      }

      public function holds(name:String) : Boolean
      {
         return this.held[name] === true;
      }

      public function flip(name:String) : Boolean
      {
         if(name == null || name.length == 0 || name.indexOf(SPLIT) != -1)
         {
            return false;
         }
         if(this.holds(name))
         {
            this.names.splice(this.names.indexOf(name),1);
            delete this.held[name];
         }
         else
         {
            this.names.push(name);
            this.held[name] = true;
         }
         return true;
      }
   }
}
