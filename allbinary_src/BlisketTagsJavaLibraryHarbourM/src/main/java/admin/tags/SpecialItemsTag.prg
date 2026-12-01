// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS SpecialItemsTag INHERIT TableTag
   METHOD initFields_SpecialItemsTag()
   METHOD jinit_SpecialItemsTag_0()
ENDCLASS

CREATE CLASS SpecialItemsTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialItemsTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialItemsTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialItemsTag_jstatics
   RETURN Self

METHOD initFields_SpecialItemsTag() CLASS SpecialItemsTag
   SpecialItemsTag_jcls()
   RETURN Self

    
METHOD jinit_SpecialItemsTag_0() CLASS SpecialItemsTag
   ::TableTag:jinit_TableTag_0()
   ::initFields_SpecialItemsTag()
        ::setTagHelperFactory_1( SpecialItemsHelperFactory():jinit_SpecialItemsHelperFactory_0() )
        ::setTagRequestHelperFactory_1( SpecialItemsRequestHelperFactory():jinit_SpecialItemsRequestHelperFactory_0() )
   RETURN Self



