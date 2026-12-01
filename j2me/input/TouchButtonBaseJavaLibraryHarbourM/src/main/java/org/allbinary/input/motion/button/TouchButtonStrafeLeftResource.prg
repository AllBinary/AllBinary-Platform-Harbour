// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonStrafeLeftResource INHERIT TouchButtonResource
   MESSAGE initFields_TouchButtonStrafeLeftResource METHOD jm1()
   MESSAGE jinit_TouchButtonStrafeLeftResource_0 METHOD jm2()
ENDCLASS

CREATE CLASS TouchButtonStrafeLeftResource_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TouchButtonStrafeLeftResource_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonStrafeLeftResource_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonStrafeLeftResource_jstatics
    ::f_instance := TouchButtonStrafeLeftResource():jinit_TouchButtonStrafeLeftResource_0()
   RETURN Self

METHOD jm1() CLASS TouchButtonStrafeLeftResource
   TouchButtonStrafeLeftResource_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS TouchButtonStrafeLeftResource_jstatics
        RETURN TouchButtonStrafeLeftResource_jcls():f_instance

    
METHOD jm2() CLASS TouchButtonStrafeLeftResource
        ::TouchButtonResource:jinit_TouchButtonResource_2( e"/touch_button_strafe_left_arrow_64_by_64.png", e"/touch_button_strafe_left_arrow_hint_64_by_64.png" )
        ::initFields_TouchButtonStrafeLeftResource()
   RETURN Self



