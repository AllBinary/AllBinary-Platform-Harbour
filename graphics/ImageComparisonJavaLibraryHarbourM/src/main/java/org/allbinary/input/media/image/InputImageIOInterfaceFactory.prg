// Generated Code Do Not Modify
// package org.allbinary.input.media.image
#include "hbclass.ch"

CREATE CLASS InputImageIOInterfaceFactory INHERIT JObject
   MESSAGE initFields_InputImageIOInterfaceFactory METHOD jm1()
   MESSAGE jinit_InputImageIOInterfaceFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS InputImageIOInterfaceFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_1(l_imageType)
ENDCLASS

FUNCTION InputImageIOInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputImageIOInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputImageIOInterfaceFactory_jstatics
   RETURN Self

METHOD jm1() CLASS InputImageIOInterfaceFactory
   InputImageIOInterfaceFactory_jcls()
   RETURN Self

    
METHOD jm2() CLASS InputImageIOInterfaceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_InputImageIOInterfaceFactory()
   RETURN Self

    
METHOD getInstance_1(l_imageType) CLASS InputImageIOInterfaceFactory_jstatics
        IF ( JR_Eq( l_imageType, InputImageType_jcls():f_CAPTURE ) )
            RETURN CapturedImageInputOutput():jinit_CapturedImageInputOutput_0()
        ELSEIF ( JR_Eq( l_imageType, InputImageType_jcls():f_COMPARISON ) )
            RETURN ComparisonImageInputOutput():jinit_ComparisonImageInputOutput_0()
        ELSEIF ( JR_Eq( l_imageType, InputImageType_jcls():f_MOTION ) )
            RETURN MotionRectanglesImageInputOutput():jinit_MotionRectanglesImageInputOutput_0()
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( ( e"No ImageIOInterface for: " + l_imageType:toString_0() ) ) ) )
        ENDIF
    RETURN NIL



