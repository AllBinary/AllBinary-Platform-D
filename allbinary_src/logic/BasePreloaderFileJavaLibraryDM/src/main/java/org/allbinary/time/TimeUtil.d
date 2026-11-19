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
module org_allbinary_time_TimeUtil;

import jall;
static import java_util_Calendar;

class TimeUtil : JObjectBase
{
    alias Calendar = java_util_Calendar.Calendar;
    private static __gshared TimeUtil jcell_instance;
    private static ref TimeUtil instance() { jclinit(); return jcell_instance; }
    private static __gshared Calendar jcell_calendar;
    private static ref Calendar calendar() { jclinit(); return jcell_calendar; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new TimeUtil();
    jcell_calendar = Calendar.getInstance();
}
    

    static TimeUtil getInstance()
    {
        return TimeUtil.instance;
    }
    

    void setCalendar(Calendar calendar, string yearString, string monthString, string dayString, string hourString)
    {
        int year = new Integer(yearString).intValue();
        int month = new Integer(monthString).intValue();
        int day = new Integer(dayString).intValue();
        int hour = new Integer(hourString).intValue();
        calendar.set(year, month, day, hour, 0);
    }
    

    void setCalendarWithTime(Calendar calendar, string yearString, string monthString, string dayString, string hourString, string minuteString, string secondString)
    {
        int year = new Integer(yearString).intValue();
        int month = new Integer(monthString).intValue();
        int day = new Integer(dayString).intValue();
        int hour = new Integer(hourString).intValue();
        int minute = new Integer(minuteString).intValue();
        int second = new Integer(secondString).intValue();
        calendar.set(year, month, day, hour, minute, second);
    }
    

    void setExpirationCalendar(Calendar calendar, string yearsString, string monthsString, string daysString, string hoursString, string minutesString, string secondsString)
    {
        int year = calendar.get(Calendar.YEAR) + new Integer(yearsString).intValue();
        int month = calendar.get(Calendar.MONTH) + new Integer(monthsString).intValue();
        int day = calendar.get(Calendar.DAY_OF_MONTH) + new Integer(daysString).intValue();
        int hour = calendar.get(Calendar.HOUR) + new Integer(hoursString).intValue();
        int minute = calendar.get(Calendar.MINUTE) + new Integer(minutesString).intValue();
        int second = calendar.get(Calendar.SECOND) + new Integer(secondsString).intValue();
        calendar.set(year, month, day, hour, minute, second);
    }
    

    long getTotalTime(string yearString, string monthString, string dayString, string hourString, string minuteString, string secondString)
    {
        long time = TimeUtil.calendar.getTimeInMillis();
        this.setExpirationCalendar(TimeUtil.calendar, yearString, monthString, dayString, hourString, minuteString, secondString);
        long timeDelta = TimeUtil.calendar.getTimeInMillis();
        return timeDelta - time;
    }
}

