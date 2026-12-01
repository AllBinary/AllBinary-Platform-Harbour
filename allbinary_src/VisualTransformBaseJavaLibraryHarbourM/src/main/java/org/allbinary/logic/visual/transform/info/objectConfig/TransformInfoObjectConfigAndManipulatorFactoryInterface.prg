// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info.objectConfig
#include "hbclass.ch"

CREATE CLASS TransformInfoObjectConfigAndMani_afdffda2bc INHERIT JObject
   MESSAGE jinit_TransformInfoObjectConfigA_d27b643fa8 METHOD jm1()
   MESSAGE getInstance_3_AbeClientInformati_b970e978be METHOD jm2(l_abeClientInformation, l_transformInfoInterface, l_objectConfigFileAbPath)
   METHOD getInstance_2(l_abeClientInformation, l_transformInfoInterface)
   MESSAGE getInstance_3_AbeClientInformati_36e54587f3 METHOD jm3(l_abeClientInformation, l_transformInfoInterface, l_document)
   METHOD getInstance_3(a1, a2, a3)
ENDCLASS

CREATE CLASS TransformInfoObjectConfigAndMani_afdffda2bc_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoObjectConfigAndMani_afdffda2bc_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoObjectConfigAndMani_afdffda2bc_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoObjectConfigAndMani_afdffda2bc_jstatics
   RETURN Self

METHOD jm1() CLASS TransformInfoObjectConfigAndMani_afdffda2bc
   RETURN Self

    
METHOD jm2(l_abeClientInformation, l_transformInfoInterface, l_objectConfigFileAbPath) CLASS TransformInfoObjectConfigAndMani_afdffda2bc
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL

    
METHOD getInstance_2(l_abeClientInformation, l_transformInfoInterface) CLASS TransformInfoObjectConfigAndMani_afdffda2bc
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL

    
METHOD jm3(l_abeClientInformation, l_transformInfoInterface, l_document) CLASS TransformInfoObjectConfigAndMani_afdffda2bc
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL


METHOD getInstance_3(a1, a2, a3) CLASS TransformInfoObjectConfigAndMani_afdffda2bc
    IF JR_IsA(a1, "AbeClientInformationInterface") .AND. JR_IsA(a2, "TransformInfoInterface") .AND. JR_IsA(a3, "AbPath")
        RETURN ::getInstance_3_AbeClientInformati_b970e978be(a1, a2, a3)
    ENDIF
    IF JR_IsA(a1, "AbeClientInformationInterface") .AND. JR_IsA(a2, "TransformInfoInterface") .AND. JR_IsA(a3, "Document")
        RETURN ::getInstance_3_AbeClientInformati_36e54587f3(a1, a2, a3)
    ENDIF
    RETURN ::getInstance_3_AbeClientInformati_b970e978be(a1, a2, a3)


