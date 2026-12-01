// Generated Code Do Not Modify
// package org.allbinary.view
#include "hbclass.ch"

CREATE CLASS StaticViewPosition INHERIT ViewPosition
   METHOD initFields_StaticViewPosition()
   METHOD jinit_StaticViewPosition_3(l_x, l_y, l_z)
   METHOD getX_0()
   METHOD getY_0()
   METHOD getZ_0()
ENDCLASS

CREATE CLASS StaticViewPosition_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StaticViewPosition_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StaticViewPosition_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StaticViewPosition_jstatics
   RETURN Self

METHOD initFields_StaticViewPosition() CLASS StaticViewPosition
   StaticViewPosition_jcls()
   RETURN Self

    
METHOD jinit_StaticViewPosition_3(l_x, l_y, l_z) CLASS StaticViewPosition
        ::ViewPosition:jinit_ViewPosition_3( l_x, l_y, l_z )
        ::initFields_StaticViewPosition()
   RETURN Self

    
METHOD getX_0() CLASS StaticViewPosition
        RETURN ::getRawX_0()

    
METHOD getY_0() CLASS StaticViewPosition
        RETURN ::getRawY_0()

    
METHOD getZ_0() CLASS StaticViewPosition
        RETURN ::getRawZ_0()



