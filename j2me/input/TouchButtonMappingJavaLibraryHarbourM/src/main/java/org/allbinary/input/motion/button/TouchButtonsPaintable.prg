// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonsPaintable INHERIT Paintable
   VAR f_foregroundBasicColor
   VAR f_foregroundColor INIT 0
   VAR f_basicSetColorUtil
   VAR f_touchButtonFactory
   METHOD initFields_TouchButtonsPaintable()
   METHOD jinit_TouchButtonsPaintable_1(l_basicColor)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS TouchButtonsPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TouchButtonsPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonsPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonsPaintable_jstatics
   RETURN Self

METHOD initFields_TouchButtonsPaintable() CLASS TouchButtonsPaintable
   TouchButtonsPaintable_jcls()
    ::f_basicSetColorUtil := BasicColorSetUtil_jcls():getInstance_0()
    ::f_touchButtonFactory := TouchButtonFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_TouchButtonsPaintable_1(l_basicColor) CLASS TouchButtonsPaintable
   ::Paintable:jinit_Paintable_0()
   ::initFields_TouchButtonsPaintable()
        Self:f_foregroundBasicColor := l_basicColor
        Self:f_foregroundColor := l_basicColor:intValue_0()
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS TouchButtonsPaintable
   LOCAL l_list, l_touchButton, l_index
        l_list := Self:f_touchButtonFactory:getList_0()
        Self:f_basicSetColorUtil:setBasicColorP3_3( l_graphics, Self:f_foregroundBasicColor, Self:f_foregroundColor )
        l_touchButton := NIL
        l_index := l_list:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_touchButton := l_list:f_objectArray[ l_index + 1 ]
            l_touchButton:paint_1( l_graphics )
        ENDDO
        l_index := l_list:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_touchButton := l_list:f_objectArray[ l_index + 1 ]
            l_touchButton:paintHint_1( l_graphics )
        ENDDO
    RETURN NIL



