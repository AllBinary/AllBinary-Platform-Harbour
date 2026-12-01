// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonBlankResource INHERIT TouchButtonResource
   METHOD initFields_TouchButtonBlankResource()
   METHOD jinit_TouchButtonBlankResource_0()
ENDCLASS

CREATE CLASS TouchButtonBlankResource_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TouchButtonBlankResource_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonBlankResource_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonBlankResource_jstatics
    ::f_instance := TouchButtonBlankResource():jinit_TouchButtonBlankResource_0()
   RETURN Self

METHOD initFields_TouchButtonBlankResource() CLASS TouchButtonBlankResource
   TouchButtonBlankResource_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS TouchButtonBlankResource_jstatics
        RETURN TouchButtonBlankResource_jcls():f_instance

    
METHOD jinit_TouchButtonBlankResource_0() CLASS TouchButtonBlankResource
        ::TouchButtonResource:jinit_TouchButtonResource_2( e"/touch_button_64_by_64.png", e"/touch_button_hint_64_by_64.png" )
        ::initFields_TouchButtonBlankResource()
   RETURN Self



