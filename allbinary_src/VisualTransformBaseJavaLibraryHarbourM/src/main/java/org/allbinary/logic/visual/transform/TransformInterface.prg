// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform
#include "hbclass.ch"

CREATE CLASS TransformInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_TransformInterface_0()
   METHOD getTypeId_0()
   METHOD setTransformDocumentInterface_1(l_viewDocumentInterface)
   METHOD getTransformDocumentInterface_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS TransformInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS TransformInterface
   RETURN " DomDocumentMappingInterface CompositeTransformInfoInterface " + ::JObject:jifaces()

METHOD jinit_TransformInterface_0() CLASS TransformInterface
   RETURN Self

    
METHOD getTypeId_0() CLASS TransformInterface
   Break( JR_AbstractMethod( "getTypeId" ) )
   RETURN NIL

    
METHOD setTransformDocumentInterface_1(l_viewDocumentInterface) CLASS TransformInterface
   Break( JR_AbstractMethod( "setTransformDocumentInterface" ) )
   RETURN NIL

    
METHOD getTransformDocumentInterface_0() CLASS TransformInterface
   Break( JR_AbstractMethod( "getTransformDocumentInterface" ) )
   RETURN NIL

    
METHOD view_0() CLASS TransformInterface
   Break( JR_AbstractMethod( "view" ) )
   RETURN NIL



