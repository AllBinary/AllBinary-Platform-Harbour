// Generated Code Do Not Modify
// package org.allbinary.view
#include "hbclass.ch"

CREATE CLASS CenterStaticViewPositionFactory INHERIT JObject
   MESSAGE initFields_CenterStaticViewPositionFactory METHOD jm1()
   MESSAGE jinit_CenterStaticViewPositionFactory_0 METHOD jm2()
   METHOD getInstance_1(l_z)
ENDCLASS

CREATE CLASS CenterStaticViewPositionFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CenterStaticViewPositionFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CenterStaticViewPositionFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CenterStaticViewPositionFactory_jstatics
   RETURN Self

METHOD jm1() CLASS CenterStaticViewPositionFactory
   CenterStaticViewPositionFactory_jcls()
   RETURN Self

    
METHOD jm2() CLASS CenterStaticViewPositionFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CenterStaticViewPositionFactory()
   RETURN Self

    
METHOD getInstance_1(l_z) CLASS CenterStaticViewPositionFactory
   LOCAL l_displayInfoSingleton
        l_displayInfoSingleton := DisplayInfoSingleton_jcls():getInstance_0()
        RETURN StaticViewPosition():jinit_StaticViewPosition_3( (hb_bitShift( l_displayInfoSingleton:getLastWidth_0(), - hb_bitAnd( 1, 31 ) )), (hb_bitShift( l_displayInfoSingleton:getLastHeight_0(), - hb_bitAnd( 1, 31 ) )), l_z )



