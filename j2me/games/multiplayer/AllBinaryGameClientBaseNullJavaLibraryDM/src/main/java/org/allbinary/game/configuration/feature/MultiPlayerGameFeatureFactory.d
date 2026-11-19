// Generated Code Do Not Modify
module org_allbinary_game_configuration_feature_MultiPlayerGameFeatureFactory;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_game_commands_GameCommandsFactory;

class MultiPlayerGameFeatureFactory : JObjectBase
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias GameCommandsFactory = org_allbinary_game_commands_GameCommandsFactory.GameCommandsFactory;
    private static __gshared MultiPlayerGameFeatureFactory jcell_instance;
    private static ref MultiPlayerGameFeatureFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new MultiPlayerGameFeatureFactory();
}
    

    static MultiPlayerGameFeatureFactory getInstance()
    {
        return MultiPlayerGameFeatureFactory.instance;
    }
    

    this()
    {
    }
    

    void addCommands(JObject anyType)
    {
        GameCommandsFactory gameCommandsFactory = GameCommandsFactory.getInstance();
        Canvas canvas = jcast!(Canvas)(anyType);
        canvas.addCommand(gameCommandsFactory.QUIT_COMMAND);
    }
}

