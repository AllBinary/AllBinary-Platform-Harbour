// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.hud.basic.health
#include "hbclass.ch"

CREATE CLASS HealthHudWidget INHERIT BasicHud
   VAR f_healthScale INIT 0
   VAR f_animationInterface
   VAR f_healthInterface
   VAR f_max INIT 0
   VAR f_xArray
   VAR f_gameTickTimeDelayHelper
   VAR f_timeDelayHelper
   VAR f_slowBeatTimeDelayHelper
   VAR f_mediumBeatTimeDelayHelper
   VAR f_fastBeatTimeDelayHelper
   METHOD initFields_HealthHudWidget()
   METHOD jifaces()
   METHOD jinit_HealthHudWidget_4(l_animationInterface, l_healthInterface, l_location, l_direction)
   METHOD update_0()
   METHOD setX_1(l_x)
   METHOD onHealthChange_0()
   METHOD paint_1(l_graphics)
   METHOD paintThreed_1(l_graphics)
ENDCLASS

CREATE CLASS HealthHudWidget_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HealthHudWidget_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HealthHudWidget_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HealthHudWidget_jstatics
   RETURN Self

METHOD initFields_HealthHudWidget() CLASS HealthHudWidget
   HealthHudWidget_jcls()
    ::f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory_jcls():getInstance_0()
    ::f_timeDelayHelper := NoTimeDelayHelper_jcls():f_SINGLETON
    ::f_slowBeatTimeDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 1280 )
    ::f_mediumBeatTimeDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 640 )
    ::f_fastBeatTimeDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 320 )
   RETURN Self

METHOD jifaces() CLASS HealthHudWidget
   RETURN " PaintableInterface HealthListenerInterface " + ::BasicHud:jifaces()

    
METHOD jinit_HealthHudWidget_4(l_animationInterface, l_healthInterface, l_location, l_direction) CLASS HealthHudWidget
        ::BasicHud:jinit_BasicHud_4( l_location, l_direction, 2, BasicColorFactory_jcls():getInstance_0():f_WHITE )
        ::initFields_HealthHudWidget()
        Self:f_animationInterface := l_animationInterface
        Self:f_healthInterface := l_healthInterface
        Self:f_healthInterface:addListener_1( Self )
        Self:f_healthScale := JR_I32( (JR_IDiv( Self:f_healthInterface:getMaxHealth_0(), 6 )) + 1 )
        ::onHealthChange_0()
        Self:f_updateMaxWidth := JR_I32( l_healthInterface:getMaxHealth_0() * 16 )
        Self:f_updateMaxHeight := 16
        Self:f_xArray := JR_NewArray( 30, 0 )
        ::update_0()
   RETURN Self

    
METHOD update_0() CLASS HealthHudWidget
   LOCAL l_index, jvforN70188
        IF ( Self:f_xArray != NIL )
            l_index := 0
            jvforN70188 := .T.
            DO WHILE IIF( jvforN70188, ( jvforN70188 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( Self:f_xArray ) ) )
                Self:f_xArray[ l_index + 1 ] := JR_I32( ::getX_0() + (JR_I32( l_index * 16 )) )
            ENDDO
        ENDIF
    RETURN NIL

    
METHOD setX_1(l_x) CLASS HealthHudWidget
        ::BasicHud:setX_1( l_x )
        ::update_0()
    RETURN NIL

    
METHOD onHealthChange_0() CLASS HealthHudWidget
        Self:f_max := (JR_IDiv( Self:f_healthInterface:getHealth_0(), Self:f_healthScale ))
        Self:f_timeDelayHelper := NoTimeDelayHelper_jcls():f_SINGLETON
        IF ( ( Self:f_max <= 1 ) .AND. Self:f_healthInterface:isAlive_0() )
            Self:f_max := 1
            IF ( JR_I32( Self:f_healthScale - Self:f_healthInterface:getHealth_0() ) > JR_IDiv( (JR_I32( Self:f_healthScale * 2 )), 3 ) )
                Self:f_timeDelayHelper := Self:f_slowBeatTimeDelayHelper
            ELSEIF ( JR_I32( Self:f_healthScale - Self:f_healthInterface:getHealth_0() ) > JR_IDiv( Self:f_healthScale, 3 ) )
                Self:f_timeDelayHelper := Self:f_mediumBeatTimeDelayHelper
            ELSE
                Self:f_timeDelayHelper := Self:f_fastBeatTimeDelayHelper
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS HealthHudWidget
   LOCAL l_index, jvforN71182
        Self:f_myFontProcessor:process_1( l_graphics )
        l_index := 0
        jvforN71182 := .T.
        DO WHILE IIF( jvforN71182, ( jvforN71182 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Self:f_max ) )
            IF Self:f_timeDelayHelper:isTime_1( Self:f_gameTickTimeDelayHelper:f_startTime )
                Self:f_animationInterface:paintXY_3( l_graphics, Self:f_xArray[ l_index + 1 ], ::getY_0() )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD paintThreed_1(l_graphics) CLASS HealthHudWidget
    RETURN NIL



