// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageJ2SERotationUtil INHERIT JObject
   VAR f_imageUtil
   VAR f_imageJ2SEUtil
   VAR f_TWO_PIE INIT 0.0
   METHOD initFields_ImageJ2SERotationUtil()
   METHOD jinit_ImageJ2SERotationUtil_0()
   METHOD getRotatedImage_2(l_bufferedImage, l_totalAngle)
   METHOD getRotatedImageRadians_2(l_bufferedImage, l_radians)
   METHOD drawRotatedImageRadians_4(l_bufferedImage, l_newBufferedImage, l_g, l_radians)
   METHOD rotateImage_3(l_bufferedImage, l_newBufferedImage, l_totalAngle)
   METHOD createRotatedImage_3(l_bufferedImage, l_newBufferedImage, l_totalAngle)
   METHOD getRotatedImages_3(l_bufferedImage, l_numberOfFrames, l_totalAngle)
   METHOD createSpriteImage_1(l_bufferedImageArray)
ENDCLASS

CREATE CLASS ImageJ2SERotationUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImageJ2SERotationUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageJ2SERotationUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageJ2SERotationUtil_jstatics
    ::f_instance := ImageJ2SERotationUtil():jinit_ImageJ2SERotationUtil_0()
   RETURN Self

METHOD initFields_ImageJ2SERotationUtil() CLASS ImageJ2SERotationUtil
   ImageJ2SERotationUtil_jcls()
    ::f_imageUtil := ImageUtil_jcls():getInstance_0()
    ::f_imageJ2SEUtil := ImageJ2SEUtil_jcls():getInstance_0()
    ::f_TWO_PIE := ( 2.0 * Math_jcls():f_PI )
   RETURN Self

    
METHOD getInstance_0() CLASS ImageJ2SERotationUtil_jstatics
        RETURN ImageJ2SERotationUtil_jcls():f_instance

    
METHOD jinit_ImageJ2SERotationUtil_0() CLASS ImageJ2SERotationUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageJ2SERotationUtil()
   RETURN Self

    
METHOD getRotatedImage_2(l_bufferedImage, l_totalAngle) CLASS ImageJ2SERotationUtil
        RETURN ::getRotatedImageRadians_2( l_bufferedImage, JR_FDiv( ( ::f_TWO_PIE * JR_D( l_totalAngle ) ), 360.0 ) )

    
METHOD getRotatedImageRadians_2(l_bufferedImage, l_radians) CLASS ImageJ2SERotationUtil
   LOCAL l_newBufferedImage
        l_newBufferedImage := Self:f_imageUtil:create_2( l_bufferedImage:getWidth_1( NIL ), l_bufferedImage:getHeight_1( NIL ) )
        RETURN ::drawRotatedImageRadians_4( l_bufferedImage, l_newBufferedImage, l_newBufferedImage:createGraphics_0(), l_radians )

    
METHOD drawRotatedImageRadians_4(l_bufferedImage, l_newBufferedImage, l_g, l_radians) CLASS ImageJ2SERotationUtil
        l_g:rotate_3( l_radians, JR_Div( l_newBufferedImage:getWidth_1( NIL ), 2 ), JR_Div( l_newBufferedImage:getHeight_1( NIL ), 2 ) )
        l_g:drawImage_6( l_bufferedImage, 0, 0, l_bufferedImage:getWidth_1( NIL ), l_bufferedImage:getHeight_1( NIL ), NIL )
        l_g:dispose_0()
        RETURN l_newBufferedImage

    
METHOD rotateImage_3(l_bufferedImage, l_newBufferedImage, l_totalAngle) CLASS ImageJ2SERotationUtil
   LOCAL l_g
        l_g := l_newBufferedImage:createGraphics_0()
        l_g:setBackground_1( Self:f_imageJ2SEUtil:f_TRANSPARENT_COLOR )
        l_g:clearRect_4( 0, 0, l_newBufferedImage:getWidth_0(), l_newBufferedImage:getHeight_0() )
        RETURN ::drawRotatedImageRadians_4( l_bufferedImage, l_newBufferedImage, l_g, JR_FDiv( ( ::f_TWO_PIE * JR_D( l_totalAngle ) ), 360.0 ) )

    
METHOD createRotatedImage_3(l_bufferedImage, l_newBufferedImage, l_totalAngle) CLASS ImageJ2SERotationUtil
   LOCAL l_g
        l_g := l_newBufferedImage:createGraphics_0()
        RETURN ::drawRotatedImageRadians_4( l_bufferedImage, l_newBufferedImage, l_g, JR_FDiv( ( ::f_TWO_PIE * JR_D( l_totalAngle ) ), 360.0 ) )

    
METHOD getRotatedImages_3(l_bufferedImage, l_numberOfFrames, l_totalAngle) CLASS ImageJ2SERotationUtil
   LOCAL l_bufferedImageArray, l_arc, l_size, l_index, jvforN72916, l_radians
        l_bufferedImageArray := JR_NewArray( l_numberOfFrames, NIL )
        l_arc := JR_FDiv( ( (Self:f_TWO_PIE) * JR_D( l_totalAngle ) ), 360.0 )
        l_size := Len( l_bufferedImageArray )
        l_index := 0
        jvforN72916 := .T.
        DO WHILE IIF( jvforN72916, ( jvforN72916 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_radians := ( (JR_FDiv( l_arc, JR_D( l_size ) )) * JR_D( l_index ) )
            l_bufferedImageArray[ l_index + 1 ] := ::getRotatedImageRadians_2( l_bufferedImage, l_radians )
        ENDDO
        RETURN l_bufferedImageArray

    
METHOD createSpriteImage_1(l_bufferedImageArray) CLASS ImageJ2SERotationUtil
   LOCAL l_columns, l_rows, l_size, l_firstBufferedImage, l_bufferedImage, l_g, l_columnIndex, l_rowIndex, l_nextBufferedImage, l_index, jvforN73804
        l_columns := 9
        l_rows := 0
        l_size := Len( l_bufferedImageArray )
        IF ( l_size < l_columns )
            l_columns := l_size
        ENDIF
        l_rows := (JR_IDiv( l_size, l_columns ))
        IF ( JR_IRem( l_size, l_columns ) != 0 )
            l_rows++
        ENDIF
        l_firstBufferedImage := l_bufferedImageArray[ 1 ]
        l_bufferedImage := Self:f_imageUtil:create_2( ( l_firstBufferedImage:getWidth_1( NIL ) * l_columns ), ( l_firstBufferedImage:getHeight_1( NIL ) * l_rows ) )
        l_g := l_bufferedImage:createGraphics_0()
        l_columnIndex := 0
        l_rowIndex := 0
        l_nextBufferedImage := NIL
        l_index := 0
        jvforN73804 := .T.
        DO WHILE IIF( jvforN73804, ( jvforN73804 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            IF ( ( JR_IDiv( l_index, 9 ) != 0 ) .AND. ( JR_IRem( l_index, 9 ) == 0 ) )
                l_rowIndex++
                l_columnIndex := 0
            ENDIF
            l_nextBufferedImage := l_bufferedImageArray[ l_index + 1 ]
            l_g:drawImage_6( l_nextBufferedImage, ( l_nextBufferedImage:getWidth_1( NIL ) * l_columnIndex ), ( l_nextBufferedImage:getHeight_1( NIL ) * l_rowIndex ), l_nextBufferedImage:getWidth_1( NIL ), l_nextBufferedImage:getHeight_1( NIL ), NIL )
            l_columnIndex++
        ENDDO
        l_g:dispose_0()
        RETURN l_bufferedImage



