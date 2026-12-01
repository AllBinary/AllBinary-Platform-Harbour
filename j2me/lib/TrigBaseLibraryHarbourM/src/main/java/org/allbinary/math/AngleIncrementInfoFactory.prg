// Generated Code Do Not Modify
// package org.allbinary.math
#include "hbclass.ch"

CREATE CLASS AngleIncrementInfoFactory INHERIT JObject
   VAR f_angleIncrementInfo
   METHOD initFields_AngleIncrementInfoFactory()
   METHOD jinit_AngleIncrementInfoFactory_0()
   METHOD getAt_1(l_angleIncrement)
ENDCLASS

CREATE CLASS AngleIncrementInfoFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AngleIncrementInfoFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AngleIncrementInfoFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AngleIncrementInfoFactory_jstatics
    ::f_instance := AngleIncrementInfoFactory():jinit_AngleIncrementInfoFactory_0()
   RETURN Self

METHOD initFields_AngleIncrementInfoFactory() CLASS AngleIncrementInfoFactory
   AngleIncrementInfoFactory_jcls()
    ::f_angleIncrementInfo := JR_NewArray( AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE, NIL )
   RETURN Self

METHOD jinit_AngleIncrementInfoFactory_0() CLASS AngleIncrementInfoFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AngleIncrementInfoFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS AngleIncrementInfoFactory_jstatics
        RETURN AngleIncrementInfoFactory_jcls():f_instance

    
METHOD getAt_1(l_angleIncrement) CLASS AngleIncrementInfoFactory
   LOCAL l_halfAngleIncrement, l_angleIncrementInfo, l_angleIncrementInfoCanBeNull
        l_halfAngleIncrement := (hb_bitShift( l_angleIncrement, - hb_bitAnd( 1, 31 ) ))
        l_angleIncrementInfo := NIL
        l_angleIncrementInfoCanBeNull := Self:f_angleIncrementInfo[ l_halfAngleIncrement + 1 ]
        IF ( l_angleIncrementInfoCanBeNull == NIL )
            l_angleIncrementInfo := AngleIncrementInfo():jinit_AngleIncrementInfo_1( l_angleIncrement )
            Self:f_angleIncrementInfo[ l_halfAngleIncrement + 1 ] := l_angleIncrementInfo
            RETURN l_angleIncrementInfo
        ELSE
            l_angleIncrementInfo := l_angleIncrementInfoCanBeNull
        ENDIF
        RETURN l_angleIncrementInfo



