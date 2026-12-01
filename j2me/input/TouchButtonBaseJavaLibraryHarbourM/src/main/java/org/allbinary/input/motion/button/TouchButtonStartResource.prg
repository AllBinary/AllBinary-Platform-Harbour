// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonStartResource INHERIT TouchButtonResource
   METHOD initFields_TouchButtonStartResource()
   METHOD jinit_TouchButtonStartResource_0()
ENDCLASS

CREATE CLASS TouchButtonStartResource_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TouchButtonStartResource_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonStartResource_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonStartResource_jstatics
    ::f_instance := TouchButtonStartResource():jinit_TouchButtonStartResource_0()
   RETURN Self

METHOD initFields_TouchButtonStartResource() CLASS TouchButtonStartResource
   TouchButtonStartResource_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS TouchButtonStartResource_jstatics
        RETURN TouchButtonStartResource_jcls():f_instance

    
METHOD jinit_TouchButtonStartResource_0() CLASS TouchButtonStartResource
        ::TouchButtonResource:jinit_TouchButtonResource_2( e"/touch_button_start_64_by_64.png", e"/touch_button_start_hint_64_by_64.png" )
        ::initFields_TouchButtonStartResource()
   RETURN Self



