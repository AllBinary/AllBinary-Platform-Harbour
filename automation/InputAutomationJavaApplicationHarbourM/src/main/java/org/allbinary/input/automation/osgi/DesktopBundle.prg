// Generated Code Do Not Modify
// package org.allbinary.input.automation.osgi
#include "hbclass.ch"

CREATE CLASS DesktopBundle INHERIT JObject
   VAR f_bundle
   METHOD initFields_DesktopBundle()
   METHOD jinit_DesktopBundle_0()
   METHOD start_0()
ENDCLASS

CREATE CLASS DesktopBundle_jstatics
   VAR f_DESKTOP_SYMBOLIC_NAME INIT e"org.knopflerfish.bundle.desktop"
   METHOD jclinit()
ENDCLASS

FUNCTION DesktopBundle_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DesktopBundle_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DesktopBundle_jstatics
   RETURN Self

METHOD initFields_DesktopBundle() CLASS DesktopBundle
   DesktopBundle_jcls()
   RETURN Self

    
METHOD jinit_DesktopBundle_0() CLASS DesktopBundle
   LOCAL l_bundleContext, l_bundleArray, l_index, jvforN67275, l_bundle, l_symbolicName, l_textJDialog
   ::JObject:jinit_JObject_0()
   ::initFields_DesktopBundle()
        l_bundleContext := InputAutomationBundleActivator_jcls():getBundleContext_0()
        IF ( l_bundleContext != NIL )
            l_bundleArray := l_bundleContext:getBundles_0()
            l_index := 0
            jvforN67275 := .T.
            DO WHILE IIF( jvforN67275, ( jvforN67275 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_bundleArray ) ) )
                l_bundle := l_bundleArray[ l_index + 1 ]
                l_symbolicName := l_bundle:getSymbolicName_0()
                IF ( l_symbolicName:compareTo_1( DesktopBundle_jcls():f_DESKTOP_SYMBOLIC_NAME ) == 0 )
                    Self:f_bundle := l_bundle
                ENDIF
            ENDDO
        ELSE
            l_textJDialog := BasicTextJDialog():jinit_BasicTextJDialog_1( e"BundlContext is Null" )
            l_textJDialog:setVisible_1( .T. )
        ENDIF
   RETURN Self

    
METHOD start_0() CLASS DesktopBundle
        Self:f_bundle:start_0()
    RETURN NIL



