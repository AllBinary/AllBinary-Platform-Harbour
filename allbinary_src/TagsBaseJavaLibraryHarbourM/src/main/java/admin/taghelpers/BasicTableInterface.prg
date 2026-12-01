// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS BasicTableInterface INHERIT JObject
   METHOD jinit_BasicTableInterface_0()
   METHOD drop_0()
   METHOD create_0()
   METHOD restore_0()
   METHOD backup_0()
ENDCLASS

CREATE CLASS BasicTableInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicTableInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicTableInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicTableInterface_jstatics
   RETURN Self

METHOD jinit_BasicTableInterface_0() CLASS BasicTableInterface
   RETURN Self

    
METHOD drop_0() CLASS BasicTableInterface
   Break( JR_AbstractMethod( "drop" ) )
   RETURN NIL

    
METHOD create_0() CLASS BasicTableInterface
   Break( JR_AbstractMethod( "create" ) )
   RETURN NIL

    
METHOD restore_0() CLASS BasicTableInterface
   Break( JR_AbstractMethod( "restore" ) )
   RETURN NIL

    
METHOD backup_0() CLASS BasicTableInterface
   Break( JR_AbstractMethod( "backup" ) )
   RETURN NIL



