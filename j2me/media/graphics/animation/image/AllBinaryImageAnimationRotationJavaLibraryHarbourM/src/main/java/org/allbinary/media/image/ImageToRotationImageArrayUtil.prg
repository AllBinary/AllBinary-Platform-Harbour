// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageToRotationImageArrayUtil INHERIT JObject
   MESSAGE initFields_ImageToRotationImageArrayUtil METHOD jm1()
   MESSAGE jinit_ImageToRotationImageArrayUtil_0 METHOD jm2()
   METHOD generate_3(l_image, l_angleIncrement, l_totalAngle)
ENDCLASS

CREATE CLASS ImageToRotationImageArrayUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImageToRotationImageArrayUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageToRotationImageArrayUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageToRotationImageArrayUtil_jstatics
    ::f_instance := ImageToRotationImageArrayUtil():jinit_ImageToRotationImageArrayUtil_0()
   RETURN Self

METHOD jm1() CLASS ImageToRotationImageArrayUtil
   ImageToRotationImageArrayUtil_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS ImageToRotationImageArrayUtil_jstatics
        RETURN ImageToRotationImageArrayUtil_jcls():f_instance

    
METHOD jm2() CLASS ImageToRotationImageArrayUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageToRotationImageArrayUtil()
   RETURN Self

    
METHOD generate_3(l_image, l_angleIncrement, l_totalAngle) CLASS ImageToRotationImageArrayUtil
   LOCAL l_imageRotationUtil, l_totalFrames, l_imageArray, l_index, jvforN70821
        l_imageRotationUtil := ImageRotationUtil_jcls():getInstance_0()
        l_totalFrames := JR_IDiv( l_totalAngle, l_angleIncrement )
        l_imageArray := JR_NewArray( l_totalFrames, NIL )
        l_imageArray[ 1 ] := l_image
        l_index := 1
        jvforN70821 := .T.
        DO WHILE IIF( jvforN70821, ( jvforN70821 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_totalFrames ) )
            l_imageArray[ l_index + 1 ] := l_imageRotationUtil:createRotatedImage_2( l_image, JR_I32( l_index * l_angleIncrement ) )
        ENDDO
        RETURN l_imageArray



