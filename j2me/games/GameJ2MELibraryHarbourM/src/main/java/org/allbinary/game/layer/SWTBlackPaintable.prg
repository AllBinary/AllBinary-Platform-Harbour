// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS SWTBlackPaintable INHERIT Paintable
   VAR f_basicSetColorUtil
   VAR f_BLACK
   METHOD initFields_SWTBlackPaintable()
   METHOD jinit_SWTBlackPaintable_0()
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS SWTBlackPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SWTBlackPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SWTBlackPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SWTBlackPaintable_jstatics
   RETURN Self

METHOD initFields_SWTBlackPaintable() CLASS SWTBlackPaintable
   SWTBlackPaintable_jcls()
    ::f_basicSetColorUtil := BasicColorSetUtil_jcls():getInstance_0()
    ::f_BLACK := BasicColorFactory_jcls():getInstance_0():f_BLACK
   RETURN Self

METHOD jinit_SWTBlackPaintable_0() CLASS SWTBlackPaintable
   ::Paintable:jinit_Paintable_0()
   ::initFields_SWTBlackPaintable()
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS SWTBlackPaintable
        Self:f_basicSetColorUtil:setBasicColorP_2( l_graphics, Self:f_BLACK )
    RETURN NIL



