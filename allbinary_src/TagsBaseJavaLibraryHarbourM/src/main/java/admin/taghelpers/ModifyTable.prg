// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS ModifyTable INHERIT JObject
   VAR f_commonStrings
   VAR f_tagStrings
   METHOD initFields_ModifyTable()
   METHOD jifaces()
   METHOD jinit_ModifyTable_0()
   METHOD insert_0()
   METHOD delete_0()
   METHOD update_0()
ENDCLASS

CREATE CLASS ModifyTable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ModifyTable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ModifyTable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ModifyTable_jstatics
   RETURN Self

METHOD initFields_ModifyTable() CLASS ModifyTable
   ModifyTable_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_tagStrings := TagStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS ModifyTable
   RETURN " ModifyTableInterface " + ::JObject:jifaces()

METHOD jinit_ModifyTable_0() CLASS ModifyTable
   ::JObject:jinit_JObject_0()
   ::initFields_ModifyTable()
   RETURN Self

    
METHOD insert_0() CLASS ModifyTable
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD delete_0() CLASS ModifyTable
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD update_0() CLASS ModifyTable
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



