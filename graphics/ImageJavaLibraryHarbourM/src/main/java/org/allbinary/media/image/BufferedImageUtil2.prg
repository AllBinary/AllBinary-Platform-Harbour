// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS BufferedImageUtil2 INHERIT JObject
   VAR f_imageUtil
   METHOD initFields_BufferedImageUtil2()
   METHOD jinit_BufferedImageUtil2_0()
   METHOD createSpriteImage_1(l_bufferedImageArray)
ENDCLASS

CREATE CLASS BufferedImageUtil2_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BufferedImageUtil2_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BufferedImageUtil2_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BufferedImageUtil2_jstatics
    ::f_instance := BufferedImageUtil2():jinit_BufferedImageUtil2_0()
   RETURN Self

METHOD initFields_BufferedImageUtil2() CLASS BufferedImageUtil2
   BufferedImageUtil2_jcls()
    ::f_imageUtil := ImageUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_BufferedImageUtil2_0() CLASS BufferedImageUtil2
   ::JObject:jinit_JObject_0()
   ::initFields_BufferedImageUtil2()
   RETURN Self

    
METHOD getInstance_0() CLASS BufferedImageUtil2_jstatics
        RETURN BufferedImageUtil2_jcls():f_instance

    
METHOD createSpriteImage_1(l_bufferedImageArray) CLASS BufferedImageUtil2
   LOCAL l_columns, l_max, l_rows, l_bufferedImage, l_g, l_columnIndex, l_rowIndex, l_index, jvforN68825
        l_columns := Len( l_bufferedImageArray )
        l_max := l_columns
        l_rows := 0
        IF ( Len( l_bufferedImageArray ) < l_columns )
            l_columns := Len( l_bufferedImageArray )
        ENDIF
        l_rows := (JR_IDiv( Len( l_bufferedImageArray ), l_columns ))
        IF ( JR_IRem( Len( l_bufferedImageArray ), l_columns ) != 0 )
            l_rows++
        ENDIF
        l_bufferedImage := Self:f_imageUtil:create_2( ( l_bufferedImageArray[ 1 ]:getWidth_1( NIL ) * l_columns ), ( l_bufferedImageArray[ 1 ]:getHeight_1( NIL ) * l_rows ) )
        l_g := l_bufferedImage:createGraphics_0()
        l_columnIndex := 0
        l_rowIndex := 0
        l_index := 0
        jvforN68825 := .T.
        DO WHILE IIF( jvforN68825, ( jvforN68825 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_bufferedImageArray ) ) )
            IF ( ( JR_IDiv( l_index, l_max ) != 0 ) .AND. ( JR_IRem( l_index, l_max ) == 0 ) )
                l_rowIndex++
                l_columnIndex := 0
            ENDIF
            l_g:drawImage_6( l_bufferedImageArray[ l_index + 1 ], ( l_bufferedImageArray[ l_index + 1 ]:getWidth_1( NIL ) * l_columnIndex ), ( l_bufferedImageArray[ l_index + 1 ]:getHeight_1( NIL ) * l_rowIndex ), l_bufferedImageArray[ l_index + 1 ]:getWidth_1( NIL ), l_bufferedImageArray[ l_index + 1 ]:getHeight_1( NIL ), NIL )
            l_columnIndex++
        ENDDO
        l_g:dispose_0()
        RETURN l_bufferedImage



