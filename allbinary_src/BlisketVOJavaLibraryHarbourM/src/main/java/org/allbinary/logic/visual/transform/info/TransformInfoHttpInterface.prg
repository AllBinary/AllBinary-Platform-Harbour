// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoHttpInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_TransformInfoHttpInterface_0()
   METHOD getWeblisketSession_0()
   METHOD getPageContext_0()
   METHOD getPropertiesHashMap_0()
ENDCLASS

CREATE CLASS TransformInfoHttpInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoHttpInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoHttpInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoHttpInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS TransformInfoHttpInterface
   RETURN " TransformInfoInterface " + ::JObject:jifaces()

METHOD jinit_TransformInfoHttpInterface_0() CLASS TransformInfoHttpInterface
   RETURN Self

    
METHOD getWeblisketSession_0() CLASS TransformInfoHttpInterface
   Break( JR_AbstractMethod( "getWeblisketSession" ) )
   RETURN NIL

    
METHOD getPageContext_0() CLASS TransformInfoHttpInterface
   Break( JR_AbstractMethod( "getPageContext" ) )
   RETURN NIL

    
METHOD getPropertiesHashMap_0() CLASS TransformInfoHttpInterface
   Break( JR_AbstractMethod( "getPropertiesHashMap" ) )
   RETURN NIL



