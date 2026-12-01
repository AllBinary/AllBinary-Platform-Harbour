// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS Table INHERIT JObject
   VAR f_commonStrings
   METHOD initFields_Table()
   METHOD jifaces()
   METHOD jinit_Table_0()
   METHOD drop_0()
   METHOD create_0()
   METHOD restore_0()
   METHOD backup_0()
   METHOD insert_0()
   METHOD delete_0()
   METHOD update_0()
ENDCLASS

CREATE CLASS Table_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Table_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Table_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Table_jstatics
   RETURN Self

METHOD initFields_Table() CLASS Table
   Table_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS Table
   RETURN " TableInterface " + ::JObject:jifaces()

METHOD jinit_Table_0() CLASS Table
   ::JObject:jinit_JObject_0()
   ::initFields_Table()
   RETURN Self

    
METHOD drop_0() CLASS Table
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD create_0() CLASS Table
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD restore_0() CLASS Table
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD backup_0() CLASS Table
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD insert_0() CLASS Table
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD delete_0() CLASS Table
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD update_0() CLASS Table
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



