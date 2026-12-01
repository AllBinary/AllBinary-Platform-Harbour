// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoBasic INHERIT AbContext
   VAR f_storeFrontInterface
   METHOD initFields_TransformInfoBasic()
   METHOD jifaces()
   METHOD jinit_TransformInfoBasic_3(l_storeFrontInterface, l_propertiesHashMap, l_pageContext)
   METHOD getStoreName_0()
   METHOD log_0()
   METHOD override_1(l_hashMap)
   METHOD getName_0()
   METHOD getObjectFile_0()
   METHOD getObject_0()
   METHOD getObjectConfigInterface_0()
   METHOD setObjectConfigInterface_1(l_transformInfoObjectConfigInterface)
   METHOD getTemplateFilePath_0()
   METHOD getTemplateFile_0()
   METHOD getTemplate_0()
   METHOD getDataFilePath_0()
   METHOD getDataFile_0()
   METHOD getDataDocument_0()
   METHOD setName_1(l_value)
   METHOD setStoreName_1(l_value)
   METHOD setObjectFile_1(l_value)
   METHOD setObject_1(l_anyType)
   METHOD setObjectConfigFile_1(l_value)
   METHOD setTemplateFile_1(l_value)
   METHOD setTemplate_1(l_value)
   METHOD setDataFile_1(l_value)
   METHOD setData_1(l_value)
   METHOD setChild_0()
   METHOD isChild_0()
   METHOD getImportUriPath_0()
   METHOD setImportUriPath_1(l_importUriPath)
   METHOD getKey_0()
   METHOD toVector_0()
   METHOD toHashMap_0()
   METHOD getWeblisketSession_0()
   METHOD getPageContext_0()
   METHOD getPropertiesHashMap_0()
ENDCLASS

CREATE CLASS TransformInfoBasic_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoBasic_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoBasic_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoBasic_jstatics
   RETURN Self

METHOD initFields_TransformInfoBasic() CLASS TransformInfoBasic
   TransformInfoBasic_jcls()
   RETURN Self

METHOD jifaces() CLASS TransformInfoBasic
   RETURN " TransformInfoHttpInterface " + ::AbContext:jifaces()

    
METHOD jinit_TransformInfoBasic_3(l_storeFrontInterface, l_propertiesHashMap, l_pageContext) CLASS TransformInfoBasic
        ::AbContext:jinit_AbContext_2( l_propertiesHashMap, l_pageContext )
        ::initFields_TransformInfoBasic()
        Self:f_storeFrontInterface := l_storeFrontInterface
   RETURN Self

    
METHOD getStoreName_0() CLASS TransformInfoBasic
        RETURN Self:f_storeFrontInterface:getName_0()

    
METHOD log_0() CLASS TransformInfoBasic
        RETURN ::f_commonStrings:f_NOT_IMPLEMENTED

    
METHOD override_1(l_hashMap) CLASS TransformInfoBasic
    RETURN NIL

    
METHOD getName_0() CLASS TransformInfoBasic
        RETURN NIL

    
METHOD getObjectFile_0() CLASS TransformInfoBasic
        RETURN NIL

    
METHOD getObject_0() CLASS TransformInfoBasic
        RETURN NIL

    
METHOD getObjectConfigInterface_0() CLASS TransformInfoBasic
        RETURN NIL

    
METHOD setObjectConfigInterface_1(l_transformInfoObjectConfigInterface) CLASS TransformInfoBasic
    RETURN NIL

    
METHOD getTemplateFilePath_0() CLASS TransformInfoBasic
        RETURN NIL

    
METHOD getTemplateFile_0() CLASS TransformInfoBasic
        RETURN NIL

    
METHOD getTemplate_0() CLASS TransformInfoBasic
        RETURN NIL

    
METHOD getDataFilePath_0() CLASS TransformInfoBasic
        RETURN NIL

    
METHOD getDataFile_0() CLASS TransformInfoBasic
        RETURN NIL

    
METHOD getDataDocument_0() CLASS TransformInfoBasic
        Break( JR_Throwable( Exception():jinit_Exception_1( ::f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD setName_1(l_value) CLASS TransformInfoBasic
    RETURN NIL

    
METHOD setStoreName_1(l_value) CLASS TransformInfoBasic
    RETURN NIL

    
METHOD setObjectFile_1(l_value) CLASS TransformInfoBasic
    RETURN NIL

    
METHOD setObject_1(l_anyType) CLASS TransformInfoBasic
    RETURN NIL

    
METHOD setObjectConfigFile_1(l_value) CLASS TransformInfoBasic
    RETURN NIL

    
METHOD setTemplateFile_1(l_value) CLASS TransformInfoBasic
    RETURN NIL

    
METHOD setTemplate_1(l_value) CLASS TransformInfoBasic
    RETURN NIL

    
METHOD setDataFile_1(l_value) CLASS TransformInfoBasic
    RETURN NIL

    
METHOD setData_1(l_value) CLASS TransformInfoBasic
    RETURN NIL

    
METHOD setChild_0() CLASS TransformInfoBasic
    RETURN NIL

    
METHOD isChild_0() CLASS TransformInfoBasic
        RETURN .T.

    
METHOD getImportUriPath_0() CLASS TransformInfoBasic
        RETURN NIL

    
METHOD setImportUriPath_1(l_importUriPath) CLASS TransformInfoBasic
    RETURN NIL

    
METHOD getKey_0() CLASS TransformInfoBasic
        RETURN NIL

    
METHOD toVector_0() CLASS TransformInfoBasic
        RETURN NIL

    
METHOD toHashMap_0() CLASS TransformInfoBasic
        RETURN NIL

    
METHOD getWeblisketSession_0() CLASS TransformInfoBasic
        RETURN ::AbContext:getWeblisketSession_0()

    
METHOD getPageContext_0() CLASS TransformInfoBasic
        RETURN ::AbContext:getPageContext_0()

    
METHOD getPropertiesHashMap_0() CLASS TransformInfoBasic
        RETURN ::AbContext:getPropertiesHashMap_0()



