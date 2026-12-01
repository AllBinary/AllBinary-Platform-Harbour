// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform
#include "hbclass.ch"

CREATE CLASS StoreTransformer INHERIT BasicTransformer
   METHOD initFields_StoreTransformer()
   METHOD jinit_StoreTransformer_2(l_abeClientInformation, l_transformInfoInterface)
ENDCLASS

CREATE CLASS StoreTransformer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreTransformer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreTransformer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreTransformer_jstatics
   RETURN Self

METHOD initFields_StoreTransformer() CLASS StoreTransformer
   StoreTransformer_jcls()
   RETURN Self

    
METHOD jinit_StoreTransformer_2(l_abeClientInformation, l_transformInfoInterface) CLASS StoreTransformer
        ::BasicTransformer:jinit_BasicTransformer_2( l_abeClientInformation, l_transformInfoInterface )
        ::initFields_StoreTransformer()
        ::setURIResolver_1( StoreUriResolver():jinit_StoreUriResolver_2( ::getTransformInfoInterface_0(), ::getURIResolver_0() ) )
   RETURN Self



