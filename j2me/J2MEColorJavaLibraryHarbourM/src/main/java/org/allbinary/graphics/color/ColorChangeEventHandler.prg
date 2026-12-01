// Generated Code Do Not Modify
// package org.allbinary.graphics.color
#include "hbclass.ch"

CREATE CLASS ColorChangeEventHandler INHERIT BasicEventHandler
   METHOD initFields_ColorChangeEventHandler()
   METHOD jinit_ColorChangeEventHandler_0()
ENDCLASS

CREATE CLASS ColorChangeEventHandler_jstatics
   VAR f_eventHandler
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ColorChangeEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorChangeEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorChangeEventHandler_jstatics
    ::f_eventHandler := ColorChangeEventHandler():jinit_ColorChangeEventHandler_0()
   RETURN Self

METHOD initFields_ColorChangeEventHandler() CLASS ColorChangeEventHandler
   ColorChangeEventHandler_jcls()
   RETURN Self

    
METHOD jinit_ColorChangeEventHandler_0() CLASS ColorChangeEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_ColorChangeEventHandler()
   RETURN Self

    
METHOD getInstance_0() CLASS ColorChangeEventHandler_jstatics
        RETURN ColorChangeEventHandler_jcls():f_eventHandler



