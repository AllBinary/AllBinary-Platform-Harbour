// Generated Code Do Not Modify
// package org.allbinary.input.automation.module
#include "hbclass.ch"

CREATE CLASS MotionRectangleConstraints INHERIT JObject
   VAR f_minDimension
   VAR f_maxDimension
   VAR f_maxMotionRectangles INIT 0
   VAR f_minArea INIT 0
   MESSAGE initFields_MotionRectangleConstraints METHOD jm1()
   METHOD jifaces()
   METHOD jinit_MotionRectangleConstraints_0()
   METHOD getMinDimension_0()
   METHOD getMaxDimension_0()
   METHOD isTooSmall_1(l_rectangle)
   METHOD isAreaTooSmall_1(l_rectangle)
   METHOD isTooBig_1(l_rectangle)
   METHOD isValid_3(l_frame, l_bufferedImage, l_rectangle)
   METHOD setMinDimension_1(l_minDimension)
   METHOD setMaxDimension_1(l_maxDimension)
   METHOD getMaxMotionRectangles_0()
   METHOD setMaxMotionRectangles_1(l_maxMotionRectangles)
   METHOD getMinArea_0()
   METHOD setMinArea_1(l_minArea)
ENDCLASS

CREATE CLASS MotionRectangleConstraints_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MotionRectangleConstraints_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MotionRectangleConstraints_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MotionRectangleConstraints_jstatics
   RETURN Self

METHOD jm1() CLASS MotionRectangleConstraints
   MotionRectangleConstraints_jcls()
   RETURN Self

METHOD jifaces() CLASS MotionRectangleConstraints
   RETURN " MotionRectangleConstraintsInterface " + ::JObject:jifaces()

    
METHOD jinit_MotionRectangleConstraints_0() CLASS MotionRectangleConstraints
   ::JObject:jinit_JObject_0()
   ::initFields_MotionRectangleConstraints()
   RETURN Self

    
METHOD getMinDimension_0() CLASS MotionRectangleConstraints
        RETURN Self:f_minDimension

    
METHOD getMaxDimension_0() CLASS MotionRectangleConstraints
        RETURN Self:f_maxDimension

    
METHOD isTooSmall_1(l_rectangle) CLASS MotionRectangleConstraints
        IF ( ( l_rectangle:f_width < ::getMinDimension_0():f_width ) .OR. ( l_rectangle:f_height < ::getMinDimension_0():f_height ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD isAreaTooSmall_1(l_rectangle) CLASS MotionRectangleConstraints
        IF ( JR_I32( l_rectangle:f_width * l_rectangle:f_height ) < ::getMinArea_0() )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD isTooBig_1(l_rectangle) CLASS MotionRectangleConstraints
        IF ( ( l_rectangle:f_width > ::getMaxDimension_0():f_width ) .OR. ( l_rectangle:f_height > ::getMaxDimension_0():f_height ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD isValid_3(l_frame, l_bufferedImage, l_rectangle) CLASS MotionRectangleConstraints
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD setMinDimension_1(l_minDimension) CLASS MotionRectangleConstraints
        Self:f_minDimension := l_minDimension
    RETURN NIL

    
METHOD setMaxDimension_1(l_maxDimension) CLASS MotionRectangleConstraints
        Self:f_maxDimension := l_maxDimension
    RETURN NIL

    
METHOD getMaxMotionRectangles_0() CLASS MotionRectangleConstraints
        RETURN Self:f_maxMotionRectangles

    
METHOD setMaxMotionRectangles_1(l_maxMotionRectangles) CLASS MotionRectangleConstraints
        Self:f_maxMotionRectangles := l_maxMotionRectangles
    RETURN NIL

    
METHOD getMinArea_0() CLASS MotionRectangleConstraints
        RETURN Self:f_minArea

    
METHOD setMinArea_1(l_minArea) CLASS MotionRectangleConstraints
        Self:f_minArea := l_minArea
    RETURN NIL



