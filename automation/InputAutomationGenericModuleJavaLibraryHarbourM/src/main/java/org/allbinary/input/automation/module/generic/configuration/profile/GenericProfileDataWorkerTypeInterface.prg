// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic.configuration.profile
#include "hbclass.ch"

CREATE CLASS GenericProfileDataWorkerTypeInterface INHERIT JObject
   MESSAGE jinit_GenericProfileDataWorkerTy_66b2be17cc METHOD jm1()
   METHOD getName_0()
   METHOD setName_1(l_name)
   METHOD toString_0()
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS GenericProfileDataWorkerTypeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfileDataWorkerTypeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileDataWorkerTypeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileDataWorkerTypeInterface_jstatics
   RETURN Self

METHOD jm1() CLASS GenericProfileDataWorkerTypeInterface
   RETURN Self

    
METHOD getName_0() CLASS GenericProfileDataWorkerTypeInterface
   Break( JR_AbstractMethod( "getName" ) )
   RETURN NIL

    
METHOD setName_1(l_name) CLASS GenericProfileDataWorkerTypeInterface
   Break( JR_AbstractMethod( "setName" ) )
   RETURN NIL

    
METHOD toString_0() CLASS GenericProfileDataWorkerTypeInterface
   Break( JR_AbstractMethod( "toString" ) )
   RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS GenericProfileDataWorkerTypeInterface
   Break( JR_AbstractMethod( "toXmlNode" ) )
   RETURN NIL



