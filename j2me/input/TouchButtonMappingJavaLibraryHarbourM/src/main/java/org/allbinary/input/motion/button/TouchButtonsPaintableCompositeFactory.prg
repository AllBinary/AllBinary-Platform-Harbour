// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonsPaintableCompositeFactory INHERIT JObject
   MESSAGE initFields_TouchButtonsPaintable_e7ca694c28 METHOD jm1()
   MESSAGE jinit_TouchButtonsPaintableCompo_50f5ead900 METHOD jm2()
ENDCLASS

CREATE CLASS TouchButtonsPaintableCompositeFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_2(l_inputMappingInterface, l_basicColor)
ENDCLASS

FUNCTION TouchButtonsPaintableCompositeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonsPaintableCompositeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonsPaintableCompositeFactory_jstatics
   RETURN Self

METHOD jm1() CLASS TouchButtonsPaintableCompositeFactory
   TouchButtonsPaintableCompositeFactory_jcls()
   RETURN Self

METHOD jm2() CLASS TouchButtonsPaintableCompositeFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TouchButtonsPaintable_e7ca694c28()
   RETURN Self

    
METHOD getInstance_2(l_inputMappingInterface, l_basicColor) CLASS TouchButtonsPaintableCompositeFactory_jstatics
        RETURN TouchButtonsPaintableComposite():jinit_TouchButtonsPaintableComposite_2( l_inputMappingInterface, l_basicColor )



