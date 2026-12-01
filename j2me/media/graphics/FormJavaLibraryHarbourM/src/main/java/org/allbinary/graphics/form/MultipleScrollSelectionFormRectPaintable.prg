// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS MultipleScrollSelectionFormRectPaintable INHERIT Paintable
   VAR f_multipleScrollSelectionForm
   MESSAGE initFields_MultipleScrollSelecti_1c2f59cd32 METHOD jm1()
   MESSAGE jinit_MultipleScrollSelectionFor_32237d43dd METHOD jm2(l_multipleScrollSelectionForm)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS MultipleScrollSelectionFormRectPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MultipleScrollSelectionFormRectPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MultipleScrollSelectionFormRectPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MultipleScrollSelectionFormRectPaintable_jstatics
   RETURN Self

METHOD jm1() CLASS MultipleScrollSelectionFormRectPaintable
   MultipleScrollSelectionFormRectPaintable_jcls()
   RETURN Self

    
METHOD jm2(l_multipleScrollSelectionForm) CLASS MultipleScrollSelectionFormRectPaintable
   ::Paintable:jinit_Paintable_0()
   ::initFields_MultipleScrollSelecti_1c2f59cd32()
        Self:f_multipleScrollSelectionForm := l_multipleScrollSelectionForm
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS MultipleScrollSelectionFormRectPaintable
        Self:f_multipleScrollSelectionForm:fillRect_1( l_graphics )
    RETURN NIL



