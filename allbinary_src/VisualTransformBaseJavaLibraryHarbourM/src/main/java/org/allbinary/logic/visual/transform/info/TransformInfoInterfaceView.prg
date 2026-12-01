// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoInterfaceView INHERIT JObject
   VAR f_transformInfoInterface
   MESSAGE initFields_TransformInfoInterfaceView METHOD jm1()
   METHOD jifaces()
   METHOD jinit_TransformInfoInterfaceView_1(l_transformInfoInterface)
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS TransformInfoInterfaceView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoInterfaceView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoInterfaceView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoInterfaceView_jstatics
   RETURN Self

METHOD jm1() CLASS TransformInfoInterfaceView
   TransformInfoInterfaceView_jcls()
   RETURN Self

METHOD jifaces() CLASS TransformInfoInterfaceView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_TransformInfoInterfaceView_1(l_transformInfoInterface) CLASS TransformInfoInterfaceView
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoInterfaceView()
        Self:f_transformInfoInterface := l_transformInfoInterface
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS TransformInfoInterfaceView
        RETURN ModDomHelper_jcls():createNameValueNodes_3( l_document, TransformInfoData_jcls():getInstance_0():f_NAME, Self:f_transformInfoInterface:toHashMap_0() )



