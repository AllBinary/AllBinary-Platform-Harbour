// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS TempHorizontalItemIndexDx INHERIT ItemIndexDx
   VAR f_scrollCurrentSelectionForm
   METHOD initFields_TempHorizontalItemIndexDx()
   METHOD jinit_TempHorizontalItemIndexDx_1(l_scrollCurrentSelectionForm)
   METHOD getDx_4(l_index, l_item, l_dx, l_dy)
ENDCLASS

CREATE CLASS TempHorizontalItemIndexDx_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TempHorizontalItemIndexDx_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TempHorizontalItemIndexDx_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TempHorizontalItemIndexDx_jstatics
   RETURN Self

METHOD initFields_TempHorizontalItemIndexDx() CLASS TempHorizontalItemIndexDx
   TempHorizontalItemIndexDx_jcls()
   RETURN Self

    
METHOD jinit_TempHorizontalItemIndexDx_1(l_scrollCurrentSelectionForm) CLASS TempHorizontalItemIndexDx
   ::ItemIndexDx:jinit_ItemIndexDx_0()
   ::initFields_TempHorizontalItemIndexDx()
        Self:f_scrollCurrentSelectionForm := l_scrollCurrentSelectionForm
   RETURN Self

    
METHOD getDx_4(l_index, l_item, l_dx, l_dy) CLASS TempHorizontalItemIndexDx
        RETURN Self:f_scrollCurrentSelectionForm:getXTempHorizontalForm_4( l_index, l_item, l_dx, l_dy )



