// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonFireResource INHERIT TouchButtonResource
   METHOD initFields_TouchButtonFireResource()
   METHOD jinit_TouchButtonFireResource_0()
ENDCLASS

CREATE CLASS TouchButtonFireResource_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TouchButtonFireResource_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonFireResource_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonFireResource_jstatics
    ::f_instance := TouchButtonFireResource():jinit_TouchButtonFireResource_0()
   RETURN Self

METHOD initFields_TouchButtonFireResource() CLASS TouchButtonFireResource
   TouchButtonFireResource_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS TouchButtonFireResource_jstatics
        RETURN TouchButtonFireResource_jcls():f_instance

    
METHOD jinit_TouchButtonFireResource_0() CLASS TouchButtonFireResource
        ::TouchButtonResource:jinit_TouchButtonResource_2( e"/touch_button_fire_64_by_64.png", e"/touch_button_fire_hint_64_by_64.png" )
        ::initFields_TouchButtonFireResource()
   RETURN Self



