// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS NullDisplayable INHERIT Canvas
   VAR f_baseGameStatistics
   METHOD initFields_NullDisplayable()
   METHOD jinit_NullDisplayable_0()
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS NullDisplayable_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NullDisplayable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullDisplayable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullDisplayable_jstatics
    ::f_SINGLETON := NullDisplayable():jinit_NullDisplayable_0()
   RETURN Self

METHOD initFields_NullDisplayable() CLASS NullDisplayable
   NullDisplayable_jcls()
    ::f_baseGameStatistics := GameStatisticsFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS NullDisplayable_jstatics
        RETURN NullDisplayable_jcls():f_SINGLETON

    
METHOD jinit_NullDisplayable_0() CLASS NullDisplayable
   ::Canvas:jinit_Canvas_0()
   ::initFields_NullDisplayable()
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS NullDisplayable
        Self:f_baseGameStatistics:nextRefresh_0()
    RETURN NIL



