// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include "hbclass.ch"

CREATE CLASS ABStringComponent INHERIT JObject
   METHOD initFields_ABStringComponent()
   METHOD getBackgroundBasicColor_0()
   METHOD jinit_ABStringComponent_2(l_backgroundBasicColor, l_foregroundBasicColor)
   METHOD getForegroundBasicColor_0()
   METHOD setForegroundBasicColor_1(l_foregroundBasicColor)
ENDCLASS

CREATE CLASS ABStringComponent_jstatics
   VAR f_NULL_STRING_COMPONENT
   METHOD jclinit()
ENDCLASS

FUNCTION ABStringComponent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ABStringComponent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ABStringComponent_jstatics
    ::f_NULL_STRING_COMPONENT := ABStringComponent():jinit_ABStringComponent_2( BasicColorFactory_jcls():getInstance_0():f_BLACK, BasicColorFactory_jcls():getInstance_0():f_WHITE )
   RETURN Self

METHOD initFields_ABStringComponent() CLASS ABStringComponent
   ABStringComponent_jcls()
   RETURN Self

    
METHOD getBackgroundBasicColor_0() CLASS ABStringComponent
        RETURN BasicColorFactory_jcls():getInstance_0():f_WHITE

    
METHOD jinit_ABStringComponent_2(l_backgroundBasicColor, l_foregroundBasicColor) CLASS ABStringComponent
   ::JObject:jinit_JObject_0()
   ::initFields_ABStringComponent()
   RETURN Self

    
METHOD getForegroundBasicColor_0() CLASS ABStringComponent
        RETURN BasicColorFactory_jcls():getInstance_0():f_WHITE

    
METHOD setForegroundBasicColor_1(l_foregroundBasicColor) CLASS ABStringComponent
    RETURN NIL



