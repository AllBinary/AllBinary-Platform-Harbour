// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS BasicTable INHERIT JObject
   VAR f_commonStrings
   METHOD initFields_BasicTable()
   METHOD jifaces()
   METHOD jinit_BasicTable_0()
   METHOD drop_0()
   METHOD create_0()
   METHOD restore_0()
   METHOD backup_0()
ENDCLASS

CREATE CLASS BasicTable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicTable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicTable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicTable_jstatics
   RETURN Self

METHOD initFields_BasicTable() CLASS BasicTable
   BasicTable_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS BasicTable
   RETURN " BasicTableInterface " + ::JObject:jifaces()

METHOD jinit_BasicTable_0() CLASS BasicTable
   ::JObject:jinit_JObject_0()
   ::initFields_BasicTable()
   RETURN Self

    
METHOD drop_0() CLASS BasicTable
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD create_0() CLASS BasicTable
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD restore_0() CLASS BasicTable
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD backup_0() CLASS BasicTable
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



