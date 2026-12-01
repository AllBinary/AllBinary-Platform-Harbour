// Generated Code Do Not Modify
// package org.allbinary.image
#include "hbclass.ch"

CREATE CLASS ImageTypeUtil INHERIT JObject
   VAR f_PNG
   VAR f_JPG
   VAR f_GIF
   VAR f_list
   METHOD initFields_ImageTypeUtil()
   METHOD jinit_ImageTypeUtil_0()
   METHOD isSupported_1(l_mediaFileType)
ENDCLASS

CREATE CLASS ImageTypeUtil_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImageTypeUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageTypeUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageTypeUtil_jstatics
    ::f_SINGLETON := ImageTypeUtil():jinit_ImageTypeUtil_0()
   RETURN Self

METHOD initFields_ImageTypeUtil() CLASS ImageTypeUtil
   ImageTypeUtil_jcls()
    ::f_PNG := e"png"
    ::f_JPG := e"jpg"
    ::f_GIF := e"gif"
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jinit_ImageTypeUtil_0() CLASS ImageTypeUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageTypeUtil()
        Self:f_list:add_1( ::f_JPG )
        Self:f_list:add_1( ::f_GIF )
        Self:f_list:add_1( ::f_PNG )
   RETURN Self

    
METHOD isSupported_1(l_mediaFileType) CLASS ImageTypeUtil
   LOCAL l_index, jvforN66652, l_name
        l_mediaFileType := l_mediaFileType:toLowerCase_0()
        l_index := JR_I32( Self:f_list:size_0() - 1 )
        jvforN66652 := .T.
        DO WHILE IIF( jvforN66652, ( jvforN66652 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_name := Self:f_list:f_objectArray[ l_index + 1 ]
            IF ( l_mediaFileType:compareTo_1( l_name ) == 0 )
                RETURN .T.
            ENDIF
        ENDDO
        RETURN .F.

    
METHOD getInstance_0() CLASS ImageTypeUtil_jstatics
        RETURN ImageTypeUtil_jcls():f_SINGLETON



