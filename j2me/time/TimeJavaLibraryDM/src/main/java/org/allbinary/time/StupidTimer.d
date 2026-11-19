// Generated Code Do Not Modify
module org_allbinary_time_StupidTimer;

import jall;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_util_visitor_Visitor;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_thread_ThreadObjectUtil;
static import org_allbinary_time_TimeDelayHelper;

class StupidTimer : JObjectBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias Visitor = org_allbinary_logic_util_visitor_Visitor.Visitor;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias ThreadObjectUtil = org_allbinary_thread_ThreadObjectUtil.ThreadObjectUtil;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    LogUtil logUtil;
    CommonStrings commonStrings;
    NullUtil nullUtil;
    private ThreadObjectUtil threadObjectUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_StupidTimer()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.threadObjectUtil = ThreadObjectUtil.getInstance();
}

this()
{
    this.jfields_StupidTimer();
}
    

    private bool visitBool(Visitor visitorInterface)
    {
        Boolean result = jcast!(Boolean)(visitorInterface.visit(this.nullUtil.NULL_OBJECT));
        bool result2 = result.booleanValue();
        return result2;
    }
    

    final void visit(Visitor visitorInterface, TimeDelayHelper timeDelayHelper)
    {
        bool tookTooLong = false;
        string WAITING_FOR = "Waiting for: ";
        PreLogUtil.put(jstr(new StringMaker().append(WAITING_FOR).append(StringUtil.getInstance().toString(visitorInterface))), this, this.commonStrings.VISIT);
        int index = 0;
        while (this.visitBool(visitorInterface)) {
            if (index % 10 == 0) {
                PreLogUtil.put(jstr(new StringMaker().append(WAITING_FOR).appendint(index)), this, this.commonStrings.VISIT);
            }
            index++;
            {
                this.threadObjectUtil.waitObjectFor(this, 1800);
            }
            if (timeDelayHelper.isTimeTNT()) {
                tookTooLong = true;
                break;
            }
        }
        if (tookTooLong) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.VISIT, new JException(jstr(new StringMaker().append("Took Too Long: ").append(StringUtil.getInstance().toString(visitorInterface)))));
        } else {
            PreLogUtil.put(jstr(timeDelayHelper), this, this.commonStrings.VISIT);
        }
    }
    

    void stopWaiting()
    {
        {
            this.threadObjectUtil.notifyObject(this);
        }
    }
}

