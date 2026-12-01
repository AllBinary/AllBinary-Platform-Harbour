// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info.objectConfig
#include "hbclass.ch"

CREATE CLASS OverrideStoreTransformInfoObjectConfig INHERIT GenericStoreTransformInfoObjectConfig
   MESSAGE initFields_OverrideStoreTransfor_d2f90613b7 METHOD jm1()
   MESSAGE jinit_OverrideStoreTransformInfo_0ac3a98763 METHOD jm2(l_abeClientInformation, l_transformInfoInterface)
   MESSAGE jinit_OverrideStoreTransformInfo_0ac3a98764 METHOD jm3(l_abeClientInformation, l_transformInfoInterface, l_document)
   MESSAGE jinit_OverrideStoreTransformInfo_0ac3a98765 METHOD jm4(l_abeClientInformation, l_transformInfoInterface, l_name, l_type)
   METHOD generate_1(l_objectConfigDocument)
ENDCLASS

CREATE CLASS OverrideStoreTransformInfoObjectConfig_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OverrideStoreTransformInfoObjectConfig_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OverrideStoreTransformInfoObjectConfig_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OverrideStoreTransformInfoObjectConfig_jstatics
   RETURN Self

METHOD jm1() CLASS OverrideStoreTransformInfoObjectConfig
   OverrideStoreTransformInfoObjectConfig_jcls()
   RETURN Self

    
METHOD jm2(l_abeClientInformation, l_transformInfoInterface) CLASS OverrideStoreTransformInfoObjectConfig
        ::GenericStoreTransformInfoObjectConfig:jinit_GenericStoreTransformInfoO_8472edb15a( l_abeClientInformation, l_transformInfoInterface )
        ::initFields_OverrideStoreTransfor_d2f90613b7()
   RETURN Self

    
METHOD jm3(l_abeClientInformation, l_transformInfoInterface, l_document) CLASS OverrideStoreTransformInfoObjectConfig
        ::GenericStoreTransformInfoObjectConfig:jinit_GenericStoreTransformInfoO_8472edb15b( l_abeClientInformation, l_transformInfoInterface, l_document )
        ::initFields_OverrideStoreTransfor_d2f90613b7()
        ::setDocument_1( ::generate_1( ::toXmlDoc_0() ) )
   RETURN Self

    
METHOD jm4(l_abeClientInformation, l_transformInfoInterface, l_name, l_type) CLASS OverrideStoreTransformInfoObjectConfig
        ::GenericStoreTransformInfoObjectConfig:jinit_GenericStoreTransformInfoO_8472edb15c( l_abeClientInformation, l_transformInfoInterface, l_name, l_type )
        ::initFields_OverrideStoreTransfor_d2f90613b7()
        ::setDocument_1( ::generate_1( ::toXmlDoc_0() ) )
   RETURN Self

    
METHOD generate_1(l_objectConfigDocument) CLASS OverrideStoreTransformInfoObjectConfig
   LOCAL l_newObjectConfigDocument
        l_newObjectConfigDocument := ::GenericStoreTransformInfoObjectConfig:generate_1( l_objectConfigDocument )
        RETURN l_newObjectConfigDocument



