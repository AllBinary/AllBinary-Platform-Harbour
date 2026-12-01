// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic.configuration.profile.actions
#include "hbclass.ch"

CREATE CLASS GenericProfileActionsJPanel INHERIT JPanel
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_genericProfileActions
   VAR f_genericProfileActionJPanel
   VAR f_blankGenericProfileActionJPanel
   VAR f_deleteActionJButton
   VAR f_genericProfileActionsJList
   VAR f_genericProfileActionsJPanel
   VAR f_genericProfileActionsJScrollPane
   VAR f_newActionJButton
   VAR f_newProfileActionJDialog
   VAR f_newProfileActionJLabel
   VAR f_newProfileActionJTextField
   VAR f_okNewProfileActionJButton
   VAR f_saveJButton
   MESSAGE initFields_GenericProfileActionsJPanel METHOD jm1()
   METHOD jinit_GenericProfileActionsJPanel_0()
   METHOD initComponents_0()
   METHOD setModel_0()
   METHOD saveJButtonActionPerformed_1(l_evt)
   METHOD updateProfileActionUI_1(l_profileActionNameString)
   MESSAGE genericProfileActionsJListValueChanged_1 METHOD jm2(l_evt)
   MESSAGE okNewProfileActionJButtonActionPerformed_1 METHOD jm3(l_evt)
   MESSAGE deleteActionJButtonActionPerformed_1 METHOD jm4(l_evt)
   METHOD selectFirstElement_0()
   METHOD getGenericProfileActionJPanel_0()
   METHOD setGenericProfileActionJPanel_1(l_genericProfileActionJPanel)
   METHOD getGenericProfileActions_0()
   METHOD setGenericProfileActions_1(l_genericProfileActions)
   METHOD newActionJButtonActionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS GenericProfileActionsJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfileActionsJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileActionsJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileActionsJPanel_jstatics
   RETURN Self

METHOD jm1() CLASS GenericProfileActionsJPanel
   GenericProfileActionsJPanel_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_GenericProfileActionsJPanel_0() CLASS GenericProfileActionsJPanel
   ::JPanel:jinit_JPanel_0()
   ::initFields_GenericProfileActionsJPanel()
        ::initComponents_0()
   RETURN Self

    
METHOD initComponents_0() CLASS GenericProfileActionsJPanel
   LOCAL l_newProfileActionJDialogLayout, l_blankGenericProfileActionJPanelLayout, l_genericProfileActionsJPanelLayout, l_layout
        Self:f_newProfileActionJDialog := JDialog():jinit_JDialog_0()
        Self:f_newProfileActionJLabel := JLabel():jinit_JLabel_0()
        Self:f_okNewProfileActionJButton := JButton():jinit_JButton_0()
        Self:f_newProfileActionJTextField := JTextField():jinit_JTextField_0()
        Self:f_genericProfileActionsJPanel := JPanel():jinit_JPanel_0()
        Self:f_genericProfileActionsJScrollPane := JScrollPane():jinit_JScrollPane_0()
        Self:f_genericProfileActionsJList := JList():jinit_JList_0()
        Self:f_newActionJButton := JButton():jinit_JButton_0()
        Self:f_deleteActionJButton := JButton():jinit_JButton_0()
        Self:f_saveJButton := JButton():jinit_JButton_0()
        Self:f_blankGenericProfileActionJPanel := JPanel():jinit_JPanel_0()
        Self:f_newProfileActionJDialog:setMinimumSize_1( Dimension():jinit_Dimension_2( 250, 150 ) )
        Self:f_newProfileActionJDialog:setResizable_1( .F. )
        Self:f_newProfileActionJLabel:setText_1( e"New Action Name" )
        Self:f_okNewProfileActionJButton:setText_1( e"Ok" )
        Self:f_okNewProfileActionJButton:addActionListener_1( GenericProfileActionsJPanel_Gene_5ce9a949b2():jinit_GenericProfileActionsJPane_e9171452df( Self ) )
        l_newProfileActionJDialogLayout := GroupLayout():jinit_GroupLayout_1( Self:f_newProfileActionJDialog:getContentPane_0() )
        Self:f_newProfileActionJDialog:getContentPane_0():setLayout_1( l_newProfileActionJDialogLayout )
        l_newProfileActionJDialogLayout:setHorizontalGroup_1( l_newProfileActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_newProfileActionJDialogLayout:createSequentialGroup_0():addGroup_1( l_newProfileActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_newProfileActionJDialogLayout:createSequentialGroup_0():addGap_3( 93, 93, 93 ):addComponent_1( ::f_okNewProfileActionJButton ) ):addGroup_1( l_newProfileActionJDialogLayout:createSequentialGroup_0():addGap_3( 75, 75, 75 ):addComponent_1( ::f_newProfileActionJLabel ) ):addGroup_1( l_newProfileActionJDialogLayout:createSequentialGroup_0():addGap_3( 29, 29, 29 ):addComponent_4( ::f_newProfileActionJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, 178, GroupLayout_jcls():f_PREFERRED_SIZE ) ) ):addContainerGap_2( 34, Short_jcls():f_MAX_VALUE ) ) )
        l_newProfileActionJDialogLayout:setVerticalGroup_1( l_newProfileActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_2( GroupLayout_jcls():f_Alignment:f_TRAILING, l_newProfileActionJDialogLayout:createSequentialGroup_0():addContainerGap_0():addComponent_1( ::f_newProfileActionJLabel ):addGap_3( 21, 21, 21 ):addComponent_4( ::f_newProfileActionJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addPreferredGap_3( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED, 20, Short_jcls():f_MAX_VALUE ):addComponent_1( ::f_okNewProfileActionJButton ):addContainerGap_0() ) )
        Self:f_genericProfileActionsJPanel:setPreferredSize_1( Dimension():jinit_Dimension_2( 10000, 10000 ) )
        Self:f_genericProfileActionsJList:addListSelectionListener_1( GenericProfileActionsJPanel_Gene_5ce9a949b3():jinit_GenericProfileActionsJPane_e9171456a0( Self ) )
        Self:f_genericProfileActionsJScrollPane:setViewportView_1( Self:f_genericProfileActionsJList )
        Self:f_newActionJButton:setText_1( e"New" )
        Self:f_newActionJButton:addActionListener_1( GenericProfileActionsJPanel_Gene_5ce9a949b4():jinit_GenericProfileActionsJPane_e917145a61( Self ) )
        Self:f_deleteActionJButton:setText_1( e"Delete" )
        Self:f_deleteActionJButton:addActionListener_1( GenericProfileActionsJPanel_Gene_5ce9a949b5():jinit_GenericProfileActionsJPane_e917145e22( Self ) )
        Self:f_saveJButton:setText_1( e"Save" )
        Self:f_saveJButton:addActionListener_1( GenericProfileActionsJPanel_Gene_5ce9a949b6():jinit_GenericProfileActionsJPane_e9171461e3( Self ) )
        Self:f_blankGenericProfileActionJPanel:setMinimumSize_1( Dimension():jinit_Dimension_2( 500, 300 ) )
        l_blankGenericProfileActionJPanelLayout := GroupLayout():jinit_GroupLayout_1( Self:f_blankGenericProfileActionJPanel )
        Self:f_blankGenericProfileActionJPanel:setLayout_1( l_blankGenericProfileActionJPanelLayout )
        l_blankGenericProfileActionJPanelLayout:setHorizontalGroup_1( l_blankGenericProfileActionJPanelLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGap_3( 0, 500, Short_jcls():f_MAX_VALUE ) )
        l_blankGenericProfileActionJPanelLayout:setVerticalGroup_1( l_blankGenericProfileActionJPanelLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGap_3( 0, 296, Short_jcls():f_MAX_VALUE ) )
        l_genericProfileActionsJPanelLayout := GroupLayout():jinit_GroupLayout_1( Self:f_genericProfileActionsJPanel )
        Self:f_genericProfileActionsJPanel:setLayout_1( l_genericProfileActionsJPanelLayout )
        l_genericProfileActionsJPanelLayout:setHorizontalGroup_1( l_genericProfileActionsJPanelLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_genericProfileActionsJPanelLayout:createSequentialGroup_0():addComponent_4( ::f_genericProfileActionsJScrollPane, GroupLayout_jcls():f_PREFERRED_SIZE, 95, GroupLayout_jcls():f_PREFERRED_SIZE ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_blankGenericProfileActionJPanel, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ) ):addGroup_1( l_genericProfileActionsJPanelLayout:createSequentialGroup_0():addComponent_1( ::f_newActionJButton ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_deleteActionJButton ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_saveJButton ):addContainerGap_0() ) )
        l_genericProfileActionsJPanelLayout:setVerticalGroup_1( l_genericProfileActionsJPanelLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_genericProfileActionsJPanelLayout:createSequentialGroup_0():addGroup_1( l_genericProfileActionsJPanelLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_newActionJButton ):addComponent_1( ::f_deleteActionJButton ):addComponent_1( ::f_saveJButton ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_genericProfileActionsJPanelLayout:createParallelGroup_2( GroupLayout_jcls():f_Alignment:f_LEADING, .F. ):addComponent_4( ::f_blankGenericProfileActionJPanel, 0, 296, Short_jcls():f_MAX_VALUE ):addComponent_4( ::f_genericProfileActionsJScrollPane, GroupLayout_jcls():f_DEFAULT_SIZE, 296, Short_jcls():f_MAX_VALUE ) ):addContainerGap_2( GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ) ) )
        l_layout := GroupLayout():jinit_GroupLayout_1( Self )
        ::setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addComponent_4( ::f_genericProfileActionsJPanel, GroupLayout_jcls():f_PREFERRED_SIZE, 596, GroupLayout_jcls():f_PREFERRED_SIZE ):addContainerGap_2( GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ) ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_4( ::f_genericProfileActionsJPanel, GroupLayout_jcls():f_PREFERRED_SIZE, 336, GroupLayout_jcls():f_PREFERRED_SIZE ) )
    RETURN NIL

    
METHOD setModel_0() CLASS GenericProfileActionsJPanel
   LOCAL l_defaultListModelHelper
        l_defaultListModelHelper := ::getGenericProfileActions_0():getDefaultListModelHelper_0()
        IF ( l_defaultListModelHelper:getListModel_0():getSize_0() > 0 )
            Self:f_genericProfileActionsJList:setModel_1( l_defaultListModelHelper:getListModel_0() )
        ENDIF
    RETURN NIL

    
METHOD saveJButtonActionPerformed_1(l_evt) CLASS GenericProfileActionsJPanel
   LOCAL jvcN73806, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::getGenericProfileActions_0():save_0()
        RECOVER USING jvcN73806
            IF ValType( jvcN73806 ) != "C"
                jvcN73806 := JR_Caught( jvcN73806 )
                IF JR_InstanceOf( jvcN73806, "Exception" )
                l_e := jvcN73806
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"saveJButtonActionPerformed", l_e )
                ELSE
                    Break( jvcN73806 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD updateProfileActionUI_1(l_profileActionNameString) CLASS GenericProfileActionsJPanel
   LOCAL l_genericProfileAction, l_layout
        Self:f_blankGenericProfileActionJPanel:removeAll_0()
        IF ( l_profileActionNameString != NIL )
            l_genericProfileAction := ::getGenericProfileActions_0():getAction_1( l_profileActionNameString )
            ::setGenericProfileActionJPanel_1( GenericProfileActionJPanel():jinit_GenericProfileActionJPanel_0() )
            ::getGenericProfileActionJPanel_0():setGenericProfileAction_1( l_genericProfileAction )
            ::getGenericProfileActionJPanel_0():updateProfileActionUI_0()
            l_layout := Self:f_blankGenericProfileActionJPanel:getLayout_0()
            l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGap_3( 0, 395, Short_jcls():f_MAX_VALUE ):addComponent_4( ::getGenericProfileActionJPanel_0(), GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) )
            l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGap_3( 0, 256, Short_jcls():f_MAX_VALUE ):addComponent_4( ::getGenericProfileActionJPanel_0(), GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) )
            Self:f_logUtil:putF_3( e"Setting Configuration Profile Actions JPanel", Self, e"genericProfileActionsJListValueChanged" )
        ENDIF
    RETURN NIL

    
METHOD jm2(l_evt) CLASS GenericProfileActionsJPanel
   LOCAL l_profileActionNameString, jvcN74676, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_profileActionNameString := Self:f_genericProfileActionsJList:getSelectedValue_0()
            ::updateProfileActionUI_1( l_profileActionNameString )
        RECOVER USING jvcN74676
            IF ValType( jvcN74676 ) != "C"
                jvcN74676 := JR_Caught( jvcN74676 )
                IF JR_InstanceOf( jvcN74676, "Exception" )
                l_e := jvcN74676
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"genericProfileActionsJListValueChanged", l_e )
                ELSE
                    Break( jvcN74676 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD jm3(l_evt) CLASS GenericProfileActionsJPanel
   LOCAL l_newActionName, jvcN74926, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_newActionName := Self:f_newProfileActionJTextField:getText_0()
            ::getGenericProfileActions_0():add_1( l_newActionName )
            ::setModel_0()
            Self:f_genericProfileActionsJList:setSelectedValue_2( l_newActionName, .T. )
            Self:f_newProfileActionJDialog:setVisible_1( .F. )
            ::updateProfileActionUI_1( l_newActionName )
        RECOVER USING jvcN74926
            IF ValType( jvcN74926 ) != "C"
                jvcN74926 := JR_Caught( jvcN74926 )
                IF JR_InstanceOf( jvcN74926, "Exception" )
                l_e := jvcN74926
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"okNewProfileActionJButtonActionPerformed", l_e )
                ELSE
                    Break( jvcN74926 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD jm4(l_evt) CLASS GenericProfileActionsJPanel
   LOCAL l_anyType, l_index, jvforN75344, l_nextSelectedValueString, jvcN75285, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := Self:f_genericProfileActionsJList:getSelectedValues_0()
            l_index := 0
            jvforN75344 := .T.
            DO WHILE IIF( jvforN75344, ( jvforN75344 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_anyType ) ) )
                l_nextSelectedValueString := l_anyType[ l_index + 1 ]
                ::getGenericProfileActions_0():remove_1( l_nextSelectedValueString )
            ENDDO
            ::selectFirstElement_0()
        RECOVER USING jvcN75285
            IF ValType( jvcN75285 ) != "C"
                jvcN75285 := JR_Caught( jvcN75285 )
                IF JR_InstanceOf( jvcN75285, "Exception" )
                l_e := jvcN75285
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"deleteActionJButtonActionPerformed", l_e )
                ELSE
                    Break( jvcN75285 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD selectFirstElement_0() CLASS GenericProfileActionsJPanel
        ::setModel_0()
        IF ( Self:f_genericProfileActionsJList:getModel_0():getSize_0() > 0 )
            Self:f_genericProfileActionsJList:setSelectedValue_2( Self:f_genericProfileActionsJList:getModel_0():getElementAt_1( 0 ), .T. )
            ::updateProfileActionUI_1( Self:f_genericProfileActionsJList:getModel_0():getElementAt_1( 0 ) )
        ELSE
            Self:f_blankGenericProfileActionJPanel:removeAll_0()
            Self:f_blankGenericProfileActionJPanel:repaint_0()
        ENDIF
    RETURN NIL

    
METHOD getGenericProfileActionJPanel_0() CLASS GenericProfileActionsJPanel
        RETURN Self:f_genericProfileActionJPanel

    
METHOD setGenericProfileActionJPanel_1(l_genericProfileActionJPanel) CLASS GenericProfileActionsJPanel
        Self:f_genericProfileActionJPanel := l_genericProfileActionJPanel
    RETURN NIL

    
METHOD getGenericProfileActions_0() CLASS GenericProfileActionsJPanel
        RETURN Self:f_genericProfileActions

    
METHOD setGenericProfileActions_1(l_genericProfileActions) CLASS GenericProfileActionsJPanel
        Self:f_genericProfileActions := l_genericProfileActions
    RETURN NIL

    
METHOD newActionJButtonActionPerformed_1(l_evt) CLASS GenericProfileActionsJPanel
        Self:f_newProfileActionJDialog:setVisible_1( .T. )
    RETURN NIL


CREATE CLASS GenericProfileActionsJPanel_Gene_5ce9a949b2 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_GenericProfileActions_b76764d886 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GenericProfileActionsJPane_e9171452df METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS GenericProfileActionsJPanel_Gene_5ce9a949b2_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfileActionsJPanel_Gene_5ce9a949b2_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileActionsJPanel_Gene_5ce9a949b2_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileActionsJPanel_Gene_5ce9a949b2_jstatics
   RETURN Self

METHOD jm1() CLASS GenericProfileActionsJPanel_Gene_5ce9a949b2
   GenericProfileActionsJPanel_Gene_5ce9a949b2_jcls()
   RETURN Self

METHOD jifaces() CLASS GenericProfileActionsJPanel_Gene_5ce9a949b2
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS GenericProfileActionsJPanel_Gene_5ce9a949b2
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfileActions_b76764d886()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS GenericProfileActionsJPanel_Gene_5ce9a949b2
            ::f_jouter:okNewProfileActionJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS GenericProfileActionsJPanel_Gene_5ce9a949b3 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_GenericProfileActions_b76764d887 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GenericProfileActionsJPane_e9171456a0 METHOD jm2(l_jouter)
   METHOD valueChanged_1(l_evt)
ENDCLASS

CREATE CLASS GenericProfileActionsJPanel_Gene_5ce9a949b3_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfileActionsJPanel_Gene_5ce9a949b3_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileActionsJPanel_Gene_5ce9a949b3_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileActionsJPanel_Gene_5ce9a949b3_jstatics
   RETURN Self

METHOD jm1() CLASS GenericProfileActionsJPanel_Gene_5ce9a949b3
   GenericProfileActionsJPanel_Gene_5ce9a949b3_jcls()
   RETURN Self

METHOD jifaces() CLASS GenericProfileActionsJPanel_Gene_5ce9a949b3
   RETURN " ListSelectionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS GenericProfileActionsJPanel_Gene_5ce9a949b3
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfileActions_b76764d887()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD valueChanged_1(l_evt) CLASS GenericProfileActionsJPanel_Gene_5ce9a949b3
            ::f_jouter:genericProfileActionsJListValueChanged_1( l_evt )
        RETURN NIL


CREATE CLASS GenericProfileActionsJPanel_Gene_5ce9a949b4 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_GenericProfileActions_b76764d888 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GenericProfileActionsJPane_e917145a61 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS GenericProfileActionsJPanel_Gene_5ce9a949b4_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfileActionsJPanel_Gene_5ce9a949b4_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileActionsJPanel_Gene_5ce9a949b4_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileActionsJPanel_Gene_5ce9a949b4_jstatics
   RETURN Self

METHOD jm1() CLASS GenericProfileActionsJPanel_Gene_5ce9a949b4
   GenericProfileActionsJPanel_Gene_5ce9a949b4_jcls()
   RETURN Self

METHOD jifaces() CLASS GenericProfileActionsJPanel_Gene_5ce9a949b4
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS GenericProfileActionsJPanel_Gene_5ce9a949b4
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfileActions_b76764d888()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS GenericProfileActionsJPanel_Gene_5ce9a949b4
            ::f_jouter:newActionJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS GenericProfileActionsJPanel_Gene_5ce9a949b5 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_GenericProfileActions_b76764d889 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GenericProfileActionsJPane_e917145e22 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS GenericProfileActionsJPanel_Gene_5ce9a949b5_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfileActionsJPanel_Gene_5ce9a949b5_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileActionsJPanel_Gene_5ce9a949b5_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileActionsJPanel_Gene_5ce9a949b5_jstatics
   RETURN Self

METHOD jm1() CLASS GenericProfileActionsJPanel_Gene_5ce9a949b5
   GenericProfileActionsJPanel_Gene_5ce9a949b5_jcls()
   RETURN Self

METHOD jifaces() CLASS GenericProfileActionsJPanel_Gene_5ce9a949b5
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS GenericProfileActionsJPanel_Gene_5ce9a949b5
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfileActions_b76764d889()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS GenericProfileActionsJPanel_Gene_5ce9a949b5
            ::f_jouter:deleteActionJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS GenericProfileActionsJPanel_Gene_5ce9a949b6 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_GenericProfileActions_b76764d88a METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GenericProfileActionsJPane_e9171461e3 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS GenericProfileActionsJPanel_Gene_5ce9a949b6_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfileActionsJPanel_Gene_5ce9a949b6_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileActionsJPanel_Gene_5ce9a949b6_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileActionsJPanel_Gene_5ce9a949b6_jstatics
   RETURN Self

METHOD jm1() CLASS GenericProfileActionsJPanel_Gene_5ce9a949b6
   GenericProfileActionsJPanel_Gene_5ce9a949b6_jcls()
   RETURN Self

METHOD jifaces() CLASS GenericProfileActionsJPanel_Gene_5ce9a949b6
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS GenericProfileActionsJPanel_Gene_5ce9a949b6
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfileActions_b76764d88a()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS GenericProfileActionsJPanel_Gene_5ce9a949b6
            ::f_jouter:saveJButtonActionPerformed_1( l_evt )
        RETURN NIL



