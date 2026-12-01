// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform
#include "hbclass.ch"

CREATE CLASS BasicTransformerInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_BasicTransformerInterface_0()
   METHOD setInputStream_1(l_inputStream)
   METHOD setURIResolver_1(l_uriResolver)
   METHOD getStreamSource_0()
   METHOD getInputStream_0()
   METHOD getURIResolver_0()
   METHOD translate_1(l_xmlDocumentStr)
ENDCLASS

CREATE CLASS BasicTransformerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicTransformerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicTransformerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicTransformerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS BasicTransformerInterface
   RETURN " CompositeTransformInfoInterface " + ::JObject:jifaces()

METHOD jinit_BasicTransformerInterface_0() CLASS BasicTransformerInterface
   RETURN Self

    
METHOD setInputStream_1(l_inputStream) CLASS BasicTransformerInterface
   Break( JR_AbstractMethod( "setInputStream" ) )
   RETURN NIL

    
METHOD setURIResolver_1(l_uriResolver) CLASS BasicTransformerInterface
   Break( JR_AbstractMethod( "setURIResolver" ) )
   RETURN NIL

    
METHOD getStreamSource_0() CLASS BasicTransformerInterface
   Break( JR_AbstractMethod( "getStreamSource" ) )
   RETURN NIL

    
METHOD getInputStream_0() CLASS BasicTransformerInterface
   Break( JR_AbstractMethod( "getInputStream" ) )
   RETURN NIL

    
METHOD getURIResolver_0() CLASS BasicTransformerInterface
   Break( JR_AbstractMethod( "getURIResolver" ) )
   RETURN NIL

    
METHOD translate_1(l_xmlDocumentStr) CLASS BasicTransformerInterface
   Break( JR_AbstractMethod( "translate" ) )
   RETURN NIL



