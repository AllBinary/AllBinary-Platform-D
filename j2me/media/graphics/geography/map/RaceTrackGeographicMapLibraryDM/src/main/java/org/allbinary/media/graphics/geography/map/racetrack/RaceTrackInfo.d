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
module org_allbinary_media_graphics_geography_map_racetrack_RaceTrackInfo;

import jall;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackFrictionProperties;

class RaceTrackInfo : JObjectBase
{
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias RaceTrackFrictionProperties = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackFrictionProperties.RaceTrackFrictionProperties;
    private Integer id;
    private string name;
    private RaceTrackFrictionProperties raceTrackFrictionProperties;
    private BasicColor foregroundBasicColor;
    private BasicColor backgroundBasicColor;
    private int qualifyTime;
    private int worstContinuePosition;
    private int totalLaps;
    

    this(Integer id, string name, RaceTrackFrictionProperties raceTrackFrictionProperties, BasicColor foregroundBasicColor, BasicColor backgroundBasicColor, int qualifyTime, int worstContinuePosition, int totalLaps)
    {
        this.id = id;
        this.name = name;
        this.raceTrackFrictionProperties = raceTrackFrictionProperties;
        this.backgroundBasicColor = backgroundBasicColor;
        this.foregroundBasicColor = foregroundBasicColor;
        this.qualifyTime = qualifyTime;
        this.worstContinuePosition = worstContinuePosition;
        this.totalLaps = totalLaps;
    }
    

    Integer getId()
    {
        return this.id;
    }
    

    private void setId(Integer id)
    {
        this.id = id;
    }
    

    string getName()
    {
        return this.name;
    }
    

    void setName(string name)
    {
        this.name = name;
    }
    

    int getQualifyTime()
    {
        return this.qualifyTime;
    }
    

    void setQualifyTime(int qualifyTime)
    {
        this.qualifyTime = qualifyTime;
    }
    

    int getWorstContinuePosition()
    {
        return this.worstContinuePosition;
    }
    

    void setWorstContinuePosition(int worstContinuePosition)
    {
        this.worstContinuePosition = worstContinuePosition;
    }
    

    int getTotalLaps()
    {
        return this.totalLaps;
    }
    

    void setTotalLaps(int totalLaps)
    {
        this.totalLaps = totalLaps;
    }
    

    BasicColor getForegroundBasicColor()
    {
        return this.foregroundBasicColor;
    }
    

    void setForegroundBasicColor(BasicColor foregroundBasicColor)
    {
        this.foregroundBasicColor = foregroundBasicColor;
    }
    

    BasicColor getBackgroundBasicColor()
    {
        return this.backgroundBasicColor;
    }
    

    void setBackgroundBasicColor(BasicColor backgroundBasicColor)
    {
        this.backgroundBasicColor = backgroundBasicColor;
    }
    

    RaceTrackFrictionProperties getRaceTrackFrictionProperties()
    {
        return this.raceTrackFrictionProperties;
    }
    

    void setRaceTrackFrictionProperties(RaceTrackFrictionProperties raceTrackFrictionProperties)
    {
        this.raceTrackFrictionProperties = raceTrackFrictionProperties;
    }
}

