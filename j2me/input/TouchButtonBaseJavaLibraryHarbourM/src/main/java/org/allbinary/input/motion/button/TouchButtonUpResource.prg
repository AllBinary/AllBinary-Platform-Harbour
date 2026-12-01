// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonUpResource INHERIT TouchButtonResource
   METHOD initFields_TouchButtonUpResource()
   METHOD jinit_TouchButtonUpResource_0()
ENDCLASS

CREATE CLASS TouchButtonUpResource_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TouchButtonUpResource_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonUpResource_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonUpResource_jstatics
    ::f_instance := TouchButtonUpResource():jinit_TouchButtonUpResource_0()
   RETURN Self

METHOD initFields_TouchButtonUpResource() CLASS TouchButtonUpResource
   TouchButtonUpResource_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS TouchButtonUpResource_jstatics
        RETURN TouchButtonUpResource_jcls():f_instance

    
METHOD jinit_TouchButtonUpResource_0() CLASS TouchButtonUpResource
        ::TouchButtonResource:jinit_TouchButtonResource_2( e"/touch_button_up_arrow_64_by_64.png", e"/touch_button_up_arrow_hint_64_by_64.png" )
        ::initFields_TouchButtonUpResource()
   RETURN Self



