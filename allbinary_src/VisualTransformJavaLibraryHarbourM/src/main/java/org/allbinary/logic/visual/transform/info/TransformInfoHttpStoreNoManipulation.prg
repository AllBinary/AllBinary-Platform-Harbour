// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoHttpStoreNoManipulation INHERIT TransformInfoHttpStore
   MESSAGE initFields_TransformInfoHttpStor_8c9b4dfe2e METHOD jm1()
   MESSAGE jinit_TransformInfoHttpStoreNoManipulation_2 METHOD jm2(l_propertiesHashMap, l_pageContext)
   METHOD setObjectConfigFile_1(l_value)
   METHOD setObjectConfig_1(l_value)
ENDCLASS

CREATE CLASS TransformInfoHttpStoreNoManipulation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoHttpStoreNoManipulation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoHttpStoreNoManipulation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoHttpStoreNoManipulation_jstatics
   RETURN Self

METHOD jm1() CLASS TransformInfoHttpStoreNoManipulation
   TransformInfoHttpStoreNoManipulation_jcls()
   RETURN Self

    
METHOD jm2(l_propertiesHashMap, l_pageContext) CLASS TransformInfoHttpStoreNoManipulation
        ::TransformInfoHttpStore:jinit_TransformInfoHttpStore_2( l_propertiesHashMap, l_pageContext )
        ::initFields_TransformInfoHttpStor_8c9b4dfe2e()
   RETURN Self

    
METHOD setObjectConfigFile_1(l_value) CLASS TransformInfoHttpStoreNoManipulation
        ::setObjectConfigFileName_1( l_value )
        ::setObjectConfigInterface_1( TransformInfoObjectConfigNoManip_e3f22bce76_jcls():getInstance_0():getInstance_2( Self, ::getObjectConfigFilePath_0() ) )
    RETURN NIL

    
METHOD setObjectConfig_1(l_value) CLASS TransformInfoHttpStoreNoManipulation
        Break( JR_Throwable( Exception():jinit_Exception_1( e"Should not set from config" ) ) )



