// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.hud.basic
#include "hbclass.ch"

CREATE CLASS PlayerGameNotificationHud INHERIT GameNotificationHud
   VAR f_gameTickTimeDelayHelper
   VAR f_EMPTY_STRING
   VAR f_displayInfo
   VAR f_timeDelayHelper
   VAR f_circularIndexUtil
   VAR f_gameNotification
   VAR f_permanentGameNotification
   VAR f_setAndRemoveProcessor
   VAR f_nextUnremoveableProcessor
   VAR f_processor
   VAR f_PERMANENT_GAME_NOTIFICATION
   VAR f_lastString
   VAR f_string
   VAR f_point
   VAR f_width INIT 0
   METHOD initFields_PlayerGameNotificationHud()
   METHOD jifaces()
   METHOD jinit_PlayerGameNotificationHud_4(l_location, l_direction, l_bufferZone, l_basicColor)
   METHOD updateMeasurement_1(l_graphics)
   METHOD getPoint_2(l_x, l_y)
   METHOD add_4(l_string, l_seconds, l_basicColor, l_permanent)
   METHOD processTick_0()
   METHOD setAndRemove_0()
   METHOD setAndRemoveProcess_0()
   METHOD setNextUnremoveable_0()
   METHOD setNextUnremoveableProcess_0()
   METHOD clear_0()
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS PlayerGameNotificationHud_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PlayerGameNotificationHud_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PlayerGameNotificationHud_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PlayerGameNotificationHud_jstatics
   RETURN Self

METHOD initFields_PlayerGameNotificationHud() CLASS PlayerGameNotificationHud
   PlayerGameNotificationHud_jcls()
    ::f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory_jcls():getInstance_0()
    ::f_EMPTY_STRING := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
    ::f_timeDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 0 )
    ::f_gameNotification := GameNotification():jinit_GameNotification_0()
    ::f_permanentGameNotification := GameNotification():jinit_GameNotification_0()
    ::f_setAndRemoveProcessor := SetAndRemoveProcessor():jinit_SetAndRemoveProcessor_1( Self )
    ::f_nextUnremoveableProcessor := NextUnremoveableProcessor():jinit_NextUnremoveableProcessor_1( Self )
    ::f_processor := Processor_jcls():getInstance_0()
    ::f_PERMANENT_GAME_NOTIFICATION := e"Permanent Game Notification: "
    ::f_lastString := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_string := Self:f_EMPTY_STRING
    ::f_point := CustomGPoint_jcls():f_NULL_CUSTOM_POINT
   RETURN Self

METHOD jifaces() CLASS PlayerGameNotificationHud
   RETURN " UpdateMyFontInterface " + ::GameNotificationHud:jifaces()

    
METHOD jinit_PlayerGameNotificationHud_4(l_location, l_direction, l_bufferZone, l_basicColor) CLASS PlayerGameNotificationHud
   LOCAL l_gameNotificationEventHandler
        ::GameNotificationHud:jinit_GameNotificationHud_4( l_location, l_direction, l_bufferZone, l_basicColor )
        ::initFields_PlayerGameNotificationHud()
        Self:f_circularIndexUtil := CircularIndexUtil_jcls():createInstance_1( 0 )
        l_gameNotificationEventHandler := GameNotificationEventHandler_jcls():getInstance_0()
        l_gameNotificationEventHandler:removeAllListeners_0()
        l_gameNotificationEventHandler:addListenerInterface_1( Self )
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS PlayerGameNotificationHud
   LOCAL l_font, jvcN73970, l_e, l_logUtil, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::GameNotificationHud:updateMeasurement_1( l_graphics )
            l_font := l_graphics:getFont_0()
            Self:f_width := l_font:stringWidth_1( Self:f_string )
            Self:f_processor:process_0()
            Self:f_processor := Processor_jcls():getInstance_0()
        RECOVER USING jvcN73970
            IF ValType( jvcN73970 ) != "C"
                jvcN73970 := JR_Caught( jvcN73970 )
                IF JR_InstanceOf( jvcN73970, "Exception" )
                l_e := jvcN73970
            l_logUtil := LogUtil_jcls():getInstance_0()
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            l_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_UPDATE, l_e )
                ELSE
                    Break( jvcN73970 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getPoint_2(l_x, l_y) CLASS PlayerGameNotificationHud
        Self:f_point := CustomGPoint_jcls():getInstance3_2( 0, 0 )
        Self:f_point:setX_1( l_x )
        Self:f_point:setY_1( l_y )
        RETURN Self:f_point

    
METHOD add_4(l_string, l_seconds, l_basicColor, l_permanent) CLASS PlayerGameNotificationHud
        IF l_permanent:booleanValue_0()
            IF ( ! JR_Eq( Self:f_lastString, l_string ) )
                Self:f_lastString := l_string
                Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_PERMANENT_GAME_NOTIFICATION ):append_1( l_string ):toString_0(), Self, Self:f_commonStrings:f_ADD )
            ENDIF
            Self:f_permanentGameNotification:add_3( l_string, l_seconds, l_basicColor )
            Self:f_circularIndexUtil:setSize_1( Self:f_permanentGameNotification:getSize_0() )
        ELSE
            Self:f_gameNotification:add_3( l_string, l_seconds, l_basicColor )
        ENDIF
    RETURN NIL

    
METHOD processTick_0() CLASS PlayerGameNotificationHud
   LOCAL l_gameAdState
        IF Self:f_timeDelayHelper:isTime_1( Self:f_gameTickTimeDelayHelper:f_startTime )
            l_gameAdState := GameAdStateFactory_jcls():getInstance_0():getCurrentInstance_0()
            IF l_gameAdState:isShowingAtLocation_1( ::getLocation_0() )
                Self:f_offsetY := JR_I32( - ( 54 ) )
            ELSE
                Self:f_offsetY := 0
            ENDIF
            IF ( Self:f_gameNotification:getSize_0() > 0 )
                ::setAndRemove_0()
            ELSEIF ( Self:f_permanentGameNotification:getSize_0() > 0 )
                ::setNextUnremoveable_0()
            ELSE
                Self:f_string := Self:f_EMPTY_STRING
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD setAndRemove_0() CLASS PlayerGameNotificationHud
        Self:f_string := Self:f_gameNotification:f_stringList:removeAt_1( 0 )
        Self:f_processor := Self:f_setAndRemoveProcessor
    RETURN NIL

    
METHOD setAndRemoveProcess_0() CLASS PlayerGameNotificationHud
   LOCAL l_time, l_iTime
        ::setX_1( hb_bitShift( (JR_I32( Self:f_displayInfo:getLastWidth_0() - Self:f_width )), - hb_bitAnd( 1, 31 ) ) )
        Self:f_point:setX_1( ::getX_0() )
        Self:f_point:setY_1( ::getY_0() )
        l_time := Self:f_gameNotification:f_timeList:removeAt_1( 0 )
        l_iTime := JR_I32( l_time:intValue_0() * 1000 )
        IF ( l_iTime == 0 )
            l_iTime := 500
        ENDIF
        Self:f_timeDelayHelper:f_delay := l_iTime
        ::setBasicColorP_1( Self:f_gameNotification:f_colorList:removeAt_1( 0 ) )
    RETURN NIL

    
METHOD setNextUnremoveable_0() CLASS PlayerGameNotificationHud
   LOCAL l_index
        l_index := Self:f_circularIndexUtil:getIndex_0()
        Self:f_string := Self:f_permanentGameNotification:f_stringList:f_objectArray[ l_index + 1 ]
        Self:f_processor := Self:f_nextUnremoveableProcessor
    RETURN NIL

    
METHOD setNextUnremoveableProcess_0() CLASS PlayerGameNotificationHud
   LOCAL l_index, l_time
        l_index := Self:f_circularIndexUtil:getIndex_0()
        ::setX_1( hb_bitShift( (JR_I32( Self:f_displayInfo:getLastWidth_0() - Self:f_width )), - hb_bitAnd( 1, 31 ) ) )
        Self:f_point:setX_1( ::getX_0() )
        Self:f_point:setY_1( ::getY_0() )
        l_time := Self:f_permanentGameNotification:f_timeList:f_objectArray[ l_index + 1 ]
        Self:f_timeDelayHelper:f_delay := JR_I32( l_time:intValue_0() * 1000 )
        ::setBasicColorP_1( Self:f_permanentGameNotification:f_colorList:f_objectArray[ l_index + 1 ] )
        Self:f_circularIndexUtil:next_0()
    RETURN NIL

    
METHOD clear_0() CLASS PlayerGameNotificationHud
        Self:f_gameNotification:clear_0()
        Self:f_permanentGameNotification:clear_0()
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS PlayerGameNotificationHud
        Self:f_myFontProcessor:process_1( l_graphics )
        ::GameNotificationHud:paintString_2( l_graphics, Self:f_string )
    RETURN NIL



