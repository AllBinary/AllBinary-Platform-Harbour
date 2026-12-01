// Generated Code Do Not Modify
// package org.allbinary.media.image.filter
#include "hbclass.ch"

CREATE CLASS ImageFileFilter INHERIT FileFilter
   METHOD initFields_ImageFileFilter()
   METHOD jinit_ImageFileFilter_0()
   METHOD accept_1(l_f)
   METHOD getDescription_0()
ENDCLASS

CREATE CLASS ImageFileFilter_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageFileFilter_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageFileFilter_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageFileFilter_jstatics
   RETURN Self

METHOD initFields_ImageFileFilter() CLASS ImageFileFilter
   ImageFileFilter_jcls()
   RETURN Self

METHOD jinit_ImageFileFilter_0() CLASS ImageFileFilter
   ::FileFilter:jinit_FileFilter_0()
   ::initFields_ImageFileFilter()
   RETURN Self

    
METHOD accept_1(l_f) CLASS ImageFileFilter
   LOCAL l_s, l_i, l_ext
        IF l_f:isDirectory_0()
            RETURN .T.
        ENDIF
        l_s := l_f:getName_0()
        l_i := l_s:lastIndexOf_1( JR_CharString( 46 ) )
        IF ( ( l_i > 0 ) .AND. ( l_i < JR_I32( l_s:length_0() - 1 ) ) )
            l_ext := l_s:substring_1( JR_I32( l_i + 1 ) ):toLowerCase_0()
            IF ( l_ext:equals_1( e"jpg" ) .OR. l_ext:equals_1( e"jpeg" ) )
                RETURN .T.
            ENDIF
        ENDIF
        RETURN .F.

    
METHOD getDescription_0() CLASS ImageFileFilter
        RETURN e"Accepts .jpg and .jpeg files"



