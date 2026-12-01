// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS VerticalItemIndexDx INHERIT ItemIndexDx
   VAR f_scrollCurrentSelectionForm
   METHOD initFields_VerticalItemIndexDx()
   METHOD jinit_VerticalItemIndexDx_1(l_scrollCurrentSelectionForm)
   METHOD getDx_4(l_index, l_item, l_dx, l_dy)
ENDCLASS

CREATE CLASS VerticalItemIndexDx_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VerticalItemIndexDx_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VerticalItemIndexDx_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VerticalItemIndexDx_jstatics
   RETURN Self

METHOD initFields_VerticalItemIndexDx() CLASS VerticalItemIndexDx
   VerticalItemIndexDx_jcls()
   RETURN Self

    
METHOD jinit_VerticalItemIndexDx_1(l_scrollCurrentSelectionForm) CLASS VerticalItemIndexDx
   ::ItemIndexDx:jinit_ItemIndexDx_0()
   ::initFields_VerticalItemIndexDx()
        Self:f_scrollCurrentSelectionForm := l_scrollCurrentSelectionForm
   RETURN Self

    
METHOD getDx_4(l_index, l_item, l_dx, l_dy) CLASS VerticalItemIndexDx
        RETURN Self:f_scrollCurrentSelectionForm:getXVerticalForm_4( l_index, l_item, l_dx, l_dy )



