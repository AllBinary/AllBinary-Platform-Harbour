// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform
#include "hbclass.ch"

CREATE CLASS TransformInfoCustomUriTransformer INHERIT BasicTransformer
   MESSAGE initFields_TransformInfoCustomUriTransformer METHOD jm1()
   MESSAGE jinit_TransformInfoCustomUriTransformer_2 METHOD jm2(l_abeClientInformation, l_transformInfoInterface)
ENDCLASS

CREATE CLASS TransformInfoCustomUriTransformer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoCustomUriTransformer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoCustomUriTransformer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoCustomUriTransformer_jstatics
   RETURN Self

METHOD jm1() CLASS TransformInfoCustomUriTransformer
   TransformInfoCustomUriTransformer_jcls()
   RETURN Self

    
METHOD jm2(l_abeClientInformation, l_transformInfoInterface) CLASS TransformInfoCustomUriTransformer
   LOCAL l_transformInfoObjectConfigInterface
        ::BasicTransformer:jinit_BasicTransformer_2( l_abeClientInformation, l_transformInfoInterface )
        ::initFields_TransformInfoCustomUriTransformer()
        l_transformInfoObjectConfigInterface := TransformInfoObjectConfigAndMani_0fbf8376fd_jcls():getInstance_0():getInstance_2( l_abeClientInformation, l_transformInfoInterface )
        ::setURIResolver_1( CustomUriResolver():jinit_CustomUriResolver_2( l_transformInfoObjectConfigInterface:getImportUriPath_0(), ::getURIResolver_0() ) )
   RETURN Self



