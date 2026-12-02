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
module org_allbinary_media_graphics_geography_map_GeographicMapCellHistory;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_java_bool_BooleanFactory;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_text_TextAnimation;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_logic_math_BasicDecimal;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;

class GeographicMapCellHistory : JObjectBase, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias BooleanFactory = org_allbinary_logic_java_bool_BooleanFactory.BooleanFactory;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias TextAnimation = org_allbinary_animation_text_TextAnimation.TextAnimation;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias BasicDecimal = org_allbinary_logic_math_BasicDecimal.BasicDecimal;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    LogUtil logUtil;
    private BooleanFactory booleanFactory;
    private BasicArrayList list;
    private BasicArrayList visitedList;
    private string MISSED_INFO = "Missed";
    private Animation animation;
    private MyFontProcessor myFontProcessor;
    private int totalVisited;
    private int halfWidth = 0;
    private int fontHeight = 0;
    private int RED;
    private static __gshared GeographicMapCellHistory[] jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY;
    static ref GeographicMapCellHistory[] NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY() { jclinit(); return jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY = new GeographicMapCellHistory[](0);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GeographicMapCellHistory()
{
    this.logUtil = LogUtil.getInstance();
    this.booleanFactory = BooleanFactory.getInstance();
    this.animation = new TextAnimation(this.MISSED_INFO, AnimationBehavior.getInstance());
    this.myFontProcessor = new UpdateMyFontProcessor(this);
    this.RED = BasicColorFactory.getInstance().RED.intValue();
}
    

    this()
    {
        this.jfields_GeographicMapCellHistory();
        this.list = new BasicArrayListD();
        this.visitedList = new BasicArrayListD();
        this.init_();
    }
    

    void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        this.fontHeight = font.getHeight();
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    int getTotalVisited()
    {
        return this.totalVisited;
    }
    

    int getTotalNotVisited()
    {
        return this.getSize() - this.totalVisited;
    }
    

    int getSize()
    {
        return this.list.size();
    }
    

    void trackAll(BasicArrayList list)
    {
        int size = list.size();
        this.list.ensureCapacity(size);
        this.visitedList.ensureCapacity(size);
        GeographicMapCellPosition geographicMapCellPosition;
        for (int index = 0; index < size; index++) {
            geographicMapCellPosition = jcast!(GeographicMapCellPosition)(list.get(index));
            this.track(geographicMapCellPosition);
        }
    }
    

    void track(GeographicMapCellPosition geographicMapCellPosition)
    {
        if (!this.list.contains(geographicMapCellPosition)) {
            this.list.add(geographicMapCellPosition);
            this.visitedList.add(this.booleanFactory.FALSE);
        }
    }
    

    BasicArrayList getTracked()
    {
        return this.list;
    }
    

    BasicArrayList getVisited()
    {
        return this.visitedList;
    }
    

    GeographicMapCellPosition getAfterIfNotLast(GeographicMapCellPosition geographicMapCellPosition)
    {
        BasicArrayList localList = this.list;
        int index = localList.indexOf(geographicMapCellPosition);
        if (localList.size() > index + 1) {
            return jcast!(GeographicMapCellPosition)(localList.get(index + 1));
        }
        return geographicMapCellPosition;
    }
    

    GeographicMapCellPosition getFirstUnvisited()
    {
        BasicArrayList localList = this.list;
        BasicArrayList localVisitedList = this.visitedList;
        int size = localVisitedList.size();
        Boolean value;
        for (int index = 0; index < size; index++) {
            value = jcast!(Boolean)(this.visitedList.get(index));
            if (value == this.booleanFactory.FALSE) {
                return jcast!(GeographicMapCellPosition)(localList.get(index));
            }
        }
        return jcast!(GeographicMapCellPosition)(localList.get(0));
    }
    

    int getFirstUnvisitedIndex()
    {
        BasicArrayList localVisitedList = this.visitedList;
        int size = localVisitedList.size();
        Boolean value;
        for (int index = 0; index < size; index++) {
            value = jcast!(Boolean)(this.visitedList.get(index));
            if (value == this.booleanFactory.FALSE) {
                return index;
            }
        }
        return 0;
    }
    

    BasicArrayList getInPathButNotTracked(BasicArrayList pathList)
    {
        BasicArrayList inPathButNotTrackedList = new BasicArrayListD();
        BasicArrayList localList = this.list;
        int size = pathList.size();
        GeographicMapCellPosition geographicMapCellPosition;
        for (int index = 0; index < size; index++) {
            geographicMapCellPosition = jcast!(GeographicMapCellPosition)(pathList.get(index));
            if (!localList.contains(geographicMapCellPosition)) {
                inPathButNotTrackedList.add(geographicMapCellPosition);
            }
        }
        return inPathButNotTrackedList;
    }
    

    bool isVisited(GeographicMapCellPosition geographicMapCellPosition)
    {
        int index = this.list.indexOf(geographicMapCellPosition);
        if (index != -1) {
            Boolean value = jcast!(Boolean)(this.visitedList.get(index));
            if (value == this.booleanFactory.TRUE) {
                return true;
            }
        } else {
        }
        return false;
    }
    

    bool visit(GeographicMapCellPosition geographicMapCellPosition)
    {
        int index = this.list.indexOf(geographicMapCellPosition);
        Boolean value;
        if (index != -1) {
            value = jcast!(Boolean)(this.visitedList.get(index));
            Boolean TRUE = this.booleanFactory.TRUE;
            if (value != TRUE) {
                this.visitedList.set(index, TRUE);
                this.totalVisited++;
                return true;
            }
        } else {
        }
        return false;
    }
    

    bool isAllVisited()
    {
        if (this.totalVisited == this.getSize() - 1) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    bool isAllVisited2()
    {
        if (this.totalVisited == this.getSize()) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    bool isPortionVisited(BasicDecimal basicDecimal)
    {
        int size = this.getSize();
        int numberRequired = (size << basicDecimal.getScaledFactor()) / cast(int) (basicDecimal.getUnscaled());
        int numberNotVisited = this.getSize() - 1 - this.totalVisited;
        if (size - numberNotVisited > numberRequired) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    void reset()
    {
        BasicArrayList localVisitedList = this.visitedList;
        Boolean localFalseBoolean = this.booleanFactory.FALSE;
        int size = localVisitedList.size();
        for (int index = size - 1; index >= 0; index--) {
            localVisitedList.set(index, localFalseBoolean);
        }
        this.totalVisited = 0;
    }
    

    private void paintNotVisitedRelativeToPoint(Graphics graphics, AllBinaryTiledLayer tiledLayer, GPoint point)
    {
        int x = point.getX() - tiledLayer.getXP();
        int y = point.getY() - tiledLayer.getYP();
        if (this.halfWidth == 0) {
            this.halfWidth = (graphics.getFont().stringWidth(this.MISSED_INFO) >> 1);
        }
        int height = 2 * this.fontHeight;
        this.animation.paintXY(graphics, x + this.halfWidth, y + (height));
    }
    

    void paintNotVisited(Graphics graphics, BasicGeographicMap geographicMapInterface)
    {
        try {
            this.myFontProcessor.process(graphics);
            graphics.setColor(this.RED);
            BasicArrayList localVisitedList = this.visitedList;
            int size = localVisitedList.size();
            GeographicMapCellPosition geographicMapCellPosition;
            Boolean isCellVisitedBoolean;
            for (int index = size; --index >= 0; ) {
                geographicMapCellPosition = jcast!(GeographicMapCellPosition)(this.list.get(index));
                isCellVisitedBoolean = jcast!(Boolean)(localVisitedList.get(index));
                if (!isCellVisitedBoolean.booleanValue()) {
                    this.paintNotVisitedRelativeToPoint(graphics, geographicMapInterface.getAllBinaryTiledLayer(), geographicMapCellPosition.getPoint());
                }
            }
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "paintNotVisited", e);
        }
    }
    

    void init_()
    {
        this.list.clear();
        this.visitedList.clear();
        this.totalVisited = 0;
    }
}

