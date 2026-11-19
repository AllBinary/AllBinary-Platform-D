/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
module org_allbinary_game_ag_layer_hud_basic_notification_NoGameGameNotificationHud;

import jall;
static import org_allbinary_game_graphics_hud_BasicHudFactory;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud;

class NoGameGameNotificationHud : org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud.GameNotificationHud
{
    alias BasicHudFactory = org_allbinary_game_graphics_hud_BasicHudFactory.BasicHudFactory;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias GameNotificationHud = org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud.GameNotificationHud;
    

    this()
    {
        super(BasicHudFactory.getInstance().TOPCENTER, BasicHudFactory.getInstance().HORIZONTAL, 2, BasicColorFactory.getInstance().RED);
        this.updateMaxWidth = 40;
        this.updateMaxHeight = 14;
    }
}

