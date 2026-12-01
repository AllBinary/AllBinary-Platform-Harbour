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
   LOCAL l_scaledImages, l_index
        l_scaledImages := JR_NewArray( Len( l_images ), NIL )
        l_index := Len( l_images )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_scaledImages[ l_index + 1 ] := ::scale_3( l_images[ l_index + 1 ], l_width, l_height )
        ENDDO
        RETURN l_scaledImages

    
METHOD scale_3(l_image, l_width, l_height) CLASS ImageJ2MEScaleUtil
   LOCAL l_sourceWidth, l_sourceHeight, l_originalData, l_scaledData, l_heightRatioFactor, l_widthRatioFactor, l_scaledIndex, l_dx, l_dy, l_index, l_index2, l_scaledImage
        l_sourceWidth := l_image:getWidth_0()
        l_sourceHeight := l_image:getHeight_0()
        l_originalData := JR_NewArray( JR_I32( l_image:getWidth_0() * l_image:getHeight_0() ), 0 )
        l_image:getRGB_7( l_originalData, 0, l_image:getWidth_0(), 0, 0, l_image:getWidth_0(), l_image:getHeight_0() )
        l_scaledData := JR_NewArray( JR_I32( l_width * l_height ), 0 )
        l_heightRatioFactor := JR_IDiv( (JR_I32( 8 * l_sourceHeight )), l_height )
        l_widthRatioFactor := JR_IDiv( (JR_I32( 8 * l_sourceWidth )), l_width )
        l_scaledIndex := JR_I32( Len( l_scaledData ) - 1 )
        l_dx := 0
        l_dy := 0
        l_index := l_height
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_dy := hb_bitShift( (JR_I32( l_index * l_heightRatioFactor )), - hb_bitAnd( 3, 31 ) )
            l_index2 := l_width
            DO WHILE ( ( ( --l_index2 ) >= 0 ) )
                l_dx := hb_bitShift( (JR_I32( l_index2 * l_widthRatioFactor )), - hb_bitAnd( 3, 31 ) )
                l_scaledData[ ( l_scaledIndex-- ) + 1 ] := l_originalData[ JR_I32( (JR_I32( l_sourceWidth * l_dy )) + l_dx ) + 1 ]
            ENDDO
        ENDDO
        l_scaledImage := Image_jcls():createRGBImage_4( l_scaledData, l_width, l_height, .T. )
        RETURN l_scaledImage



