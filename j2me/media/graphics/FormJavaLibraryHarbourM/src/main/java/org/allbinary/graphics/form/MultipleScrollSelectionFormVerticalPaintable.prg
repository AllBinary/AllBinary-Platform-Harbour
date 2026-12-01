// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS MultipleScrollSelectionFormVerticalPaintable INHERIT ItemIndexPaintable
   VAR f_multipleScrollSelectionForm
   MESSAGE initFields_MultipleScrollSelecti_d5147bb4e0 METHOD jm1()
   MESSAGE jinit_MultipleScrollSelectionFor_c0dddd938b METHOD jm2(l_multipleScrollSelectionForm)
   METHOD paint_5(l_graphics, l_index, l_item, l_dx, l_dy)
ENDCLASS

CREATE CLASS MultipleScrollSelectionFormVerticalPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MultipleScrollSelectionFormVerticalPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MultipleScrollSelectionFormVerticalPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MultipleScrollSelectionFormVerticalPaintable_jstatics
   RETURN Self

METHOD jm1() CLASS MultipleScrollSelectionFormVerticalPaintable
   MultipleScrollSelectionFormVerticalPaintable_jcls()
   RETURN Self

    
METHOD jm2(l_multipleScrollSelectionForm) CLASS MultipleScrollSelectionFormVerticalPaintable
   ::ItemIndexPaintable:jinit_ItemIndexPaintable_0()
   ::initFields_MultipleScrollSelecti_d5147bb4e0()
        Self:f_multipleScrollSelectionForm := l_multipleScrollSelectionForm
   RETURN Self

    
METHOD paint_5(l_graphics, l_index, l_item, l_dx, l_dy) CLASS MultipleScrollSelectionFormVerticalPaintable
        RETURN Self:f_multipleScrollSelectionForm:paintVertical_5( l_graphics, l_index, l_item, l_dx, l_dy )



