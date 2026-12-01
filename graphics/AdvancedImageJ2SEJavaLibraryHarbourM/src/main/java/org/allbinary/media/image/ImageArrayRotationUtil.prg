// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageArrayRotationUtil INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_TOTAL_ANGLE
   METHOD initFields_ImageArrayRotationUtil()
   METHOD jinit_ImageArrayRotationUtil_0()
   METHOD process_3(l_imageProcessorInput, l_input, l_visitor)
ENDCLASS

CREATE CLASS ImageArrayRotationUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImageArrayRotationUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageArrayRotationUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageArrayRotationUtil_jstatics
    ::f_instance := ImageArrayRotationUtil():jinit_ImageArrayRotationUtil_0()
   RETURN Self

METHOD initFields_ImageArrayRotationUtil() CLASS ImageArrayRotationUtil
   ImageArrayRotationUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_TOTAL_ANGLE := e"totalAngle: "
   RETURN Self

METHOD jinit_ImageArrayRotationUtil_0() CLASS ImageArrayRotationUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageArrayRotationUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS ImageArrayRotationUtil_jstatics
        RETURN ImageArrayRotationUtil_jcls():f_instance

    
METHOD process_3(l_imageProcessorInput, l_input, l_visitor) CLASS ImageArrayRotationUtil
   LOCAL l_totalAngle, l_generatedBufferedImage, l_bufferedImageArray, l_index, jvforN68481
        l_totalAngle := NIL
        IF ( JR_Eq( l_input, Self:f_commonStrings:f_UP ) )
            l_totalAngle := Integer_jcls():valueOf_1( JR_I32( - ( 90 ) ) )
        ELSEIF ( JR_Eq( l_input, Self:f_commonStrings:f_DOWN ) )
            l_totalAngle := Integer_jcls():valueOf_1( 90 )
        ELSE
            l_totalAngle := Integer_jcls():valueOf_1( l_input )
        ENDIF
        l_generatedBufferedImage := NIL
        l_bufferedImageArray := l_imageProcessorInput:getBufferedImageArray_0()
        l_index := 0
        jvforN68481 := .T.
        DO WHILE IIF( jvforN68481, ( jvforN68481 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_bufferedImageArray ) ) )
            Self:f_logUtil:putF_3( ( Self:f_TOTAL_ANGLE + JR_Str( l_totalAngle ) ), Self, Self:f_commonStrings:f_RUN )
            l_generatedBufferedImage := ImageJ2SERotationUtil_jcls():getInstance_0():getRotatedImage_2( l_bufferedImageArray[ l_index + 1 ], l_totalAngle:intValue_0() )
            l_visitor:visit_3( l_generatedBufferedImage, l_input, l_index )
        ENDDO
    RETURN NIL



