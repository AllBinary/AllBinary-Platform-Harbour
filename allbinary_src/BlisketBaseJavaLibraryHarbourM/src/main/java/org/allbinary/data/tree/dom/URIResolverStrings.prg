// Generated Code Do Not Modify
// package org.allbinary.data.tree.dom
#include "hbclass.ch"

CREATE CLASS URIResolverStrings INHERIT JObject
   VAR f_IMPORT_URL
   VAR f_ATTEMPT
   VAR f_BASE
   VAR f_NEW_PATH
   VAR f_NOTE
   VAR f_URL_GLOBAL
   VAR f_REQUIRED_EXTENSION
   VAR f_RESOLVE
   METHOD initFields_URIResolverStrings()
   METHOD jinit_URIResolverStrings_0()
ENDCLASS

CREATE CLASS URIResolverStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION URIResolverStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := URIResolverStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS URIResolverStrings_jstatics
    ::f_instance := URIResolverStrings():jinit_URIResolverStrings_0()
   RETURN Self

METHOD initFields_URIResolverStrings() CLASS URIResolverStrings
   URIResolverStrings_jcls()
    ::f_IMPORT_URL := e"/{import url}"
    ::f_ATTEMPT := e"attempt to use xsl:import: href="
    ::f_BASE := e"\nBase= "
    ::f_NEW_PATH := e"\nNew path= "
    ::f_NOTE := e"\nNote: "
    ::f_URL_GLOBAL := e" is a urlglobal"
    ::f_REQUIRED_EXTENSION := e"\nRequired Extension: "
    ::f_RESOLVE := e"resolve"
   RETURN Self

METHOD jinit_URIResolverStrings_0() CLASS URIResolverStrings
   ::JObject:jinit_JObject_0()
   ::initFields_URIResolverStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS URIResolverStrings_jstatics
        RETURN URIResolverStrings_jcls():f_instance



