// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS CommandCurrentSelectionFormFactory INHERIT JObject
   MESSAGE initFields_CommandCurrentSelecti_fd2d604bb9 METHOD jm1()
   MESSAGE jinit_CommandCurrentSelectionFormFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS CommandCurrentSelectionFormFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_8(l_title, l_items, l_rectangle, l_formType, l_border, l_moveForSmallScreen, l_backgroundBasicColor, l_foregroundBasicColor)
ENDCLASS

FUNCTION CommandCurrentSelectionFormFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CommandCurrentSelectionFormFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CommandCurrentSelectionFormFactory_jstatics
   RETURN Self

METHOD jm1() CLASS CommandCurrentSelectionFormFactory
   CommandCurrentSelectionFormFactory_jcls()
   RETURN Self

METHOD jm2() CLASS CommandCurrentSelectionFormFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CommandCurrentSelecti_fd2d604bb9()
   RETURN Self

    
METHOD getInstance_8(l_title, l_items, l_rectangle, l_formType, l_border, l_moveForSmallScreen, l_backgroundBasicColor, l_foregroundBasicColor) CLASS CommandCurrentSelectionFormFactory_jstatics
   LOCAL l_scrollSelectionForm
        IF Features_jcls():getInstance_0():isFeature_1( TouchFeatureFactory_jcls():getInstance_0():f_TOUCH_ENABLED )
            l_scrollSelectionForm := CommandCurrentSelectionForm():jinit_CommandCurrentSelectionForm_6( l_title, l_items, l_border, l_moveForSmallScreen, l_backgroundBasicColor, l_foregroundBasicColor )
            l_scrollSelectionForm:init_2( l_rectangle, l_formType )
            RETURN l_scrollSelectionForm
        ELSE
            RETURN ScrollSelectionFormNoneFactory_jcls():getInstance_0()
        ENDIF
    RETURN NIL



