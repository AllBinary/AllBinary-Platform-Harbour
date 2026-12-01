// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoHttpStoreInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_TransformInfoHttpStoreInterface_0 METHOD jm1()
   METHOD setStoreName_1(l_value)
   METHOD getStoreName_0()
ENDCLASS

CREATE CLASS TransformInfoHttpStoreInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoHttpStoreInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoHttpStoreInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoHttpStoreInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS TransformInfoHttpStoreInterface
   RETURN " TransformInfoHttpInterface " + ::JObject:jifaces()

METHOD jm1() CLASS TransformInfoHttpStoreInterface
   RETURN Self

    
METHOD setStoreName_1(l_value) CLASS TransformInfoHttpStoreInterface
   Break( JR_AbstractMethod( "setStoreName" ) )
   RETURN NIL

    
METHOD getStoreName_0() CLASS TransformInfoHttpStoreInterface
   Break( JR_AbstractMethod( "getStoreName" ) )
   RETURN NIL



