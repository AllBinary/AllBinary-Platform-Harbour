// Generated Code Do Not Modify
// package org.allbinary.media.image.analysis
#include "hbclass.ch"

CREATE CLASS ColorAverage INHERIT JObject
   VAR f_avgRed INIT 0.0
   VAR f_avgGreen INIT 0.0
   VAR f_avgBlue INIT 0.0
   METHOD initFields_ColorAverage()
   METHOD jinit_ColorAverage_0()
   METHOD toString_0()
   METHOD getAvgRed_0()
   METHOD setAvgRed_1(l_avgRed)
   METHOD getAvgGreen_0()
   METHOD setAvgGreen_1(l_avgGreen)
   METHOD getAvgBlue_0()
   METHOD setAvgBlue_1(l_avgBlue)
ENDCLASS

CREATE CLASS ColorAverage_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ColorAverage_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorAverage_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorAverage_jstatics
   RETURN Self

METHOD initFields_ColorAverage() CLASS ColorAverage
   ColorAverage_jcls()
   RETURN Self

    
METHOD jinit_ColorAverage_0() CLASS ColorAverage
   ::JObject:jinit_JObject_0()
   ::initFields_ColorAverage()
        ::setAvgRed_1( 0 )
        ::setAvgGreen_1( 0 )
        ::setAvgBlue_1( 0 )
   RETURN Self

    
METHOD toString_0() CLASS ColorAverage
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"getAvgRed(): " )
        l_stringBuffer:appendfloat_1( ::getAvgRed_0() )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_NEW_LINE )
        l_stringBuffer:append_1( e"getAvgRed(): " )
        l_stringBuffer:appendfloat_1( ::getAvgRed_0() )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_NEW_LINE )
        l_stringBuffer:append_1( e"getAvgGreen(): " )
        l_stringBuffer:appendfloat_1( ::getAvgGreen_0() )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_NEW_LINE )
        RETURN l_stringBuffer:toString_0()

    
METHOD getAvgRed_0() CLASS ColorAverage
        RETURN Self:f_avgRed

    
METHOD setAvgRed_1(l_avgRed) CLASS ColorAverage
        Self:f_avgRed := l_avgRed
    RETURN NIL

    
METHOD getAvgGreen_0() CLASS ColorAverage
        RETURN Self:f_avgGreen

    
METHOD setAvgGreen_1(l_avgGreen) CLASS ColorAverage
        Self:f_avgGreen := l_avgGreen
    RETURN NIL

    
METHOD getAvgBlue_0() CLASS ColorAverage
        RETURN Self:f_avgBlue

    
METHOD setAvgBlue_1(l_avgBlue) CLASS ColorAverage
        Self:f_avgBlue := l_avgBlue
    RETURN NIL



