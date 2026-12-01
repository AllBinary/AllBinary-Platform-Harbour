// Generated Code Do Not Modify
// package org.allbinary.media.image.io
#include "hbclass.ch"

CREATE CLASS ImageIOInterface INHERIT JObject
   METHOD jinit_ImageIOInterface_0()
   METHOD save_1(l_frame)
ENDCLASS

CREATE CLASS ImageIOInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageIOInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageIOInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageIOInterface_jstatics
   RETURN Self

METHOD jinit_ImageIOInterface_0() CLASS ImageIOInterface
   RETURN Self

    
METHOD save_1(l_frame) CLASS ImageIOInterface
   Break( JR_AbstractMethod( "save" ) )
   RETURN NIL



