package {
    import flash.display.Sprite;
    import flash.events.Event;
    import flash.events.HTTPStatusEvent;
    import flash.events.IOErrorEvent;
    import flash.net.URLLoader;
    import flash.net.URLRequest;
    import flash.text.TextField;
    import flash.text.TextFormat;

    public class Test extends Sprite {

        private var debugText:TextField = new TextField();

        public function Test() {
            debugText.width = 900;
            debugText.height = 500;
            debugText.defaultTextFormat = new TextFormat("_sans", 30, 0x000000);
            debugText.setTextFormat(debugText.defaultTextFormat);
            debugText.multiline = true;
            debugText.wordWrap = true;
            addChild(debugText);

            var url:String = "https://ruffle-regressions.github.io/logo-anim.swf ";
            var loader:URLLoader = new URLLoader();
            loader.addEventListener(HTTPStatusEvent.HTTP_RESPONSE_STATUS, onStatus);
            loader.addEventListener(Event.COMPLETE, onComplete);
            loader.addEventListener(IOErrorEvent.IO_ERROR, onError);

            log("[Test] URL: '" + url + "'");
            loader.load(new URLRequest(url));
        }

        private function log(msg:String):void {
            trace(msg);
            debugText.appendText(msg + "\n");
        }

        private function onStatus(e:HTTPStatusEvent):void {
            log("[Test] HTTP Status: " + e.status);
        }

        private function onComplete(e:Event):void {
            log("[Test] Found");
        }

        private function onError(e:IOErrorEvent):void {
            log("[Test] Not Found: " + e.text);
        }

    }
}