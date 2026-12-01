// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageJ2MEScaleUtil INHERIT JObject
   METHOD initFields_ImageJ2MEScaleUtil()
   METHOD jinit_ImageJ2MEScaleUtil_0()
   METHOD scaleArray_3(l_images, l_width, l_height)
   METHOD scale_3(l_image, l_width, l_height)
ENDCLASS

CREATE CLASS ImageJ2MEScaleUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImageJ2MEScaleUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageJ2MEScaleUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageJ2MEScaleUtil_jstatics
    ::f_instance := ImageJ2MEScaleUtil():jinit_ImageJ2MEScaleUtil_0()
   RETURN Self

METHOD initFields_ImageJ2MEScaleUtil() CLASS ImageJ2MEScaleUtil
   ImageJ2MEScaleUtil_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS ImageJ2MEScaleUtil_jstatics
        RETURN ImageJ2MEScaleUtil_jcls():f_instance

    
METHOD jinit_ImageJ2MEScaleUtil_0() CLASS ImageJ2MEScaleUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageJ2MEScaleUtil()
   RETURN Self

    
METHOD scaleArray_3(l_images, l_width, l_height) CLASS ImageJ2MEScaleUtil
   LOCAL l_index, jvforN71840, l_image
        l_index := 0
        jvforN71840 := .T.
        DO WHILE IIF( jvforN71840, ( jvforN71840 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_images ) ) )
            l_image := l_images[ l_index + 1 ]
            l_images[ l_index + 1 ] := ImageScaleUtil_jcls():getInstance_0():createImage2_7( GameFeatureImageCacheFactory_jcls():getInstance_0(), l_image, JR_F32( JR_FDiv( JR_F32( l_width ), 2.0 ) ), JR_F32( l_image:getWidth_0() ), JR_F32( l_height ), JR_F32( l_image:getHeight_0() ), .F. )
        ENDDO
        RETURN l_images

    
METHOD scale_3(l_image, l_width, l_height) CLASS ImageJ2MEScaleUtil
        RETURN ImageScaleUtil_jcls():getInstance_0():createImage2_7( GameFeatureImageCacheFactory_jcls():getInstance_0(), l_image, JR_F32( l_width ), JR_F32( l_image:getWidth_0() ), JR_F32( l_height ), JR_F32( l_image:getHeight_0() ), .F. )



