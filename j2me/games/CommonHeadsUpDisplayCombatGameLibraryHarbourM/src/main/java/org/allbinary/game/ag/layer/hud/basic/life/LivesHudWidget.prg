// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.hud.basic.life
#include "hbclass.ch"

CREATE CLASS LivesHudWidget INHERIT BasicHud
   VAR f_lifeInterface
   VAR f_xArray
   VAR f_animationInterface
   METHOD initFields_LivesHudWidget()
   METHOD jifaces()
   METHOD jinit_LivesHudWidget_4(l_animationInterface, l_lifeInterface, l_location, l_direction)
   METHOD updateMeasurement_1(l_graphics)
   METHOD onDisplayChangeEvent_1(l_displayChangeEvent)
   METHOD setX_1(l_x)
   METHOD paint_1(l_graphics)
   METHOD paintThreed_1(l_graphics)
   METHOD getLifeInterface_0()
ENDCLASS

CREATE CLASS LivesHudWidget_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LivesHudWidget_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LivesHudWidget_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LivesHudWidget_jstatics
   RETURN Self

METHOD initFields_LivesHudWidget() CLASS LivesHudWidget
   LivesHudWidget_jcls()
   RETURN Self

METHOD jifaces() CLASS LivesHudWidget
   RETURN " PaintableInterface " + ::BasicHud:jifaces()

    
METHOD jinit_LivesHudWidget_4(l_animationInterface, l_lifeInterface, l_location, l_direction) CLASS LivesHudWidget
   LOCAL l_size
        ::BasicHud:jinit_BasicHud_4( l_location, l_direction, 2, BasicColorFactory_jcls():getInstance_0():f_WHITE )
        ::initFields_LivesHudWidget()
        Self:f_lifeInterface := l_lifeInterface
        l_size := ::getLifeInterface_0():getMaxlives_0()
        Self:f_xArray := JR_NewArray( l_size, 0 )
        Self:f_animationInterface := l_animationInterface
        Self:f_updateMaxWidth := JR_I32( Self:f_lifeInterface:getMaxlives_0() * 16 )
        Self:f_updateMaxHeight := 16
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS LivesHudWidget
   LOCAL l_maxLives, l_index, jvforN69814
        ::BasicHud:updateMeasurement_1( l_graphics )
        l_maxLives := ::getLifeInterface_0():getMaxlives_0()
        l_index := 0
        jvforN69814 := .T.
        DO WHILE IIF( jvforN69814, ( jvforN69814 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_maxLives ) )
            Self:f_xArray[ l_index + 1 ] := JR_I32( ::getX_0() + (JR_I32( l_index * 16 )) )
        ENDDO
    RETURN NIL

    
METHOD onDisplayChangeEvent_1(l_displayChangeEvent) CLASS LivesHudWidget
        ::BasicHud:onDisplayChangeEvent_1( l_displayChangeEvent )
        Self:f_myFontProcessor := Self:f_updateMyFontProcessor
    RETURN NIL

    
METHOD setX_1(l_x) CLASS LivesHudWidget
        ::BasicHud:setX_1( l_x )
        Self:f_myFontProcessor := Self:f_updateMyFontProcessor
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS LivesHudWidget
   LOCAL l_index
        Self:f_myFontProcessor:process_1( l_graphics )
        l_index := ::getLifeInterface_0():get_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            Self:f_animationInterface:paintXY_3( l_graphics, Self:f_xArray[ l_index + 1 ], ::getY_0() )
        ENDDO
    RETURN NIL

    
METHOD paintThreed_1(l_graphics) CLASS LivesHudWidget
    RETURN NIL

    
METHOD getLifeInterface_0() CLASS LivesHudWidget
        RETURN Self:f_lifeInterface



