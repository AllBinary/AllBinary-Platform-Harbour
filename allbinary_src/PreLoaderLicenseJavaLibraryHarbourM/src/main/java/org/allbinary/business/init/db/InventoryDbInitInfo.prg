// Generated Code Do Not Modify
// package org.allbinary.business.init.db
#include "hbclass.ch"

CREATE CLASS InventoryDbInitInfo INHERIT DbInitInfo
   METHOD initFields_InventoryDbInitInfo()
   METHOD jinit_InventoryDbInitInfo_0()
   METHOD jinit_InventoryDbInitInfo_1(l_read)
ENDCLASS

CREATE CLASS InventoryDbInitInfo_jstatics
   VAR f_INITFILE INIT e"inventorydbinitdata.dat"
   METHOD jclinit()
ENDCLASS

FUNCTION InventoryDbInitInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventoryDbInitInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventoryDbInitInfo_jstatics
   RETURN Self

METHOD initFields_InventoryDbInitInfo() CLASS InventoryDbInitInfo
   InventoryDbInitInfo_jcls()
   RETURN Self

    
METHOD jinit_InventoryDbInitInfo_0() CLASS InventoryDbInitInfo
        ::DbInitInfo:jinit_DbInitInfo_2( InventoryDbInitInfo_jcls():f_INITFILE, .T. )
        ::initFields_InventoryDbInitInfo()
   RETURN Self

    
METHOD jinit_InventoryDbInitInfo_1(l_read) CLASS InventoryDbInitInfo
        ::DbInitInfo:jinit_DbInitInfo_2( InventoryDbInitInfo_jcls():f_INITFILE, l_read )
        ::initFields_InventoryDbInitInfo()
   RETURN Self



