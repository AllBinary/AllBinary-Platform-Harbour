// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic.constraints
#include "hbclass.ch"

CREATE CLASS NoImageComparatorConstraints INHERIT ImageComparatorConstraints
   MESSAGE initFields_NoImageComparatorConstraints METHOD jm1()
   MESSAGE jinit_NoImageComparatorConstraints_0 METHOD jm2()
   METHOD isColorAllowed_3(l_frame, l_point, l_color)
   METHOD isImageValid_1(l_bufferedImage)
ENDCLASS

CREATE CLASS NoImageComparatorConstraints_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NoImageComparatorConstraints_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoImageComparatorConstraints_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoImageComparatorConstraints_jstatics
   RETURN Self

METHOD jm1() CLASS NoImageComparatorConstraints
   NoImageComparatorConstraints_jcls()
   RETURN Self

    
METHOD jm2() CLASS NoImageComparatorConstraints
        ::ImageComparatorConstraints:jinit_ImageComparatorConstraints_1( 1 )
        ::initFields_NoImageComparatorConstraints()
        ::setMaxNonMatchingPixelDeltas_1( Integer_jcls():f_MAX_VALUE )
   RETURN Self

    
METHOD isColorAllowed_3(l_frame, l_point, l_color) CLASS NoImageComparatorConstraints
        RETURN .T.

    
METHOD isImageValid_1(l_bufferedImage) CLASS NoImageComparatorConstraints
        RETURN .T.



