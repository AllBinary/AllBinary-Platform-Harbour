// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonsPaintableFactory INHERIT JObject
   MESSAGE initFields_TouchButtonsPaintableFactory METHOD jm1()
   MESSAGE jinit_TouchButtonsPaintableFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS TouchButtonsPaintableFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_1(l_basicColor)
ENDCLASS

FUNCTION TouchButtonsPaintableFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonsPaintableFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonsPaintableFactory_jstatics
   RETURN Self

METHOD jm1() CLASS TouchButtonsPaintableFactory
   TouchButtonsPaintableFactory_jcls()
   RETURN Self

METHOD jm2() CLASS TouchButtonsPaintableFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TouchButtonsPaintableFactory()
   RETURN Self

    
METHOD getInstance_1(l_basicColor) CLASS TouchButtonsPaintableFactory_jstatics
        RETURN TouchButtonsPaintable():jinit_TouchButtonsPaintable_1( l_basicColor )



