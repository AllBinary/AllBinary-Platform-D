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
module org_allbinary_game_configuration_GameConfigurationGauge;

import jall;
static import javax_microedition_lcdui_Gauge;
static import org_allbinary_game_configuration_GameConfiguration;

class GameConfigurationGauge : javax_microedition_lcdui_Gauge.Gauge
{
    alias Gauge = javax_microedition_lcdui_Gauge.Gauge;
    alias GameConfiguration = org_allbinary_game_configuration_GameConfiguration.GameConfiguration;
    

    this(GameConfiguration gameConfiguration)
    {
        super(gameConfiguration.getName(), gameConfiguration.isModifiable().booleanValue(), gameConfiguration.getMaxValue().intValue() - gameConfiguration.getMinValue().intValue(), gameConfiguration.getValue().intValue() - gameConfiguration.getMinValue().intValue());
    }
}

