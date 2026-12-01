// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS InitTag INHERIT TableTag
   METHOD initFields_InitTag()
   METHOD jinit_InitTag_0()
ENDCLASS

CREATE CLASS InitTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InitTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InitTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InitTag_jstatics
   RETURN Self

METHOD initFields_InitTag() CLASS InitTag
   InitTag_jcls()
   RETURN Self

    
METHOD jinit_InitTag_0() CLASS InitTag
   ::TableTag:jinit_TableTag_0()
   ::initFields_InitTag()
        ::setTagHelperFactory_1( InitHelperFactory():jinit_InitHelperFactory_0() )
        ::setTagRequestHelperFactory_1( InitHelperFactory():jinit_InitHelperFactory_0() )
   RETURN Self



