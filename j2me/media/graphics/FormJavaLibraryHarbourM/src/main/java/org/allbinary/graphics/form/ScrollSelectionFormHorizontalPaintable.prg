// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS ScrollSelectionFormHorizontalPaintable INHERIT ItemIndexPaintable
   VAR f_scrollSelectionForm
   MESSAGE initFields_ScrollSelectionFormHo_8f63e22742 METHOD jm1()
   MESSAGE jinit_ScrollSelectionFormHorizon_57e7cee42d METHOD jm2(l_scrollSelectionForm)
   METHOD paint_5(l_graphics, l_index, l_item, l_dx, l_dy)
ENDCLASS

CREATE CLASS ScrollSelectionFormHorizontalPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScrollSelectionFormHorizontalPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScrollSelectionFormHorizontalPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScrollSelectionFormHorizontalPaintable_jstatics
   RETURN Self

METHOD jm1() CLASS ScrollSelectionFormHorizontalPaintable
   ScrollSelectionFormHorizontalPaintable_jcls()
   RETURN Self

    
METHOD jm2(l_scrollSelectionForm) CLASS ScrollSelectionFormHorizontalPaintable
   ::ItemIndexPaintable:jinit_ItemIndexPaintable_0()
   ::initFields_ScrollSelectionFormHo_8f63e22742()
        Self:f_scrollSelectionForm := l_scrollSelectionForm
   RETURN Self

    
METHOD paint_5(l_graphics, l_index, l_item, l_dx, l_dy) CLASS ScrollSelectionFormHorizontalPaintable
        RETURN Self:f_scrollSelectionForm:paintItemHorizontal_5( l_graphics, l_index, l_item, l_dx, l_dy )



