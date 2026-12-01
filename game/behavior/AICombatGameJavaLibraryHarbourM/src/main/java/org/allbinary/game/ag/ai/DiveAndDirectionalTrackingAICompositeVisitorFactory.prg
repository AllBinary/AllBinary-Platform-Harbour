// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS DiveAndDirectionalTrackingAIComp_dc77b6c2f8 INHERIT JObject
   MESSAGE initFields_DiveAndDirectionalTra_36178d32cc METHOD jm1()
   MESSAGE jinit_DiveAndDirectionalTracking_804b659664 METHOD jm2()
   METHOD getInstance_1(l_diveBombAI)
ENDCLASS

CREATE CLASS DiveAndDirectionalTrackingAIComp_dc77b6c2f8_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DiveAndDirectionalTrackingAIComp_dc77b6c2f8_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DiveAndDirectionalTrackingAIComp_dc77b6c2f8_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DiveAndDirectionalTrackingAIComp_dc77b6c2f8_jstatics
   RETURN Self

METHOD jm1() CLASS DiveAndDirectionalTrackingAIComp_dc77b6c2f8
   DiveAndDirectionalTrackingAIComp_dc77b6c2f8_jcls()
   RETURN Self

METHOD jm2() CLASS DiveAndDirectionalTrackingAIComp_dc77b6c2f8
   ::JObject:jinit_JObject_0()
   ::initFields_DiveAndDirectionalTra_36178d32cc()
   RETURN Self

    
METHOD getInstance_1(l_diveBombAI) CLASS DiveAndDirectionalTrackingAIComp_dc77b6c2f8
        RETURN Visitor_jcls():getInstance_0()



