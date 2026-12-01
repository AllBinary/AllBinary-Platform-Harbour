// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.hud.basic.score
#include "hbclass.ch"

CREATE CLASS ScoreableAddOnlyForHud INHERIT Scoreable
   VAR f_scoreHudWidget
   METHOD initFields_ScoreableAddOnlyForHud()
   METHOD jinit_ScoreableAddOnlyForHud_1(l_scoreVectorGraphic)
   METHOD removePoints_1(l_points)
   METHOD addPoints_1(l_points)
   METHOD getScoreHudWidget_0()
ENDCLASS

CREATE CLASS ScoreableAddOnlyForHud_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScoreableAddOnlyForHud_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScoreableAddOnlyForHud_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScoreableAddOnlyForHud_jstatics
   RETURN Self

METHOD initFields_ScoreableAddOnlyForHud() CLASS ScoreableAddOnlyForHud
   ScoreableAddOnlyForHud_jcls()
   RETURN Self

    
METHOD jinit_ScoreableAddOnlyForHud_1(l_scoreVectorGraphic) CLASS ScoreableAddOnlyForHud
        ::Scoreable:jinit_Scoreable_1( 0 )
        ::initFields_ScoreableAddOnlyForHud()
        Self:f_scoreHudWidget := l_scoreVectorGraphic
        ::getScoreHudWidget_0():set_1( 0 )
   RETURN Self

    
METHOD removePoints_1(l_points) CLASS ScoreableAddOnlyForHud
    RETURN NIL

    
METHOD addPoints_1(l_points) CLASS ScoreableAddOnlyForHud
        ::Scoreable:addPoints_1( l_points )
        ::getScoreHudWidget_0():add_1( l_points )
    RETURN NIL

    
METHOD getScoreHudWidget_0() CLASS ScoreableAddOnlyForHud
        RETURN Self:f_scoreHudWidget



