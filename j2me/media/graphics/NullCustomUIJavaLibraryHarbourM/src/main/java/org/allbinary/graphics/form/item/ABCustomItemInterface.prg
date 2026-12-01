// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include "hbclass.ch"

CREATE CLASS ABCustomItemInterface INHERIT JObject
   METHOD jinit_ABCustomItemInterface_0()
   METHOD getMinimumWidth_0()
   METHOD getMinimumHeight_0()
   METHOD getLabel_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD paintUnselected_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS ABCustomItemInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ABCustomItemInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ABCustomItemInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ABCustomItemInterface_jstatics
   RETURN Self

METHOD jinit_ABCustomItemInterface_0() CLASS ABCustomItemInterface
   RETURN Self

    
METHOD getMinimumWidth_0() CLASS ABCustomItemInterface
   Break( JR_AbstractMethod( "getMinimumWidth" ) )
   RETURN NIL

    
METHOD getMinimumHeight_0() CLASS ABCustomItemInterface
   Break( JR_AbstractMethod( "getMinimumHeight" ) )
   RETURN NIL

    
METHOD getLabel_0() CLASS ABCustomItemInterface
   Break( JR_AbstractMethod( "getLabel" ) )
   RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS ABCustomItemInterface
   Break( JR_AbstractMethod( "paintXY" ) )
   RETURN NIL

    
METHOD paintUnselected_3(l_graphics, l_x, l_y) CLASS ABCustomItemInterface
   Break( JR_AbstractMethod( "paintUnselected" ) )
   RETURN NIL



