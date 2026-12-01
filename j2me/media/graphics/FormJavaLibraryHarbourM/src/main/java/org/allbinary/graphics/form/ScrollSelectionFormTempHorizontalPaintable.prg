// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS ScrollSelectionFormTempHorizontalPaintable INHERIT ItemIndexPaintable
   VAR f_scrollSelectionForm
   MESSAGE initFields_ScrollSelectionFormTe_0480ad7bce METHOD jm1()
   MESSAGE jinit_ScrollSelectionFormTempHor_c01de1c139 METHOD jm2(l_scrollSelectionForm)
   METHOD paint_5(l_graphics, l_index, l_item, l_dx, l_dy)
ENDCLASS

CREATE CLASS ScrollSelectionFormTempHorizontalPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScrollSelectionFormTempHorizontalPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScrollSelectionFormTempHorizontalPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScrollSelectionFormTempHorizontalPaintable_jstatics
   RETURN Self

METHOD jm1() CLASS ScrollSelectionFormTempHorizontalPaintable
   ScrollSelectionFormTempHorizontalPaintable_jcls()
   RETURN Self

    
METHOD jm2(l_scrollSelectionForm) CLASS ScrollSelectionFormTempHorizontalPaintable
   ::ItemIndexPaintable:jinit_ItemIndexPaintable_0()
   ::initFields_ScrollSelectionFormTe_0480ad7bce()
        Self:f_scrollSelectionForm := l_scrollSelectionForm
   RETURN Self

    
METHOD paint_5(l_graphics, l_index, l_item, l_dx, l_dy) CLASS ScrollSelectionFormTempHorizontalPaintable
        RETURN Self:f_scrollSelectionForm:paintItemTempHorizontal_5( l_graphics, l_index, l_item, l_dx, l_dy )



