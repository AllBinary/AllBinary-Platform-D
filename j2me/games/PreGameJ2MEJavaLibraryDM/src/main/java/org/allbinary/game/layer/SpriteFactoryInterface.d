/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_game_layer_SpriteFactoryInterface;

import jall;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_game_Sprite;

interface SpriteFactoryInterface : JObject
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Sprite = javax_microedition_lcdui_game_Sprite.Sprite;
    Sprite createSprite(Image image, int frameWidth, int frameHeight);
}

