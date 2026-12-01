// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS PermissionItemsTag INHERIT TableTag
   METHOD initFields_PermissionItemsTag()
   METHOD jinit_PermissionItemsTag_0()
ENDCLASS

CREATE CLASS PermissionItemsTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PermissionItemsTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PermissionItemsTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PermissionItemsTag_jstatics
   RETURN Self

METHOD initFields_PermissionItemsTag() CLASS PermissionItemsTag
   PermissionItemsTag_jcls()
   RETURN Self

    
METHOD jinit_PermissionItemsTag_0() CLASS PermissionItemsTag
   ::TableTag:jinit_TableTag_0()
   ::initFields_PermissionItemsTag()
        ::setTagHelperFactory_1( PermissionItemsHelperFactory():jinit_PermissionItemsHelperFactory_0() )
        ::setTagRequestHelperFactory_1( PermissionItemsRequestHelperFactory():jinit_PermissionItemsRequestHelperFactory_0() )
   RETURN Self



