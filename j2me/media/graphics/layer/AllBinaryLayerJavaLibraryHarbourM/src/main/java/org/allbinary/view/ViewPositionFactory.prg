// Generated Code Do Not Modify
// package org.allbinary.view
#include "hbclass.ch"

CREATE CLASS ViewPositionFactory INHERIT JObject
   METHOD initFields_ViewPositionFactory()
   METHOD jifaces()
   METHOD jinit_ViewPositionFactory_0()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS ViewPositionFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ViewPositionFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ViewPositionFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ViewPositionFactory_jstatics
   RETURN Self

METHOD initFields_ViewPositionFactory() CLASS ViewPositionFactory
   ViewPositionFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS ViewPositionFactory
   RETURN " ViewPositionFactoryInterface " + ::JObject:jifaces()

METHOD jinit_ViewPositionFactory_0() CLASS ViewPositionFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ViewPositionFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ViewPositionFactory
        RETURN ViewPosition_jcls():getInstanceD_0()



