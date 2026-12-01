// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform
#include "hbclass.ch"

CREATE CLASS ContextTransformer INHERIT BasicTransformer
   METHOD initFields_ContextTransformer()
   METHOD jinit_ContextTransformer_2(l_abeClientInformation, l_transformInfoInterface)
ENDCLASS

CREATE CLASS ContextTransformer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ContextTransformer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ContextTransformer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ContextTransformer_jstatics
   RETURN Self

METHOD initFields_ContextTransformer() CLASS ContextTransformer
   ContextTransformer_jcls()
   RETURN Self

    
METHOD jinit_ContextTransformer_2(l_abeClientInformation, l_transformInfoInterface) CLASS ContextTransformer
        ::BasicTransformer:jinit_BasicTransformer_2( l_abeClientInformation, l_transformInfoInterface )
        ::initFields_ContextTransformer()
        ::setURIResolver_1( ContextUriResolver():jinit_ContextUriResolver_1( ::getURIResolver_0() ) )
   RETURN Self



