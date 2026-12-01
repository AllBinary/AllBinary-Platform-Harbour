// Generated Code Do Not Modify
// package org.allbinary.midlet
#include "hbclass.ch"

CREATE CLASS AllBinaryMidlet INHERIT MIDlet
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_SET_DISPLAY
   VAR f_SETTING_
   VAR f__DISPLAY_
   VAR f_SETTING_NO_TITLE
   VAR f_hashtable
   VAR f_midletDestroyed INIT .F.
   METHOD initFields_AllBinaryMidlet()
   METHOD jifaces()
   METHOD jinit_AllBinaryMidlet_0()
   METHOD setDisplay_1(l_newDisplay)
   METHOD getDisplay_0()
   METHOD getCurrentDisplayable_0()
   METHOD setDestroyed_1(l_destroyed)
   METHOD isDestroyed_0()
   METHOD startApp_0()
   METHOD pauseApp_0()
   METHOD destroyAppInRunnable_2(l_unconditional, l_isProgress)
   METHOD destroyApp_1(l_unconditional)
   METHOD setStartStateHashtable_1(l_hashtable)
   METHOD getStartStateHashtable_0()
   METHOD getCurrentStateHashtable_0()
   METHOD commandAction_2(l_command, l_displayable)
ENDCLASS

CREATE CLASS AllBinaryMidlet_jstatics
   VAR f_NULL_ALLBINARY_MIDLET
   METHOD jclinit()
   METHOD getNullInstance_0()
ENDCLASS

FUNCTION AllBinaryMidlet_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryMidlet_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryMidlet_jstatics
    ::f_NULL_ALLBINARY_MIDLET := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_AllBinaryMidlet() CLASS AllBinaryMidlet
   AllBinaryMidlet_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_SET_DISPLAY := e"setDisplay"
    ::f_SETTING_ := e"Setting: "
    ::f__DISPLAY_ := e" Display: "
    ::f_SETTING_NO_TITLE := e"Setting: No Title, Display: "
    ::f_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
   RETURN Self

METHOD jifaces() CLASS AllBinaryMidlet
   RETURN " CommandListener " + ::MIDlet:jifaces()

    
METHOD getNullInstance_0() CLASS AllBinaryMidlet_jstatics
        IF ( JR_Eq( AllBinaryMidlet_jcls():f_NULL_ALLBINARY_MIDLET, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            AllBinaryMidlet_jcls():f_NULL_ALLBINARY_MIDLET := AllBinaryMidlet():jinit_AllBinaryMidlet_0()
        ENDIF
        RETURN AllBinaryMidlet_jcls():f_NULL_ALLBINARY_MIDLET

    
METHOD jinit_AllBinaryMidlet_0() CLASS AllBinaryMidlet
   ::MIDlet:jinit_MIDlet_0()
   ::initFields_AllBinaryMidlet()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_CONSTRUCTOR, Self, e"AllBinaryMidlet::AllBinaryMidlet" )
   RETURN Self

    
METHOD setDisplay_1(l_newDisplay) CLASS AllBinaryMidlet
   LOCAL l_title, l_display
        l_title := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        IF ( ! JR_Eq( l_newDisplay, NullCanvas_jcls():f_NULL_CANVAS ) )
            l_title := l_newDisplay:getTitle_0()
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_SETTING_ ):append_1( l_title ):append_1( Self:f__DISPLAY_ ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_newDisplay ) ):toString_0(), Self, Self:f_SET_DISPLAY )
        ENDIF
        l_display := ::getDisplay_0()
        l_display:setCurrent_1( l_newDisplay )
    RETURN NIL

    
METHOD getDisplay_0() CLASS AllBinaryMidlet
        RETURN Display_jcls():getDisplay_1( Self )

    
METHOD getCurrentDisplayable_0() CLASS AllBinaryMidlet
        RETURN Display_jcls():getDisplay_1( Self ):getCurrent_0()

    
METHOD setDestroyed_1(l_destroyed) CLASS AllBinaryMidlet
        Self:f_midletDestroyed := l_destroyed
    RETURN NIL

    
METHOD isDestroyed_0() CLASS AllBinaryMidlet
        RETURN Self:f_midletDestroyed

    
METHOD startApp_0() CLASS AllBinaryMidlet
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD pauseApp_0() CLASS AllBinaryMidlet
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD destroyAppInRunnable_2(l_unconditional, l_isProgress) CLASS AllBinaryMidlet
    RETURN NIL

    
METHOD destroyApp_1(l_unconditional) CLASS AllBinaryMidlet
   LOCAL l_METHOD_NAME, jvcN88062, l_e
        l_METHOD_NAME := e"AllBinaryMidlet::destroyApp"
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, l_METHOD_NAME )
            PreLogUtil_jcls():put_3( JMemory_jcls():getInfo_0(), Self, l_METHOD_NAME )
            ::setDestroyed_1( .T. )
        RECOVER USING jvcN88062
            IF ValType( jvcN88062 ) != "C"
                jvcN88062 := JR_Caught( jvcN88062 )
                IF JR_InstanceOf( jvcN88062, "Exception" )
                l_e := jvcN88062
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, l_METHOD_NAME, l_e )
                ELSE
                    Break( jvcN88062 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD setStartStateHashtable_1(l_hashtable) CLASS AllBinaryMidlet
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( CommonLabels_jcls():getInstance_0():f_START_LABEL ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_hashtable ) ):toString_0(), Self, e"setStartStateHashtable" )
        Self:f_hashtable := l_hashtable
    RETURN NIL

    
METHOD getStartStateHashtable_0() CLASS AllBinaryMidlet
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( CommonLabels_jcls():getInstance_0():f_START_LABEL ):append_1( StringUtil_jcls():getInstance_0():toString_1( Self:f_hashtable ) ):toString_0(), Self, e"getStartStateHashtable" )
        RETURN Self:f_hashtable

    
METHOD getCurrentStateHashtable_0() CLASS AllBinaryMidlet
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"getStateHashtable" )
        RETURN StdUtil_jcls():getInstance_0():f_NULL_TABLE

    
METHOD commandAction_2(l_command, l_displayable) CLASS AllBinaryMidlet
    RETURN NIL



