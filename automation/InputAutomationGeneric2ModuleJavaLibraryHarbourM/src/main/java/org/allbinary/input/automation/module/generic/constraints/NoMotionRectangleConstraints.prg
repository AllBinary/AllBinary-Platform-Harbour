// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic.constraints
#include "hbclass.ch"

CREATE CLASS NoMotionRectangleConstraints INHERIT MotionRectangleConstraints
   MESSAGE initFields_NoMotionRectangleConstraints METHOD jm1()
   MESSAGE jinit_NoMotionRectangleConstraints_0 METHOD jm2()
   METHOD isValid_3(l_frame, l_bufferedImage, l_rectangle)
ENDCLASS

CREATE CLASS NoMotionRectangleConstraints_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NoMotionRectangleConstraints_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoMotionRectangleConstraints_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoMotionRectangleConstraints_jstatics
   RETURN Self

METHOD jm1() CLASS NoMotionRectangleConstraints
   NoMotionRectangleConstraints_jcls()
   RETURN Self

    
METHOD jm2() CLASS NoMotionRectangleConstraints
   ::MotionRectangleConstraints:jinit_MotionRectangleConstraints_0()
   ::initFields_NoMotionRectangleConstraints()
        ::setMinDimension_1( Dimension():jinit_Dimension_2( 0, 0 ) )
        ::setMinArea_1( 0 )
        ::setMaxDimension_1( Dimension():jinit_Dimension_2( Integer_jcls():f_MAX_VALUE, Integer_jcls():f_MAX_VALUE ) )
        ::setMaxMotionRectangles_1( Integer_jcls():f_MAX_VALUE )
   RETURN Self

    
METHOD isValid_3(l_frame, l_bufferedImage, l_rectangle) CLASS NoMotionRectangleConstraints
        RETURN .T.



