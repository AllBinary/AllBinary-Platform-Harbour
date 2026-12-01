// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonDownResource INHERIT TouchButtonResource
   METHOD initFields_TouchButtonDownResource()
   METHOD jinit_TouchButtonDownResource_0()
ENDCLASS

CREATE CLASS TouchButtonDownResource_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TouchButtonDownResource_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonDownResource_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonDownResource_jstatics
    ::f_instance := TouchButtonDownResource():jinit_TouchButtonDownResource_0()
   RETURN Self

METHOD initFields_TouchButtonDownResource() CLASS TouchButtonDownResource
   TouchButtonDownResource_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS TouchButtonDownResource_jstatics
        RETURN TouchButtonDownResource_jcls():f_instance

    
METHOD jinit_TouchButtonDownResource_0() CLASS TouchButtonDownResource
        ::TouchButtonResource:jinit_TouchButtonResource_2( e"/touch_button_down_arrow_64_by_64.png", e"/touch_button_down_arrow_hint_64_by_64.png" )
        ::initFields_TouchButtonDownResource()
   RETURN Self



