// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS MultipleScrollSelectionFormHoriz_e758b7b0c6 INHERIT ItemIndexPaintable
   VAR f_multipleScrollSelectionForm
   MESSAGE initFields_MultipleScrollSelecti_72fc27ac72 METHOD jm1()
   MESSAGE jinit_MultipleScrollSelectionFor_ab19b3145d METHOD jm2(l_multipleScrollSelectionForm)
   METHOD paint_5(l_graphics, l_index, l_item, l_dx, l_dy)
ENDCLASS

CREATE CLASS MultipleScrollSelectionFormHoriz_e758b7b0c6_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MultipleScrollSelectionFormHoriz_e758b7b0c6_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MultipleScrollSelectionFormHoriz_e758b7b0c6_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MultipleScrollSelectionFormHoriz_e758b7b0c6_jstatics
   RETURN Self

METHOD jm1() CLASS MultipleScrollSelectionFormHoriz_e758b7b0c6
   MultipleScrollSelectionFormHoriz_e758b7b0c6_jcls()
   RETURN Self

    
METHOD jm2(l_multipleScrollSelectionForm) CLASS MultipleScrollSelectionFormHoriz_e758b7b0c6
   ::ItemIndexPaintable:jinit_ItemIndexPaintable_0()
   ::initFields_MultipleScrollSelecti_72fc27ac72()
        Self:f_multipleScrollSelectionForm := l_multipleScrollSelectionForm
   RETURN Self

    
METHOD paint_5(l_graphics, l_index, l_item, l_dx, l_dy) CLASS MultipleScrollSelectionFormHoriz_e758b7b0c6
        RETURN Self:f_multipleScrollSelectionForm:paintHorizontal_5( l_graphics, l_index, l_item, l_dx, l_dy )



