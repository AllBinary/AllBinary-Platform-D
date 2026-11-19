/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
module org_allbinary_game_layer_SpriteFactory;

import jall;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_game_Sprite;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_game_layer_SpriteFactoryInterface;

class SpriteFactory : JObjectBase, org_allbinary_game_layer_SpriteFactoryInterface.SpriteFactoryInterface
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Sprite = javax_microedition_lcdui_game_Sprite.Sprite;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias SpriteFactoryInterface = org_allbinary_game_layer_SpriteFactoryInterface.SpriteFactoryInterface;
    LogUtil logUtil;
    private static __gshared SpriteFactory jcell_instance;
    private static ref SpriteFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new SpriteFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_SpriteFactory()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_SpriteFactory();
}
    

    static SpriteFactory getInstance()
    {
        return SpriteFactory.instance;
    }
    

    Sprite createSprite(Image image, int frameWidth, int frameHeight)
    {
        return new Sprite(image, frameWidth, frameHeight);
    }
}

