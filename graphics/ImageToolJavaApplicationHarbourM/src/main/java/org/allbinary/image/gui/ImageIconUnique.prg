// Generated Code Do Not Modify
// package org.allbinary.image.gui
#include "hbclass.ch"

CREATE CLASS ImageIconUnique INHERIT ImageIcon
   VAR f_id INIT 0
   METHOD initFields_ImageIconUnique()
   METHOD jinit_ImageIconUnique_2(l_bufferedImage, l_index)
   METHOD getId_0()
   METHOD setId_1(l_id)
ENDCLASS

CREATE CLASS ImageIconUnique_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageIconUnique_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageIconUnique_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageIconUnique_jstatics
   RETURN Self

METHOD initFields_ImageIconUnique() CLASS ImageIconUnique
   ImageIconUnique_jcls()
   RETURN Self

    
METHOD jinit_ImageIconUnique_2(l_bufferedImage, l_index) CLASS ImageIconUnique
        ::ImageIcon:jinit_ImageIcon_1( l_bufferedImage )
        ::initFields_ImageIconUnique()
        ::setId_1( l_index )
   RETURN Self

    
METHOD getId_0() CLASS ImageIconUnique
        RETURN Self:f_id

    
METHOD setId_1(l_id) CLASS ImageIconUnique
        Self:f_id := l_id
    RETURN NIL



