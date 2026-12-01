// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable.screen
#include "hbclass.ch"

CREATE CLASS FullScreenPaintableFactory INHERIT JObject
   VAR f_paintable
   MESSAGE initFields_FullScreenPaintableFactory METHOD jm1()
   METHOD jinit_FullScreenPaintableFactory_0()
ENDCLASS

CREATE CLASS FullScreenPaintableFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION FullScreenPaintableFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FullScreenPaintableFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FullScreenPaintableFactory_jstatics
    ::f_instance := FullScreenPaintableFactory():jinit_FullScreenPaintableFactory_0()
   RETURN Self

METHOD jm1() CLASS FullScreenPaintableFactory
   FullScreenPaintableFactory_jcls()
    ::f_paintable := FullScreenPaintable_jcls():getInstance_0()
   RETURN Self

METHOD jinit_FullScreenPaintableFactory_0() CLASS FullScreenPaintableFactory
   ::JObject:jinit_JObject_0()
   ::initFields_FullScreenPaintableFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS FullScreenPaintableFactory_jstatics
        RETURN FullScreenPaintableFactory_jcls():f_instance



