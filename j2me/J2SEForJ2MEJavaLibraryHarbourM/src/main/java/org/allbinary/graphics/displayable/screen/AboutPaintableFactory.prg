// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable.screen
#include "hbclass.ch"

CREATE CLASS AboutPaintableFactory INHERIT JObject
   VAR f_paintableArray
   METHOD initFields_AboutPaintableFactory()
   METHOD jinit_AboutPaintableFactory_0()
ENDCLASS

CREATE CLASS AboutPaintableFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AboutPaintableFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AboutPaintableFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AboutPaintableFactory_jstatics
    ::f_instance := AboutPaintableFactory():jinit_AboutPaintableFactory_0()
   RETURN Self

METHOD initFields_AboutPaintableFactory() CLASS AboutPaintableFactory
   AboutPaintableFactory_jcls()
    ::f_paintableArray := { NullPaintable_jcls():getInstance_0() }
   RETURN Self

    
METHOD getInstance_0() CLASS AboutPaintableFactory_jstatics
        RETURN AboutPaintableFactory_jcls():f_instance

    
METHOD jinit_AboutPaintableFactory_0() CLASS AboutPaintableFactory
   LOCAL l_INFO, l_DEVELOPERS
   ::JObject:jinit_JObject_0()
   ::initFields_AboutPaintableFactory()
        l_INFO := { e"Built with the", e"AllBinary Platform", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, e"Comments or Questions:", e"support@allbinary.com" }
        l_DEVELOPERS := { e"Developed By:", e"Travis Berthelot" }
        Self:f_paintableArray := AboutPaintable_jcls():getInstance_2( l_INFO, l_DEVELOPERS ):getPaintableArrayInstance_0()
   RETURN Self



