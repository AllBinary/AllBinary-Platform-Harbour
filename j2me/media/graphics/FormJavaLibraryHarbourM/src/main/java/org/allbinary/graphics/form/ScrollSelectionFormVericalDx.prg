// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS ScrollSelectionFormVericalDx INHERIT ItemIndexDx
   VAR f_scrollSelectionForm
   MESSAGE initFields_ScrollSelectionFormVericalDx METHOD jm1()
   MESSAGE jinit_ScrollSelectionFormVericalDx_1 METHOD jm2(l_scrollSelectionForm)
   METHOD getDx_4(l_index, l_item, l_dx, l_dy)
ENDCLASS

CREATE CLASS ScrollSelectionFormVericalDx_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScrollSelectionFormVericalDx_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScrollSelectionFormVericalDx_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScrollSelectionFormVericalDx_jstatics
   RETURN Self

METHOD jm1() CLASS ScrollSelectionFormVericalDx
   ScrollSelectionFormVericalDx_jcls()
   RETURN Self

    
METHOD jm2(l_scrollSelectionForm) CLASS ScrollSelectionFormVericalDx
   ::ItemIndexDx:jinit_ItemIndexDx_0()
   ::initFields_ScrollSelectionFormVericalDx()
        Self:f_scrollSelectionForm := l_scrollSelectionForm
   RETURN Self

    
METHOD getDx_4(l_index, l_item, l_dx, l_dy) CLASS ScrollSelectionFormVericalDx
        RETURN Self:f_scrollSelectionForm:getSelectedIndexForPointVerticalDx_4( l_index, l_item, l_dx, l_dy )



