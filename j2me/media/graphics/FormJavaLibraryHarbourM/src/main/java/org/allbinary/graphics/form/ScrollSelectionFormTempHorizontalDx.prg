// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS ScrollSelectionFormTempHorizontalDx INHERIT ItemIndexDx
   VAR f_scrollSelectionForm
   MESSAGE initFields_ScrollSelectionFormTe_0cadcfac3e METHOD jm1()
   MESSAGE jinit_ScrollSelectionFormTempHorizontalDx_1 METHOD jm2(l_scrollSelectionForm)
   METHOD getDx_4(l_index, l_item, l_dx, l_dy)
ENDCLASS

CREATE CLASS ScrollSelectionFormTempHorizontalDx_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScrollSelectionFormTempHorizontalDx_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScrollSelectionFormTempHorizontalDx_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScrollSelectionFormTempHorizontalDx_jstatics
   RETURN Self

METHOD jm1() CLASS ScrollSelectionFormTempHorizontalDx
   ScrollSelectionFormTempHorizontalDx_jcls()
   RETURN Self

    
METHOD jm2(l_scrollSelectionForm) CLASS ScrollSelectionFormTempHorizontalDx
   ::ItemIndexDx:jinit_ItemIndexDx_0()
   ::initFields_ScrollSelectionFormTe_0cadcfac3e()
        Self:f_scrollSelectionForm := l_scrollSelectionForm
   RETURN Self

    
METHOD getDx_4(l_index, l_item, l_dx, l_dy) CLASS ScrollSelectionFormTempHorizontalDx
        RETURN Self:f_scrollSelectionForm:getSelectedIndexForPointTempHorizontalDx_4( l_index, l_item, l_dx, l_dy )



