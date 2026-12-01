// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS PreGameScrollSelectionForm INHERIT ScrollCurrentSelectionForm
   MESSAGE initFields_PreGameScrollSelectionForm METHOD jm1()
   METHOD jinit_PreGameScrollSelectionForm_5(l_title, l_items, l_formPaintableFactory, l_backgroundBasicColor, l_foregroundBasicColor)
   METHOD init_1(l_rectangle)
ENDCLASS

CREATE CLASS PreGameScrollSelectionForm_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PreGameScrollSelectionForm_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PreGameScrollSelectionForm_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PreGameScrollSelectionForm_jstatics
   RETURN Self

METHOD jm1() CLASS PreGameScrollSelectionForm
   PreGameScrollSelectionForm_jcls()
   RETURN Self

    
METHOD jinit_PreGameScrollSelectionForm_5(l_title, l_items, l_formPaintableFactory, l_backgroundBasicColor, l_foregroundBasicColor) CLASS PreGameScrollSelectionForm
        ::ScrollCurrentSelectionForm:jinit_ScrollCurrentSelectionForm_8( l_title, l_items, l_formPaintableFactory, 0, 3, .F., l_backgroundBasicColor, l_foregroundBasicColor )
        ::initFields_PreGameScrollSelectionForm()
   RETURN Self

    
METHOD init_1(l_rectangle) CLASS PreGameScrollSelectionForm
        ::ScrollCurrentSelectionForm:init_2( l_rectangle, FormTypeFactory_jcls():getInstance_0():f_TEMP_HORIZONTAL_FORM )
    RETURN NIL



