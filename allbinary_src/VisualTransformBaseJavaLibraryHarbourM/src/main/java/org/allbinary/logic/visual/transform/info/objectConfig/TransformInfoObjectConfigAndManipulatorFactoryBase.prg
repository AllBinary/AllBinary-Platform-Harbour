// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info.objectConfig
#include "hbclass.ch"

CREATE CLASS TransformInfoObjectConfigAndMani_54d2e52b6e INHERIT JObject
   VAR f_commonStrings
   MESSAGE initFields_TransformInfoObjectCo_810157711a METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_TransformInfoObjectConfigA_9c4a5b4a84 METHOD jm2()
   MESSAGE getInstance_3_AbeClientInformati_b970e978be METHOD jm3(l_abeClientInformation, l_transformInfoInterface, l_objectConfigFileAbPath)
   METHOD getInstance_2(l_abeClientInformation, l_transformInfoInterface)
   MESSAGE getInstance_3_AbeClientInformati_36e54587f3 METHOD jm4(l_abeClientInformation, l_transformInfoInterface, l_document)
   METHOD getInstance_3(a1, a2, a3)
ENDCLASS

CREATE CLASS TransformInfoObjectConfigAndMani_54d2e52b6e_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoObjectConfigAndMani_54d2e52b6e_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoObjectConfigAndMani_54d2e52b6e_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoObjectConfigAndMani_54d2e52b6e_jstatics
   RETURN Self

METHOD jm1() CLASS TransformInfoObjectConfigAndMani_54d2e52b6e
   TransformInfoObjectConfigAndMani_54d2e52b6e_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS TransformInfoObjectConfigAndMani_54d2e52b6e
   RETURN " TransformInfoObjectConfigAndManipulatorFactoryInterface " + ::JObject:jifaces()

METHOD jm2() CLASS TransformInfoObjectConfigAndMani_54d2e52b6e
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoObjectCo_810157711a()
   RETURN Self

    
METHOD jm3(l_abeClientInformation, l_transformInfoInterface, l_objectConfigFileAbPath) CLASS TransformInfoObjectConfigAndMani_54d2e52b6e
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getInstance_2(l_abeClientInformation, l_transformInfoInterface) CLASS TransformInfoObjectConfigAndMani_54d2e52b6e
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD jm4(l_abeClientInformation, l_transformInfoInterface, l_document) CLASS TransformInfoObjectConfigAndMani_54d2e52b6e
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )


METHOD getInstance_3(a1, a2, a3) CLASS TransformInfoObjectConfigAndMani_54d2e52b6e
    IF JR_IsA(a1, "AbeClientInformationInterface") .AND. JR_IsA(a2, "TransformInfoInterface") .AND. JR_IsA(a3, "AbPath")
        RETURN ::getInstance_3_AbeClientInformati_b970e978be(a1, a2, a3)
    ENDIF
    IF JR_IsA(a1, "AbeClientInformationInterface") .AND. JR_IsA(a2, "TransformInfoInterface") .AND. JR_IsA(a3, "Document")
        RETURN ::getInstance_3_AbeClientInformati_36e54587f3(a1, a2, a3)
    ENDIF
    RETURN ::getInstance_3_AbeClientInformati_b970e978be(a1, a2, a3)


