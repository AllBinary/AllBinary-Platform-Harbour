// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.hud.basic.score
#include "hbclass.ch"

CREATE CLASS ScoreHudWidget INHERIT NumberStringHud
   METHOD initFields_ScoreHudWidget()
   METHOD jinit_ScoreHudWidget_5(l_maxscore, l_location, l_direction, l_bufferZone, l_basicColor)
   METHOD updateMeasurement_1(l_graphics)
ENDCLASS

CREATE CLASS ScoreHudWidget_jstatics
   METHOD jclinit()
   METHOD getInstance_3(l_maxscore, l_location, l_direction)
ENDCLASS

FUNCTION ScoreHudWidget_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScoreHudWidget_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScoreHudWidget_jstatics
   RETURN Self

METHOD initFields_ScoreHudWidget() CLASS ScoreHudWidget
   ScoreHudWidget_jcls()
   RETURN Self

    
METHOD getInstance_3(l_maxscore, l_location, l_direction) CLASS ScoreHudWidget_jstatics
        RETURN ScoreHudWidget():jinit_ScoreHudWidget_5( l_maxscore, l_location, l_direction, 2, BasicColorFactory_jcls():getInstance_0():f_GREY )

    
METHOD jinit_ScoreHudWidget_5(l_maxscore, l_location, l_direction, l_bufferZone, l_basicColor) CLASS ScoreHudWidget
        ::NumberStringHud:jinit_NumberStringHud_6( e"Pts ", l_maxscore, l_location, l_direction, l_bufferZone, l_basicColor )
        ::initFields_ScoreHudWidget()
        Self:f_updateMaxHeight := 14
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS ScoreHudWidget
   LOCAL l_font
        l_font := l_graphics:getFont_0()
        Self:f_updateMaxWidth := JR_I32( l_font:getSize_0() * 5 )
        ::NumberStringHud:updateMeasurement_1( l_graphics )
    RETURN NIL



