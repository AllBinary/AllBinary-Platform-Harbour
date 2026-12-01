// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.actions.script.condition.processors.output
#include "hbclass.ch"

CREATE CLASS ImageActionScriptOutputJPanel INHERIT JPanel
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_capturedImageActionScriptOutputInterface
   VAR f_capturedImageActionJButton
   VAR f_capturedImageActionJDialog
   VAR f_displayJCheckBox
   VAR f_itemTypesJList
   VAR f_jLabel1
   VAR f_jScrollPane1
   VAR f_okJButton
   VAR f_saveJCheckBox
   VAR f_titleJLabel
   MESSAGE initFields_ImageActionScriptOutputJPanel METHOD jm1()
   MESSAGE jinit_ImageActionScriptOutputJPanel_1 METHOD jm2(l_capturedImageActionScriptOutputInterface)
   METHOD set_0()
   METHOD update_0()
   METHOD setImageTypeJlistModel_0()
   METHOD getCapturedImageActionJDialog_0()
   METHOD setCapturedImageActionJDialog_1(l_capturedImageActionJDialog)
   METHOD initComponents_0()
   METHOD displayJCheckBoxActionPerformed_1(l_evt)
   METHOD okJButtonActionPerformed_1(l_evt)
   MESSAGE capturedImageActionJButtonActionPerformed_1 METHOD jm3(l_evt)
ENDCLASS

CREATE CLASS ImageActionScriptOutputJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageActionScriptOutputJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageActionScriptOutputJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageActionScriptOutputJPanel_jstatics
   RETURN Self

METHOD jm1() CLASS ImageActionScriptOutputJPanel
   ImageActionScriptOutputJPanel_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_capturedImageActionScriptOutputInterface) CLASS ImageActionScriptOutputJPanel
   ::JPanel:jinit_JPanel_0()
   ::initFields_ImageActionScriptOutputJPanel()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ::initComponents_0()
        Self:f_capturedImageActionScriptOutputInterface := l_capturedImageActionScriptOutputInterface
        ::set_0()
   RETURN Self

    
METHOD set_0() CLASS ImageActionScriptOutputJPanel
   LOCAL l_imageTypes, l_vector, l_selectedArray, l_size, l_index, jvforN69219, l_imageType
        ::setImageTypeJlistModel_0()
        l_imageTypes := Self:f_capturedImageActionScriptOutputInterface:getImageTypes_0()
        l_vector := l_imageTypes:getVector_0()
        l_selectedArray := JR_NewArray( l_vector:size_0(), 0 )
        l_size := l_vector:size_0()
        l_index := 0
        jvforN69219 := .T.
        DO WHILE IIF( jvforN69219, ( jvforN69219 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_imageType := l_vector:get_1( l_index )
            l_selectedArray[ ( l_index++ ) + 1 ] := l_imageType:getIndex_0()
        ENDDO
        Self:f_itemTypesJList:setSelectedIndices_1( l_selectedArray )
        IF Self:f_capturedImageActionScriptOutputInterface:isSaved_0()
            Self:f_saveJCheckBox:setSelected_1( .T. )
        ENDIF
        IF Self:f_capturedImageActionScriptOutputInterface:isSaved_0()
            Self:f_displayJCheckBox:setSelected_1( .T. )
        ENDIF
        Self:f_capturedImageActionScriptOutputInterface:log_0()
    RETURN NIL

    
METHOD update_0() CLASS ImageActionScriptOutputJPanel
   LOCAL l_anyType, l_imageTypes
        l_anyType := Self:f_itemTypesJList:getSelectedValues_0()
        l_imageTypes := ImageTypes_jcls():valueOf_1( l_anyType )
        Self:f_capturedImageActionScriptOutputInterface:setImageTypes_1( l_imageTypes )
        IF Self:f_saveJCheckBox:isSelected_0()
            Self:f_capturedImageActionScriptOutputInterface:setSaved_1( .T. )
        ELSE
            Self:f_capturedImageActionScriptOutputInterface:setSaved_1( .F. )
        ENDIF
        IF Self:f_displayJCheckBox:isSelected_0()
            Self:f_capturedImageActionScriptOutputInterface:setDisplay_1( .T. )
        ELSE
            Self:f_capturedImageActionScriptOutputInterface:setDisplay_1( .F. )
        ENDIF
        Self:f_capturedImageActionScriptOutputInterface:log_0()
    RETURN NIL

    
METHOD setImageTypeJlistModel_0() CLASS ImageActionScriptOutputJPanel
   LOCAL l_defaultListModel, l_vector, l_size, l_index, jvforN70122, l_imageType
        l_defaultListModel := DefaultListModel():jinit_DefaultListModel_0()
        l_vector := InputImageType_jcls():getAllAsVector_0()
        l_size := l_vector:size_0()
        l_index := 0
        jvforN70122 := .T.
        DO WHILE IIF( jvforN70122, ( jvforN70122 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_imageType := l_vector:get_1( l_index )
            l_defaultListModel:addElement_1( l_imageType:getName_0() )
        ENDDO
        Self:f_itemTypesJList:setModel_1( l_defaultListModel )
    RETURN NIL

    
METHOD getCapturedImageActionJDialog_0() CLASS ImageActionScriptOutputJPanel
        RETURN Self:f_capturedImageActionJDialog

    
METHOD setCapturedImageActionJDialog_1(l_capturedImageActionJDialog) CLASS ImageActionScriptOutputJPanel
        Self:f_capturedImageActionJDialog := l_capturedImageActionJDialog
    RETURN NIL

    
METHOD initComponents_0() CLASS ImageActionScriptOutputJPanel
   LOCAL l_capturedImageActionJDialogLayout, l_layout
        Self:f_capturedImageActionJDialog := JDialog():jinit_JDialog_0()
        Self:f_titleJLabel := JLabel():jinit_JLabel_0()
        Self:f_okJButton := JButton():jinit_JButton_0()
        Self:f_saveJCheckBox := JCheckBox():jinit_JCheckBox_0()
        Self:f_displayJCheckBox := JCheckBox():jinit_JCheckBox_0()
        Self:f_jScrollPane1 := JScrollPane():jinit_JScrollPane_0()
        Self:f_itemTypesJList := JList():jinit_JList_0()
        Self:f_capturedImageActionJButton := JButton():jinit_JButton_0()
        Self:f_jLabel1 := JLabel():jinit_JLabel_0()
        Self:f_capturedImageActionJDialog:setMinimumSize_1( Dimension():jinit_Dimension_2( 250, 250 ) )
        Self:f_titleJLabel:setText_1( e"Image Output Options" )
        Self:f_okJButton:setText_1( e"OK" )
        Self:f_okJButton:addActionListener_1( ImageActionScriptOutputJPanel_Im_a3afe8c716():jinit_ImageActionScriptOutputJPa_98fb0291c3( Self ) )
        Self:f_saveJCheckBox:setText_1( e"Save To File" )
        Self:f_saveJCheckBox:setBorder_1( BorderFactory_jcls():createEmptyBorder_4( 0, 0, 0, 0 ) )
        Self:f_saveJCheckBox:setMargin_1( Insets():jinit_Insets_4( 0, 0, 0, 0 ) )
        Self:f_displayJCheckBox:setText_1( e"Display" )
        Self:f_displayJCheckBox:setBorder_1( BorderFactory_jcls():createEmptyBorder_4( 0, 0, 0, 0 ) )
        Self:f_displayJCheckBox:setMargin_1( Insets():jinit_Insets_4( 0, 0, 0, 0 ) )
        Self:f_displayJCheckBox:addActionListener_1( ImageActionScriptOutputJPanel_Im_a3afe8c717():jinit_ImageActionScriptOutputJPa_98fb029584( Self ) )
        Self:f_itemTypesJList:setModel_1( ImageActionScriptOutputJPanel_Im_a3afe8c718():jinit_ImageActionScriptOutputJPa_98fb029944() )
        Self:f_jScrollPane1:setViewportView_1( Self:f_itemTypesJList )
        l_capturedImageActionJDialogLayout := GroupLayout():jinit_GroupLayout_1( Self:f_capturedImageActionJDialog:getContentPane_0() )
        Self:f_capturedImageActionJDialog:getContentPane_0():setLayout_1( l_capturedImageActionJDialogLayout )
        l_capturedImageActionJDialogLayout:setHorizontalGroup_1( l_capturedImageActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_capturedImageActionJDialogLayout:createSequentialGroup_0():addGroup_1( l_capturedImageActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_capturedImageActionJDialogLayout:createSequentialGroup_0():addGap_3( 61, 61, 61 ):addComponent_1( ::f_titleJLabel ) ):addGroup_1( l_capturedImageActionJDialogLayout:createSequentialGroup_0():addContainerGap_0():addGroup_1( l_capturedImageActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_capturedImageActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_1( ::f_displayJCheckBox ):addComponent_2( ::f_saveJCheckBox, GroupLayout_jcls():f_Alignment:f_TRAILING ) ):addGroup_1( l_capturedImageActionJDialogLayout:createSequentialGroup_0():addGap_3( 84, 84, 84 ):addComponent_1( ::f_okJButton ) ) ) ):addGroup_1( l_capturedImageActionJDialogLayout:createSequentialGroup_0():addContainerGap_0():addComponent_4( ::f_jScrollPane1, GroupLayout_jcls():f_DEFAULT_SIZE, 216, Short_jcls():f_MAX_VALUE ) ) ):addContainerGap_0() ) )
        l_capturedImageActionJDialogLayout:setVerticalGroup_1( l_capturedImageActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_capturedImageActionJDialogLayout:createSequentialGroup_0():addComponent_1( ::f_titleJLabel ):addGap_3( 5, 5, 5 ):addComponent_4( ::f_jScrollPane1, GroupLayout_jcls():f_DEFAULT_SIZE, 105, Short_jcls():f_MAX_VALUE ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_saveJCheckBox ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_displayJCheckBox ):addGap_3( 9, 9, 9 ):addComponent_1( ::f_okJButton ):addContainerGap_0() ) )
        ::setMinimumSize_1( Dimension():jinit_Dimension_2( 100, 0 ) )
        Self:f_capturedImageActionJButton:setText_1( e"Edit" )
        Self:f_capturedImageActionJButton:addActionListener_1( ImageActionScriptOutputJPanel_Im_a3afe8c719():jinit_ImageActionScriptOutputJPa_98fb029d06( Self ) )
        Self:f_jLabel1:setText_1( e"Capture Image:" )
        l_layout := GroupLayout():jinit_GroupLayout_1( Self )
        ::setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addComponent_1( ::f_jLabel1 ):addPreferredGap_3( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED, GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):addComponent_1( ::f_capturedImageActionJButton ) ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel1 ):addComponent_1( ::f_capturedImageActionJButton ) ) )
    RETURN NIL

    
METHOD displayJCheckBoxActionPerformed_1(l_evt) CLASS ImageActionScriptOutputJPanel
    RETURN NIL

    
METHOD okJButtonActionPerformed_1(l_evt) CLASS ImageActionScriptOutputJPanel
        ::update_0()
        ::getCapturedImageActionJDialog_0():setVisible_1( .F. )
    RETURN NIL

    
METHOD jm3(l_evt) CLASS ImageActionScriptOutputJPanel
        ::getCapturedImageActionJDialog_0():setVisible_1( .T. )
    RETURN NIL


CREATE CLASS ImageActionScriptOutputJPanel_Im_a3afe8c716 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageActionScriptOutp_cab4d8cbea METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageActionScriptOutputJPa_98fb0291c3 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageActionScriptOutputJPanel_Im_a3afe8c716_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageActionScriptOutputJPanel_Im_a3afe8c716_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageActionScriptOutputJPanel_Im_a3afe8c716_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageActionScriptOutputJPanel_Im_a3afe8c716_jstatics
   RETURN Self

METHOD jm1() CLASS ImageActionScriptOutputJPanel_Im_a3afe8c716
   ImageActionScriptOutputJPanel_Im_a3afe8c716_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageActionScriptOutputJPanel_Im_a3afe8c716
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageActionScriptOutputJPanel_Im_a3afe8c716
   ::JObject:jinit_JObject_0()
   ::initFields_ImageActionScriptOutp_cab4d8cbea()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageActionScriptOutputJPanel_Im_a3afe8c716
            ::f_jouter:okJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ImageActionScriptOutputJPanel_Im_a3afe8c717 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageActionScriptOutp_cab4d8cbeb METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageActionScriptOutputJPa_98fb029584 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageActionScriptOutputJPanel_Im_a3afe8c717_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageActionScriptOutputJPanel_Im_a3afe8c717_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageActionScriptOutputJPanel_Im_a3afe8c717_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageActionScriptOutputJPanel_Im_a3afe8c717_jstatics
   RETURN Self

METHOD jm1() CLASS ImageActionScriptOutputJPanel_Im_a3afe8c717
   ImageActionScriptOutputJPanel_Im_a3afe8c717_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageActionScriptOutputJPanel_Im_a3afe8c717
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageActionScriptOutputJPanel_Im_a3afe8c717
   ::JObject:jinit_JObject_0()
   ::initFields_ImageActionScriptOutp_cab4d8cbeb()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageActionScriptOutputJPanel_Im_a3afe8c717
            ::f_jouter:displayJCheckBoxActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ImageActionScriptOutputJPanel_Im_a3afe8c718 INHERIT AbstractListModel
   VAR f_strings
   MESSAGE initFields_ImageActionScriptOutp_cab4d8cbec METHOD jm1()
   MESSAGE jinit_ImageActionScriptOutputJPa_98fb029944 METHOD jm2()
   METHOD getSize_0()
   METHOD getElementAt_1(l_i)
ENDCLASS

CREATE CLASS ImageActionScriptOutputJPanel_Im_a3afe8c718_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageActionScriptOutputJPanel_Im_a3afe8c718_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageActionScriptOutputJPanel_Im_a3afe8c718_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageActionScriptOutputJPanel_Im_a3afe8c718_jstatics
   RETURN Self

METHOD jm1() CLASS ImageActionScriptOutputJPanel_Im_a3afe8c718
   ImageActionScriptOutputJPanel_Im_a3afe8c718_jcls()
   RETURN Self

        
METHOD jm2() CLASS ImageActionScriptOutputJPanel_Im_a3afe8c718
            ::AbstractListModel:jinit_AbstractListModel_0(  )
            ::initFields_ImageActionScriptOutp_cab4d8cbec()
            Self:f_strings := { e"Item 1", e"Item 2", e"Item 3", e"Item 4", e"Item 5" }
   RETURN Self

        
METHOD getSize_0() CLASS ImageActionScriptOutputJPanel_Im_a3afe8c718
            RETURN Len( ::f_strings )

        
METHOD getElementAt_1(l_i) CLASS ImageActionScriptOutputJPanel_Im_a3afe8c718
            RETURN ::f_strings[ l_i + 1 ]


CREATE CLASS ImageActionScriptOutputJPanel_Im_a3afe8c719 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageActionScriptOutp_cab4d8cbed METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageActionScriptOutputJPa_98fb029d06 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageActionScriptOutputJPanel_Im_a3afe8c719_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageActionScriptOutputJPanel_Im_a3afe8c719_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageActionScriptOutputJPanel_Im_a3afe8c719_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageActionScriptOutputJPanel_Im_a3afe8c719_jstatics
   RETURN Self

METHOD jm1() CLASS ImageActionScriptOutputJPanel_Im_a3afe8c719
   ImageActionScriptOutputJPanel_Im_a3afe8c719_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageActionScriptOutputJPanel_Im_a3afe8c719
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageActionScriptOutputJPanel_Im_a3afe8c719
   ::JObject:jinit_JObject_0()
   ::initFields_ImageActionScriptOutp_cab4d8cbed()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageActionScriptOutputJPanel_Im_a3afe8c719
            ::f_jouter:capturedImageActionJButtonActionPerformed_1( l_evt )
        RETURN NIL



