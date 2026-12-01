// Generated Code Do Not Modify
// package org.allbinary.graphics.paint
#include "hbclass.ch"

CREATE CLASS StatePaintableFactory INHERIT JObject
   METHOD initFields_StatePaintableFactory()
   METHOD jinit_StatePaintableFactory_0()
ENDCLASS

CREATE CLASS StatePaintableFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION StatePaintableFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StatePaintableFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StatePaintableFactory_jstatics
    ::f_instance := StatePaintable():jinit_StatePaintable_0()
   RETURN Self

METHOD initFields_StatePaintableFactory() CLASS StatePaintableFactory
   StatePaintableFactory_jcls()
   RETURN Self

METHOD jinit_StatePaintableFactory_0() CLASS StatePaintableFactory
   ::JObject:jinit_JObject_0()
   ::initFields_StatePaintableFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS StatePaintableFactory_jstatics
        RETURN StatePaintableFactory_jcls():f_instance



