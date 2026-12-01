// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison.motion
#include "hbclass.ch"

CREATE CLASS MotionRectangle INHERIT JObject
   VAR f_rectangle
   VAR f_pixelDeltaVector
   METHOD initFields_MotionRectangle()
   METHOD jifaces()
   METHOD jinit_MotionRectangle_1(l_rectangle)
   METHOD getRectangle_0()
   METHOD setRectangle_1(l_rectangle)
   METHOD getPixelDeltaVector_0()
   METHOD setPixelDeltaVector_1(l_pixelDeltaVector)
   METHOD clone_0()
ENDCLASS

CREATE CLASS MotionRectangle_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MotionRectangle_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MotionRectangle_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MotionRectangle_jstatics
   RETURN Self

METHOD initFields_MotionRectangle() CLASS MotionRectangle
   MotionRectangle_jcls()
   RETURN Self

METHOD jifaces() CLASS MotionRectangle
   RETURN " Cloneable " + ::JObject:jifaces()

    
METHOD jinit_MotionRectangle_1(l_rectangle) CLASS MotionRectangle
   ::JObject:jinit_JObject_0()
   ::initFields_MotionRectangle()
        ::setRectangle_1( l_rectangle )
        ::setPixelDeltaVector_1( BasicArrayListD():jinit_BasicArrayListD_0() )
   RETURN Self

    
METHOD getRectangle_0() CLASS MotionRectangle
        RETURN Self:f_rectangle

    
METHOD setRectangle_1(l_rectangle) CLASS MotionRectangle
        Self:f_rectangle := l_rectangle
    RETURN NIL

    
METHOD getPixelDeltaVector_0() CLASS MotionRectangle
        RETURN Self:f_pixelDeltaVector

    
METHOD setPixelDeltaVector_1(l_pixelDeltaVector) CLASS MotionRectangle
        Self:f_pixelDeltaVector := l_pixelDeltaVector
    RETURN NIL

    
METHOD clone_0() CLASS MotionRectangle
   LOCAL l_motionRectangle
        l_motionRectangle := MotionRectangle():jinit_MotionRectangle_1( ::getRectangle_0():clone_0() )
        l_motionRectangle:setPixelDeltaVector_1( ::getPixelDeltaVector_0():clone_0() )
        RETURN l_motionRectangle



