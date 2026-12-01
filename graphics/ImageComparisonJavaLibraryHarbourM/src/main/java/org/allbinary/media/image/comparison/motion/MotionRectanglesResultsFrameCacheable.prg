// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison.motion
#include "hbclass.ch"

CREATE CLASS MotionRectanglesResultsFrameCacheable INHERIT JObject
   VAR f_motionRectangles
   VAR f_frame
   MESSAGE initFields_MotionRectanglesResul_e97bc69b5a METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MotionRectanglesResultsFra_abc53123b4 METHOD jm2(l_motionRectangles, l_frame)
   METHOD getKey_0()
   METHOD getMotionRectangles_0()
   METHOD setMotionRectangles_1(l_motionRectangles)
   METHOD toString_0()
ENDCLASS

CREATE CLASS MotionRectanglesResultsFrameCacheable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MotionRectanglesResultsFrameCacheable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MotionRectanglesResultsFrameCacheable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MotionRectanglesResultsFrameCacheable_jstatics
   RETURN Self

METHOD jm1() CLASS MotionRectanglesResultsFrameCacheable
   MotionRectanglesResultsFrameCacheable_jcls()
   RETURN Self

METHOD jifaces() CLASS MotionRectanglesResultsFrameCacheable
   RETURN " CacheableInterface " + ::JObject:jifaces()

    
METHOD jm2(l_motionRectangles, l_frame) CLASS MotionRectanglesResultsFrameCacheable
   ::JObject:jinit_JObject_0()
   ::initFields_MotionRectanglesResul_e97bc69b5a()
        Self:f_frame := l_frame
        ::setMotionRectangles_1( l_motionRectangles )
   RETURN Self

    
METHOD getKey_0() CLASS MotionRectanglesResultsFrameCacheable
        RETURN Self:f_frame

    
METHOD getMotionRectangles_0() CLASS MotionRectanglesResultsFrameCacheable
        RETURN Self:f_motionRectangles

    
METHOD setMotionRectangles_1(l_motionRectangles) CLASS MotionRectanglesResultsFrameCacheable
        Self:f_motionRectangles := l_motionRectangles
    RETURN NIL

    
METHOD toString_0() CLASS MotionRectanglesResultsFrameCacheable
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( JR_GetClass( Self ):getName_0() )
        l_stringBuffer:append_1( e" Frame: " )
        l_stringBuffer:append_1( ::getKey_0():toString_0() )
        RETURN l_stringBuffer:toString_0()



