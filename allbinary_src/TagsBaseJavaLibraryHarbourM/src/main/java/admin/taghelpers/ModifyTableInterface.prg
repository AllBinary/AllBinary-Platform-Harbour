// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS ModifyTableInterface INHERIT JObject
   METHOD jinit_ModifyTableInterface_0()
   METHOD insert_0()
   METHOD delete_0()
   METHOD update_0()
ENDCLASS

CREATE CLASS ModifyTableInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ModifyTableInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ModifyTableInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ModifyTableInterface_jstatics
   RETURN Self

METHOD jinit_ModifyTableInterface_0() CLASS ModifyTableInterface
   RETURN Self

    
METHOD insert_0() CLASS ModifyTableInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL

    
METHOD delete_0() CLASS ModifyTableInterface
   Break( JR_AbstractMethod( "delete" ) )
   RETURN NIL

    
METHOD update_0() CLASS ModifyTableInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL



