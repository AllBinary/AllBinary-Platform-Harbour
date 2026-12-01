// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS TagHelperFactoryInterface INHERIT JObject
   METHOD jinit_TagHelperFactoryInterface_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS TagHelperFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TagHelperFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TagHelperFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TagHelperFactoryInterface_jstatics
   RETURN Self

METHOD jinit_TagHelperFactoryInterface_0() CLASS TagHelperFactoryInterface
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS TagHelperFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL



