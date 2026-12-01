// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template
#include "hbclass.ch"

CREATE CLASS TransformTemplateFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_TransformTemplateFactory()
   METHOD jinit_TransformTemplateFactory_0()
   METHOD getInstance_4(l_abeClientInformation, l_templateName, l_propertiesHashMap, l_pageContext)
ENDCLASS

CREATE CLASS TransformTemplateFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TransformTemplateFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformTemplateFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformTemplateFactory_jstatics
    ::f_instance := TransformTemplateFactory():jinit_TransformTemplateFactory_0()
   RETURN Self

METHOD initFields_TransformTemplateFactory() CLASS TransformTemplateFactory
   TransformTemplateFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS TransformTemplateFactory_jstatics
        RETURN TransformTemplateFactory_jcls():f_instance

    
METHOD jinit_TransformTemplateFactory_0() CLASS TransformTemplateFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TransformTemplateFactory()
   RETURN Self

    
METHOD getInstance_4(l_abeClientInformation, l_templateName, l_propertiesHashMap, l_pageContext) CLASS TransformTemplateFactory
   LOCAL l_transformInfoEntity, l_transformInfoInterface, jvrv, jvx := "", jvcN72698, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_transformInfoEntity := TransformInfoEntityBuilder_jcls():getInstance_0()
            l_transformInfoInterface := l_transformInfoEntity:get_3( l_templateName, l_propertiesHashMap, l_pageContext )
            jvrv := TransformInfoObjectFactory_jcls():getInstance_0():getInstance_2( l_abeClientInformation, l_transformInfoInterface )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72698
            IF ValType( jvcN72698 ) != "C"
                jvcN72698 := JR_Caught( jvcN72698 )
                IF JR_InstanceOf( jvcN72698, "Exception" )
                l_e := jvcN72698
            l_error := e"Failed To Get Instance"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( ( ( l_error + l_templateName ) + e"->TemplateFactory" ), Self, e"getInstance(viewName, HashMap, PageContext)", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN72698 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



