// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS LogTag INHERIT TableTag
   METHOD initFields_LogTag()
   METHOD jinit_LogTag_0()
ENDCLASS

CREATE CLASS LogTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LogTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogTag_jstatics
   RETURN Self

METHOD initFields_LogTag() CLASS LogTag
   LogTag_jcls()
   RETURN Self

    
METHOD jinit_LogTag_0() CLASS LogTag
   ::TableTag:jinit_TableTag_0()
   ::initFields_LogTag()
        ::setTagHelperFactory_1( LogHelperFactory():jinit_LogHelperFactory_0() )
        ::setTagRequestHelperFactory_1( LogHelperFactory():jinit_LogHelperFactory_0() )
   RETURN Self



