// Generated Code Do Not Modify
// package org.allbinary.graphics.paint
#include "hbclass.ch"

CREATE CLASS PaintableFactory INHERIT JObject
   METHOD initFields_PaintableFactory()
   METHOD jinit_PaintableFactory_0()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS PaintableFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaintableFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaintableFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaintableFactory_jstatics
   RETURN Self

METHOD initFields_PaintableFactory() CLASS PaintableFactory
   PaintableFactory_jcls()
   RETURN Self

METHOD jinit_PaintableFactory_0() CLASS PaintableFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PaintableFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS PaintableFactory
        RETURN NullPaintable_jcls():getInstance_0()



