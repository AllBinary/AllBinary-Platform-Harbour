// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonGenericActionResource INHERIT TouchButtonResource
   MESSAGE initFields_TouchButtonGenericActionResource METHOD jm1()
   MESSAGE jinit_TouchButtonGenericActionResource_0 METHOD jm2()
ENDCLASS

CREATE CLASS TouchButtonGenericActionResource_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TouchButtonGenericActionResource_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonGenericActionResource_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonGenericActionResource_jstatics
    ::f_instance := TouchButtonGenericActionResource():jinit_TouchButtonGenericActionResource_0()
   RETURN Self

METHOD jm1() CLASS TouchButtonGenericActionResource
   TouchButtonGenericActionResource_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS TouchButtonGenericActionResource_jstatics
        RETURN TouchButtonGenericActionResource_jcls():f_instance

    
METHOD jm2() CLASS TouchButtonGenericActionResource
        ::TouchButtonResource:jinit_TouchButtonResource_2( e"/touch_button_generic_action_64_by_64.png", e"/touch_button_generic_action_hint_64_by_64.png" )
        ::initFields_TouchButtonGenericActionResource()
   RETURN Self



