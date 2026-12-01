// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS HorizontalItemIndexDx INHERIT ItemIndexDx
   VAR f_scrollCurrentSelectionForm
   METHOD initFields_HorizontalItemIndexDx()
   METHOD jinit_HorizontalItemIndexDx_1(l_scrollCurrentSelectionForm)
   METHOD getDx_4(l_index, l_item, l_dx, l_dy)
ENDCLASS

CREATE CLASS HorizontalItemIndexDx_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HorizontalItemIndexDx_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HorizontalItemIndexDx_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HorizontalItemIndexDx_jstatics
   RETURN Self

METHOD initFields_HorizontalItemIndexDx() CLASS HorizontalItemIndexDx
   HorizontalItemIndexDx_jcls()
   RETURN Self

    
METHOD jinit_HorizontalItemIndexDx_1(l_scrollCurrentSelectionForm) CLASS HorizontalItemIndexDx
   ::ItemIndexDx:jinit_ItemIndexDx_0()
   ::initFields_HorizontalItemIndexDx()
        Self:f_scrollCurrentSelectionForm := l_scrollCurrentSelectionForm
   RETURN Self

    
METHOD getDx_4(l_index, l_item, l_dx, l_dy) CLASS HorizontalItemIndexDx
        RETURN Self:f_scrollCurrentSelectionForm:getXHorizontalForm_4( l_index, l_item, l_dx, l_dy )



