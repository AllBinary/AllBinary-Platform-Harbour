// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS ScrollSelectionFormVerticalPaintable INHERIT ItemIndexPaintable
   VAR f_scrollSelectionForm
   MESSAGE initFields_ScrollSelectionFormVe_513f36a3b0 METHOD jm1()
   MESSAGE jinit_ScrollSelectionFormVerticalPaintable_1 METHOD jm2(l_scrollSelectionForm)
   METHOD paint_5(l_graphics, l_index, l_item, l_dx, l_dy)
ENDCLASS

CREATE CLASS ScrollSelectionFormVerticalPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScrollSelectionFormVerticalPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScrollSelectionFormVerticalPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScrollSelectionFormVerticalPaintable_jstatics
   RETURN Self

METHOD jm1() CLASS ScrollSelectionFormVerticalPaintable
   ScrollSelectionFormVerticalPaintable_jcls()
   RETURN Self

    
METHOD jm2(l_scrollSelectionForm) CLASS ScrollSelectionFormVerticalPaintable
   ::ItemIndexPaintable:jinit_ItemIndexPaintable_0()
   ::initFields_ScrollSelectionFormVe_513f36a3b0()
        Self:f_scrollSelectionForm := l_scrollSelectionForm
   RETURN Self

    
METHOD paint_5(l_graphics, l_index, l_item, l_dx, l_dy) CLASS ScrollSelectionFormVerticalPaintable
        RETURN Self:f_scrollSelectionForm:paintItemVertical_5( l_graphics, l_index, l_item, l_dx, l_dy )



