// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS AbTagData INHERIT JObject
   METHOD initFields_AbTagData()
   METHOD jinit_AbTagData_0()
ENDCLASS

CREATE CLASS AbTagData_jstatics
   VAR f_PARENT INIT e"TAG_PARENT"
   METHOD jclinit()
ENDCLASS

FUNCTION AbTagData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbTagData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbTagData_jstatics
   RETURN Self

METHOD initFields_AbTagData() CLASS AbTagData
   AbTagData_jcls()
   RETURN Self

    
METHOD jinit_AbTagData_0() CLASS AbTagData
   ::JObject:jinit_JObject_0()
   ::initFields_AbTagData()
   RETURN Self



