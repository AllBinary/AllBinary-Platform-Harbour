// Generated Code Do Not Modify
// package org.allbinary.graphics.color
#include "hbclass.ch"

CREATE CLASS ColorChangeEvent INHERIT AllBinaryEventObject
   VAR f_basicColor
   METHOD initFields_ColorChangeEvent()
   METHOD jinit_ColorChangeEvent_1(l_anyType)
   METHOD setBasicColorP_1(l_basicColor)
   METHOD getBasicColorP_0()
ENDCLASS

CREATE CLASS ColorChangeEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ColorChangeEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorChangeEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorChangeEvent_jstatics
   RETURN Self

METHOD initFields_ColorChangeEvent() CLASS ColorChangeEvent
   ColorChangeEvent_jcls()
    ::f_basicColor := BasicColorFactory_jcls():getInstance_0():f_WHITE
   RETURN Self

    
METHOD jinit_ColorChangeEvent_1(l_anyType) CLASS ColorChangeEvent
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( l_anyType )
        ::initFields_ColorChangeEvent()
   RETURN Self

    
METHOD setBasicColorP_1(l_basicColor) CLASS ColorChangeEvent
        Self:f_basicColor := l_basicColor
    RETURN NIL

    
METHOD getBasicColorP_0() CLASS ColorChangeEvent
        RETURN Self:f_basicColor



