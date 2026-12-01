// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS ScrollSelectionFormHorizontalDx INHERIT ItemIndexDx
   VAR f_scrollSelectionForm
   MESSAGE initFields_ScrollSelectionFormHorizontalDx METHOD jm1()
   MESSAGE jinit_ScrollSelectionFormHorizontalDx_1 METHOD jm2(l_scrollSelectionForm)
   METHOD getDx_4(l_index, l_item, l_dx, l_dy)
ENDCLASS

CREATE CLASS ScrollSelectionFormHorizontalDx_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScrollSelectionFormHorizontalDx_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScrollSelectionFormHorizontalDx_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScrollSelectionFormHorizontalDx_jstatics
   RETURN Self

METHOD jm1() CLASS ScrollSelectionFormHorizontalDx
   ScrollSelectionFormHorizontalDx_jcls()
   RETURN Self

    
METHOD jm2(l_scrollSelectionForm) CLASS ScrollSelectionFormHorizontalDx
   ::ItemIndexDx:jinit_ItemIndexDx_0()
   ::initFields_ScrollSelectionFormHorizontalDx()
        Self:f_scrollSelectionForm := l_scrollSelectionForm
   RETURN Self

    
METHOD getDx_4(l_index, l_item, l_dx, l_dy) CLASS ScrollSelectionFormHorizontalDx
        RETURN Self:f_scrollSelectionForm:getSelectedIndexForPointHorizontalDx_4( l_index, l_item, l_dx, l_dy )



