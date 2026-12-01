// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info.objectConfig
#include "hbclass.ch"

CREATE CLASS TransformInfoObjectConfigInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_TransformInfoObjectConfigInterface_0 METHOD jm1()
   METHOD containsView_1(l_transformInfoInterface)
   METHOD getName_0()
   METHOD getTransformsGroup_1(l_group)
   METHOD getTransforms_0()
   METHOD getParentTransforms_0()
   METHOD getGroupTransforms_0()
   METHOD getOutputTypeName_0()
   METHOD setOutputTypeName_1(l_value)
   METHOD getInputOutputTypeName_0()
   METHOD getInputOutputTypeFile_0()
   METHOD getImportUriPath_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS TransformInfoObjectConfigInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoObjectConfigInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoObjectConfigInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoObjectConfigInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS TransformInfoObjectConfigInterface
   RETURN " DomDocumentMappingInterface " + ::JObject:jifaces()

METHOD jm1() CLASS TransformInfoObjectConfigInterface
   RETURN Self

    
METHOD containsView_1(l_transformInfoInterface) CLASS TransformInfoObjectConfigInterface
   Break( JR_AbstractMethod( "containsView" ) )
   RETURN NIL

    
METHOD getName_0() CLASS TransformInfoObjectConfigInterface
   Break( JR_AbstractMethod( "getName" ) )
   RETURN NIL

    
METHOD getTransformsGroup_1(l_group) CLASS TransformInfoObjectConfigInterface
   Break( JR_AbstractMethod( "getTransformsGroup" ) )
   RETURN NIL

    
METHOD getTransforms_0() CLASS TransformInfoObjectConfigInterface
   Break( JR_AbstractMethod( "getTransforms" ) )
   RETURN NIL

    
METHOD getParentTransforms_0() CLASS TransformInfoObjectConfigInterface
   Break( JR_AbstractMethod( "getParentTransforms" ) )
   RETURN NIL

    
METHOD getGroupTransforms_0() CLASS TransformInfoObjectConfigInterface
   Break( JR_AbstractMethod( "getGroupTransforms" ) )
   RETURN NIL

    
METHOD getOutputTypeName_0() CLASS TransformInfoObjectConfigInterface
   Break( JR_AbstractMethod( "getOutputTypeName" ) )
   RETURN NIL

    
METHOD setOutputTypeName_1(l_value) CLASS TransformInfoObjectConfigInterface
   Break( JR_AbstractMethod( "setOutputTypeName" ) )
   RETURN NIL

    
METHOD getInputOutputTypeName_0() CLASS TransformInfoObjectConfigInterface
   Break( JR_AbstractMethod( "getInputOutputTypeName" ) )
   RETURN NIL

    
METHOD getInputOutputTypeFile_0() CLASS TransformInfoObjectConfigInterface
   Break( JR_AbstractMethod( "getInputOutputTypeFile" ) )
   RETURN NIL

    
METHOD getImportUriPath_0() CLASS TransformInfoObjectConfigInterface
   Break( JR_AbstractMethod( "getImportUriPath" ) )
   RETURN NIL

    
METHOD toString_0() CLASS TransformInfoObjectConfigInterface
   Break( JR_AbstractMethod( "toString" ) )
   RETURN NIL



