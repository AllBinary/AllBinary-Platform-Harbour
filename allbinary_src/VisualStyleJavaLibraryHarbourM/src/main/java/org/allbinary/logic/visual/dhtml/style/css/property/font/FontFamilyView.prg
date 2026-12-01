// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.style.css.property.font
#include "hbclass.ch"

CREATE CLASS FontFamilyView INHERIT CssPropertyView
   METHOD initFields_FontFamilyView()
   METHOD jinit_FontFamilyView_0()
   METHOD jinit_FontFamilyView_1(l_node)
ENDCLASS

CREATE CLASS FontFamilyView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FontFamilyView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FontFamilyView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FontFamilyView_jstatics
   RETURN Self

METHOD initFields_FontFamilyView() CLASS FontFamilyView
   FontFamilyView_jcls()
   RETURN Self

    
METHOD jinit_FontFamilyView_0() CLASS FontFamilyView
        ::CssPropertyView:jinit_CssPropertyView_1( CssProperty():jinit_CssProperty_1( FontFamilyData_jcls():getInstance_0():f_VALUE ) )
        ::initFields_FontFamilyView()
   RETURN Self

    
METHOD jinit_FontFamilyView_1(l_node) CLASS FontFamilyView
        ::CssPropertyView:jinit_CssPropertyView_1( CssProperty():jinit_CssProperty_1( l_node ) )
        ::initFields_FontFamilyView()
   RETURN Self



