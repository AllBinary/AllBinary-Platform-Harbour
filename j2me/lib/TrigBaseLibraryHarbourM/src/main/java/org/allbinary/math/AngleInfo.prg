// Generated Code Do Not Modify
// package org.allbinary.math
#include "hbclass.ch"

CREATE CLASS AngleInfo INHERIT JObject
   VAR f_angleIncrementInfo
   VAR f_angle_0 INIT 0
   VAR f_frameUtil
   METHOD initFields_AngleInfo()
   METHOD jinit_AngleInfo_1(l_angleIncrementInfo)
   METHOD adjustAngle_1(l_frame)
   METHOD getAngle_0()
   METHOD setAngle_1(l_angle)
   METHOD getAngleIncrementInfo_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS AngleInfo_jstatics
   VAR f_ANGLE_5 INIT e"Angle: "
   METHOD jclinit()
   METHOD getInstance_1(l_angleIncrement)
ENDCLASS

FUNCTION AngleInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AngleInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AngleInfo_jstatics
   RETURN Self

METHOD initFields_AngleInfo() CLASS AngleInfo
   AngleInfo_jcls()
    ::f_angle_0 := 0
    ::f_frameUtil := FrameUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_1(l_angleIncrement) CLASS AngleInfo_jstatics
        RETURN AngleInfo():jinit_AngleInfo_1( AngleIncrementInfoFactory_jcls():getInstance_0():getAt_1( l_angleIncrement ) )

    
METHOD jinit_AngleInfo_1(l_angleIncrementInfo) CLASS AngleInfo
   ::JObject:jinit_JObject_0()
   ::initFields_AngleInfo()
        Self:f_angleIncrementInfo := l_angleIncrementInfo
   RETURN Self

    
METHOD adjustAngle_1(l_frame) CLASS AngleInfo
   LOCAL l_newAngle
        l_newAngle := JR_I32( JR_I32( Self:f_angleIncrementInfo:getAngleIncrement_0() * l_frame ) - 90 )
        ::setAngle_1( JR_I16( Self:f_frameUtil:adjustAngleToFrameAngle_1( l_newAngle ) ) )
    RETURN NIL

    
METHOD getAngle_0() CLASS AngleInfo
        RETURN Self:f_angle_0

    
METHOD setAngle_1(l_angle) CLASS AngleInfo
        Self:f_angle_0 := l_angle
    RETURN NIL

    
METHOD getAngleIncrementInfo_0() CLASS AngleInfo
        RETURN Self:f_angleIncrementInfo

    
METHOD toString_0() CLASS AngleInfo
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( AngleInfo_jcls():f_ANGLE_5 )
        l_stringBuffer:appendshort_1( Self:f_angle_0 )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
        l_stringBuffer:append_1( StringUtil_jcls():getInstance_0():toString_1( ::getAngleIncrementInfo_0() ) )
        RETURN l_stringBuffer:toString_0()



