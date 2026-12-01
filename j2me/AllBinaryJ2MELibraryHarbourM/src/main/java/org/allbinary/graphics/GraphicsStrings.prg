// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS GraphicsStrings INHERIT JObject
   VAR f_ANIMATION
   VAR f_ANGLE
   VAR f_MOVEMENT_ANGLE
   VAR f_ROTATION
   VAR f_OPACITY
   VAR f_HTML
   VAR f_WIDTH
   VAR f_HEIGHT
   METHOD initFields_GraphicsStrings()
   METHOD jinit_GraphicsStrings_0()
ENDCLASS

CREATE CLASS GraphicsStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GraphicsStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GraphicsStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GraphicsStrings_jstatics
    ::f_instance := GraphicsStrings():jinit_GraphicsStrings_0()
   RETURN Self

METHOD initFields_GraphicsStrings() CLASS GraphicsStrings
   GraphicsStrings_jcls()
    ::f_ANIMATION := e"animation"
    ::f_ANGLE := e"angle"
    ::f_MOVEMENT_ANGLE := e"movement_angle"
    ::f_ROTATION := e"rotation"
    ::f_OPACITY := e"opacity"
    ::f_HTML := e"HTML"
    ::f_WIDTH := e"width"
    ::f_HEIGHT := e"height"
   RETURN Self

METHOD jinit_GraphicsStrings_0() CLASS GraphicsStrings
   ::JObject:jinit_JObject_0()
   ::initFields_GraphicsStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS GraphicsStrings_jstatics
        RETURN GraphicsStrings_jcls():f_instance



