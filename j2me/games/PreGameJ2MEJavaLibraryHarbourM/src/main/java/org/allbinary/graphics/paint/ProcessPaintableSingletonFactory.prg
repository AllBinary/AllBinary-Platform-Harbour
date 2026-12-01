// Generated Code Do Not Modify
// package org.allbinary.graphics.paint
#include "hbclass.ch"

CREATE CLASS ProcessPaintableSingletonFactory INHERIT JObject
   MESSAGE initFields_ProcessPaintableSingletonFactory METHOD jm1()
   MESSAGE jinit_ProcessPaintableSingletonFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS ProcessPaintableSingletonFactory_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ProcessPaintableSingletonFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProcessPaintableSingletonFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProcessPaintableSingletonFactory_jstatics
    ::f_SINGLETON := ProcessPaintable():jinit_ProcessPaintable_0()
   RETURN Self

METHOD jm1() CLASS ProcessPaintableSingletonFactory
   ProcessPaintableSingletonFactory_jcls()
   RETURN Self

    
METHOD jm2() CLASS ProcessPaintableSingletonFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ProcessPaintableSingletonFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ProcessPaintableSingletonFactory_jstatics
        RETURN ProcessPaintableSingletonFactory_jcls():f_SINGLETON



