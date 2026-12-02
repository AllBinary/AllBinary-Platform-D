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
module org_allbinary_game_ag_layer_hud_basic_health_HealthHudWidget;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_Animation;
static import org_allbinary_game_graphics_hud_BasicHud;
static import org_allbinary_game_health_Health;
static import org_allbinary_game_health_HealthListenerInterface;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_paint_PaintableInterface;
static import org_allbinary_time_GameTickTimeDelayHelper;
static import org_allbinary_time_GameTickTimeDelayHelperFactory;
static import org_allbinary_time_NoTimeDelayHelper;
static import org_allbinary_time_TimeDelayHelper;

class HealthHudWidget : org_allbinary_game_graphics_hud_BasicHud.BasicHud, org_allbinary_graphics_paint_PaintableInterface.PaintableInterface, org_allbinary_game_health_HealthListenerInterface.HealthListenerInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias BasicHud = org_allbinary_game_graphics_hud_BasicHud.BasicHud;
    alias Health = org_allbinary_game_health_Health.Health;
    alias HealthListenerInterface = org_allbinary_game_health_HealthListenerInterface.HealthListenerInterface;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias PaintableInterface = org_allbinary_graphics_paint_PaintableInterface.PaintableInterface;
    alias GameTickTimeDelayHelper = org_allbinary_time_GameTickTimeDelayHelper.GameTickTimeDelayHelper;
    alias GameTickTimeDelayHelperFactory = org_allbinary_time_GameTickTimeDelayHelperFactory.GameTickTimeDelayHelperFactory;
    alias NoTimeDelayHelper = org_allbinary_time_NoTimeDelayHelper.NoTimeDelayHelper;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    private int healthScale;
    Animation animationInterface;
    Health healthInterface;
    int max;
    private int[] xArray;
    private GameTickTimeDelayHelper gameTickTimeDelayHelper;
    private TimeDelayHelper timeDelayHelper;
    private TimeDelayHelper slowBeatTimeDelayHelper;
    private TimeDelayHelper mediumBeatTimeDelayHelper;
    private TimeDelayHelper fastBeatTimeDelayHelper;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_HealthHudWidget()
{
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
    this.timeDelayHelper = NoTimeDelayHelper.SINGLETON;
    this.slowBeatTimeDelayHelper = new TimeDelayHelper(1280);
    this.mediumBeatTimeDelayHelper = new TimeDelayHelper(640);
    this.fastBeatTimeDelayHelper = new TimeDelayHelper(320);
}
    static if (__traits(hasMember, org_allbinary_game_graphics_hud_BasicHud.BasicHud, "setX") && __traits(getOverloads, org_allbinary_game_graphics_hud_BasicHud.BasicHud, "setX").length > 0) alias setX = org_allbinary_game_graphics_hud_BasicHud.BasicHud.setX;
    

    this(Animation animationInterface, Health healthInterface, int location, int direction)
    {
        super(location, direction, 2, BasicColorFactory.getInstance().WHITE);
        this.jfields_HealthHudWidget();
        this.animationInterface = animationInterface;
        this.healthInterface = healthInterface;
        this.healthInterface.addListener(this);
        this.healthScale = (this.healthInterface.getMaxHealth() / 6) + 1;
        this.onHealthChange();
        this.updateMaxWidth = healthInterface.getMaxHealth() * 16;
        this.updateMaxHeight = 16;
        this.xArray = new int[](30);
        this.update();
    }
    

    private void update()
    {
        if (this.xArray !is null) {
            for (int index = 0; index < cast(int) this.xArray.length; index++) {
                this.xArray[index] = this.getX() + (index * 16);
            }
        }
    }
    

    override void setX(int x)
    {
        super.setX(x);
        this.update();
    }
    

    void onHealthChange()
    {
        this.max = (this.healthInterface.getHealth() / this.healthScale);
        this.timeDelayHelper = NoTimeDelayHelper.SINGLETON;
        if (this.max <= 1 && this.healthInterface.isAlive()) {
            this.max = 1;
            if (this.healthScale - this.healthInterface.getHealth() > (this.healthScale * 2) / 3) {
                this.timeDelayHelper = this.slowBeatTimeDelayHelper;
            } else if (this.healthScale - this.healthInterface.getHealth() > this.healthScale / 3) {
                this.timeDelayHelper = this.mediumBeatTimeDelayHelper;
            } else {
                this.timeDelayHelper = this.fastBeatTimeDelayHelper;
            }
        }
    }
    

    void paint(Graphics graphics)
    {
        this.myFontProcessor.process(graphics);
        for (int index = 0; index < this.max; index++) {
            if (this.timeDelayHelper.isTime(this.gameTickTimeDelayHelper.startTime)) {
                this.animationInterface.paintXY(graphics, this.xArray[index], this.getY());
            }
        }
    }
    

    void paintThreed(Graphics graphics)
    {
    }
}

