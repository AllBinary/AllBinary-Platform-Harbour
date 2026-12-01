// Generated Code Do Not Modify
// package org.allbinary.midlet
#include "hbclass.ch"

CREATE CLASS MidletFactoryInterface INHERIT JObject
   METHOD initFields_MidletFactoryInterface()
   METHOD jinit_MidletFactoryInterface_0()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS MidletFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MidletFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MidletFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MidletFactoryInterface_jstatics
   RETURN Self

METHOD initFields_MidletFactoryInterface() CLASS MidletFactoryInterface
   MidletFactoryInterface_jcls()
   RETURN Self

METHOD jinit_MidletFactoryInterface_0() CLASS MidletFactoryInterface
   ::JObject:jinit_JObject_0()
   ::initFields_MidletFactoryInterface()
   RETURN Self

    
METHOD getInstance_0() CLASS MidletFactoryInterface
        RETURN AllBinaryMidlet_jcls():getNullInstance_0()



