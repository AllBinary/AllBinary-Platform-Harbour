// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison.motion
#include "hbclass.ch"

CREATE CLASS MotionRectangles INHERIT JObject
   VAR f_name
   VAR f_rectangleVector
   VAR f_imageComparisonResult
   VAR f_MAX_PIXEL_DISTANCE_THRESHOLD INIT 0
   METHOD initFields_MotionRectangles()
   METHOD jinit_MotionRectangles_2(l_name, l_imageComparisonResult)
   METHOD getVector_0()
   METHOD setVector_1(l_rectangleVector)
   METHOD getName_0()
   METHOD getImageComparisonResult_0()
   METHOD setImageComparisonResult_1(l_imageComparisonResult)
ENDCLASS

CREATE CLASS MotionRectangles_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MotionRectangles_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MotionRectangles_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MotionRectangles_jstatics
   RETURN Self

METHOD initFields_MotionRectangles() CLASS MotionRectangles
   MotionRectangles_jcls()
    ::f_MAX_PIXEL_DISTANCE_THRESHOLD := 2
   RETURN Self

    
METHOD jinit_MotionRectangles_2(l_name, l_imageComparisonResult) CLASS MotionRectangles
   ::JObject:jinit_JObject_0()
   ::initFields_MotionRectangles()
        Self:f_name := l_name
        ::setImageComparisonResult_1( l_imageComparisonResult )
        ::setVector_1( BasicArrayListD():jinit_BasicArrayListD_0() )
   RETURN Self

    
METHOD getVector_0() CLASS MotionRectangles
        RETURN Self:f_rectangleVector

    
METHOD setVector_1(l_rectangleVector) CLASS MotionRectangles
        Self:f_rectangleVector := l_rectangleVector
    RETURN NIL

    
METHOD getName_0() CLASS MotionRectangles
        RETURN Self:f_name

    
METHOD getImageComparisonResult_0() CLASS MotionRectangles
        RETURN Self:f_imageComparisonResult

    
METHOD setImageComparisonResult_1(l_imageComparisonResult) CLASS MotionRectangles
        Self:f_imageComparisonResult := l_imageComparisonResult
    RETURN NIL



