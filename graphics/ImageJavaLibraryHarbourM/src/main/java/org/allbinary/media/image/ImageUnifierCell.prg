// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageUnifierCell INHERIT JObject
   VAR f_width
   VAR f_height
   METHOD initFields_ImageUnifierCell()
   METHOD jinit_ImageUnifierCell_2(l_width, l_height)
   METHOD getWidth_0()
   METHOD setWidth_1(l_width)
   METHOD getHeight_0()
   METHOD setHeight_1(l_height)
ENDCLASS

CREATE CLASS ImageUnifierCell_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageUnifierCell_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageUnifierCell_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageUnifierCell_jstatics
   RETURN Self

METHOD initFields_ImageUnifierCell() CLASS ImageUnifierCell
   ImageUnifierCell_jcls()
   RETURN Self

    
METHOD jinit_ImageUnifierCell_2(l_width, l_height) CLASS ImageUnifierCell
   ::JObject:jinit_JObject_0()
   ::initFields_ImageUnifierCell()
        ::setWidth_1( l_width )
        ::setHeight_1( l_height )
   RETURN Self

    
METHOD getWidth_0() CLASS ImageUnifierCell
        RETURN Self:f_width

    
METHOD setWidth_1(l_width) CLASS ImageUnifierCell
        Self:f_width := l_width
    RETURN NIL

    
METHOD getHeight_0() CLASS ImageUnifierCell
        RETURN Self:f_height

    
METHOD setHeight_1(l_height) CLASS ImageUnifierCell
        Self:f_height := l_height
    RETURN NIL



