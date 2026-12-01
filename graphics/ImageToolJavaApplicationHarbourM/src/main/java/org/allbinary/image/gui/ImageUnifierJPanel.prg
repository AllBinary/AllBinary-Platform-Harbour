// Generated Code Do Not Modify
// package org.allbinary.image.gui
#include "hbclass.ch"

CREATE CLASS ImageUnifierJPanel INHERIT JPanel
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_imageStrings
   VAR f_imagesRatioUtil
   VAR f_imageProcessorInput
   VAR f_icon
   VAR f_imageUnifierProperties
   VAR f_result
   VAR f_isImageFillIn INIT .F.
   VAR f_avgRatioJTextField
   VAR f_cellHeightJTextField
   VAR f_cellRatioJTextField
   VAR f_cellWidthJTextField
   VAR f_columnsJTextField
   VAR f_downJButton
   VAR f_fudgeItJButton
   VAR f_imageJList
   VAR f_jButton1
   VAR f_jButton2
   VAR f_jButtonOrder
   VAR f_jLabel1
   VAR f_jLabel2
   VAR f_jLabel3
   VAR f_jLabel4
   VAR f_jLabel5
   VAR f_jLabel6
   VAR f_jPanel1
   VAR f_jScrollPane1
   VAR f_jScrollPane2
   VAR f_rowsJTextField
   VAR f_upJButton
   METHOD initFields_ImageUnifierJPanel()
   METHOD jifaces()
   METHOD jinit_ImageUnifierJPanel_1(l_imageProcessorInput)
   METHOD init_0()
   METHOD updateImage_0()
   METHOD updateImageWithFudgedImages_0()
   METHOD updateImage_1(l_tempBufferedImageArray)
   METHOD updateOnPropertiesChange_0()
   METHOD initComponents_0()
   METHOD jButton2ActionPerformed_1(l_evt)
   METHOD columnsJTextFieldKeyPressed_1(l_evt)
   METHOD columnsJTextFieldKeyTyped_1(l_evt)
   METHOD columnsJTextFieldPropertyChange_1(l_evt)
   METHOD fudgeItJButtonActionPerformed_1(l_evt)
   METHOD cellHeightJTextFieldActionPerformed_1(l_evt)
   METHOD cellWidthJTextFieldActionPerformed_1(l_evt)
   METHOD columnsJTextFieldActionPerformed_1(l_evt)
   METHOD rowsJTextFieldActionPerformed_1(l_evt)
   METHOD jButton1ActionPerformed_1(l_evt)
   METHOD downJButtonActionPerformed_1(l_evt)
   METHOD upJButtonActionPerformed_1(l_evt)
   METHOD jButtonOrderActionPerformed_1(l_evt)
   METHOD getImageProcessorInput_0()
   METHOD setImageProcessorInput_1(l_imageProcessorInput)
ENDCLASS

CREATE CLASS ImageUnifierJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageUnifierJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageUnifierJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageUnifierJPanel_jstatics
   RETURN Self

METHOD initFields_ImageUnifierJPanel() CLASS ImageUnifierJPanel
   ImageUnifierJPanel_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_imageStrings := ImageStrings_jcls():getInstance_0()
    ::f_imagesRatioUtil := ImagesRatioUtil_jcls():getInstance_0()
    ::f_isImageFillIn := .T.
   RETURN Self

METHOD jifaces() CLASS ImageUnifierJPanel
   RETURN " ImageProcessorInputCompositeInterface " + ::JPanel:jifaces()

    
METHOD jinit_ImageUnifierJPanel_1(l_imageProcessorInput) CLASS ImageUnifierJPanel
   ::JPanel:jinit_JPanel_0()
   ::initFields_ImageUnifierJPanel()
        ::initComponents_0()
        ::setImageProcessorInput_1( l_imageProcessorInput )
   RETURN Self

    
METHOD init_0() CLASS ImageUnifierJPanel
   LOCAL l_imageProcessorInput, l_bufferedImageArray, l_defaultListModel, l_index, jvforN76477, l_width, l_height, l_newWidth, l_oldRatio, l_newHeight, l_iconBufferedImage, jvcN76268, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_imageProcessorInput := ::getImageProcessorInput_0()
            l_bufferedImageArray := l_imageProcessorInput:getBufferedImageArray_0()
            Self:f_icon := JR_NewArray( Len( l_bufferedImageArray ), NIL )
            l_defaultListModel := DefaultListModel():jinit_DefaultListModel_0()
            l_index := 0
            jvforN76477 := .T.
            DO WHILE IIF( jvforN76477, ( jvforN76477 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_bufferedImageArray ) ) )
                l_width := l_bufferedImageArray[ l_index + 1 ]:getWidth_0()
                l_height := l_bufferedImageArray[ l_index + 1 ]:getHeight_0()
                l_newWidth := 52
                l_oldRatio := JR_FDiv( l_width, l_height )
                l_newHeight := JR_D2I( (JR_FDiv( JR_D( l_newWidth ), l_oldRatio )) )
                l_iconBufferedImage := ImageUtil_jcls():getInstance_0():createBufferedImage_4( l_bufferedImageArray[ l_index + 1 ], l_newWidth, l_newHeight, .T. )
                Self:f_icon[ l_index + 1 ] := ImageIconUnique():jinit_ImageIconUnique_2( l_iconBufferedImage, l_index )
                l_defaultListModel:addElement_1( Self:f_icon[ l_index + 1 ] )
            ENDDO
            Self:f_imageJList:setModel_1( l_defaultListModel )
            ::updateOnPropertiesChange_0()
        RECOVER USING jvcN76268
            IF ValType( jvcN76268 ) != "C"
                jvcN76268 := JR_Caught( jvcN76268 )
                IF JR_InstanceOf( jvcN76268, "Exception" )
                l_e := jvcN76268
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_INIT, l_e )
                ELSE
                    Break( jvcN76268 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD updateImage_0() CLASS ImageUnifierJPanel
   LOCAL l_bufferedImageArray, l_tempBufferedImageArray, l_index, jvforN77357, l_indexedImageIcon, l_bufferedImage, l_totalImages, l_averageRatio, l_averageRatioString, jvcN77217, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_bufferedImageArray := ::getImageProcessorInput_0():getBufferedImageArray_0()
            l_tempBufferedImageArray := JR_NewArray( Len( l_bufferedImageArray ), NIL )
            l_index := 0
            jvforN77357 := .T.
            DO WHILE IIF( jvforN77357, ( jvforN77357 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_bufferedImageArray ) ) )
                l_indexedImageIcon := Self:f_imageJList:getModel_0():getElementAt_1( l_index )
                l_bufferedImage := ImageUtil_jcls():getInstance_0():createBufferedImage_4( l_bufferedImageArray[ l_indexedImageIcon:getId_0() + 1 ], Self:f_imageUnifierProperties:getImageUnifierCell_0():getWidth_0(), Self:f_imageUnifierProperties:getImageUnifierCell_0():getHeight_0(), .F. )
                l_tempBufferedImageArray[ l_index + 1 ] := l_bufferedImage
            ENDDO
            l_totalImages := ( Self:f_imageUnifierProperties:getRows_0() * Self:f_imageUnifierProperties:getColumns_0() )
            l_averageRatio := Self:f_imagesRatioUtil:getAverage_2( l_tempBufferedImageArray, l_totalImages )
            l_averageRatioString := l_averageRatio:toString_0()
            IF ( l_averageRatioString:length_0() > 4 )
                l_averageRatioString := l_averageRatioString:substring_2( 0, 4 )
            ENDIF
            Self:f_avgRatioJTextField:setText_1( l_averageRatioString )
            Self:f_fudgeItJButton:setEnabled_1( .F. )
            IF ( ! Self:f_imagesRatioUtil:isEqual_2( l_tempBufferedImageArray, l_totalImages ) )
                IF Self:f_isImageFillIn
                    Self:f_fudgeItJButton:setEnabled_1( .T. )
                ENDIF
            ENDIF
            ::updateImage_1( l_tempBufferedImageArray )
        RECOVER USING jvcN77217
            IF ValType( jvcN77217 ) != "C"
                jvcN77217 := JR_Caught( jvcN77217 )
                IF JR_InstanceOf( jvcN77217, "Exception" )
                l_e := jvcN77217
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"updateImage", l_e )
                ELSE
                    Break( jvcN77217 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD updateImageWithFudgedImages_0() CLASS ImageUnifierJPanel
   LOCAL l_bufferedImageArray, l_tempBufferedImageArray, l_index, jvforN78436, l_indexedImageIcon, l_bufferedImage, l_totalImages, l_averageRatio, l_fudgedBufferedImageArray, jvcN78296, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_bufferedImageArray := ::getImageProcessorInput_0():getBufferedImageArray_0()
            l_tempBufferedImageArray := JR_NewArray( Len( l_bufferedImageArray ), NIL )
            l_index := 0
            jvforN78436 := .T.
            DO WHILE IIF( jvforN78436, ( jvforN78436 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_bufferedImageArray ) ) )
                l_indexedImageIcon := Self:f_imageJList:getModel_0():getElementAt_1( l_index )
                l_bufferedImage := ImageUtil_jcls():getInstance_0():createBufferedImage_4( l_bufferedImageArray[ l_indexedImageIcon:getId_0() + 1 ], Self:f_imageUnifierProperties:getImageUnifierCell_0():getWidth_0(), Self:f_imageUnifierProperties:getImageUnifierCell_0():getHeight_0(), .F. )
                l_tempBufferedImageArray[ l_index + 1 ] := l_bufferedImage
            ENDDO
            l_totalImages := ( Self:f_imageUnifierProperties:getRows_0() * Self:f_imageUnifierProperties:getColumns_0() )
            l_averageRatio := Self:f_imagesRatioUtil:getAverage_2( l_tempBufferedImageArray, l_totalImages )
            l_fudgedBufferedImageArray := ::f_imagesRatioUtil:fudge_3( l_tempBufferedImageArray, l_totalImages, l_averageRatio )
            ::updateImage_1( l_fudgedBufferedImageArray )
        RECOVER USING jvcN78296
            IF ValType( jvcN78296 ) != "C"
                jvcN78296 := JR_Caught( jvcN78296 )
                IF JR_InstanceOf( jvcN78296, "Exception" )
                l_e := jvcN78296
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"updateImageWithFudgedImages", l_e )
                ELSE
                    Break( jvcN78296 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD updateImage_1(l_tempBufferedImageArray) CLASS ImageUnifierJPanel
   LOCAL l_image, l_label
        Self:f_result := ImageUnifierUtil_jcls():getInstance_0():getImage_2( l_tempBufferedImageArray, Self:f_imageUnifierProperties )
        l_image := ImageIcon():jinit_ImageIcon_1( Self:f_result )
        l_label := JLabel():jinit_JLabel_1( l_image )
        Self:f_jScrollPane2:getViewport_0():add_1( l_label )
        ::updateUI_0()
    RETURN NIL

    
METHOD updateOnPropertiesChange_0() CLASS ImageUnifierJPanel
   LOCAL l_imageUnifierCell, l_cellRatio, l_cellRatioString
        IF ( ( ( ( Self:f_rowsJTextField:getText_0():length_0() > 0 ) .AND. ( Self:f_columnsJTextField:getText_0():length_0() > 0 ) ) .AND. ( Self:f_cellWidthJTextField:getText_0():length_0() > 0 ) ) .AND. ( Self:f_cellHeightJTextField:getText_0():length_0() > 0 ) )
            Self:f_imageUnifierProperties := ImageUnifierProperties():jinit_ImageUnifierProperties_0()
            Self:f_imageUnifierProperties:setRows_1( Self:f_rowsJTextField:getText_0() )
            Self:f_imageUnifierProperties:setColumns_1( Self:f_columnsJTextField:getText_0() )
            l_imageUnifierCell := ImageUnifierCell():jinit_ImageUnifierCell_2( Self:f_cellWidthJTextField:getText_0(), Self:f_cellHeightJTextField:getText_0() )
            Self:f_imageUnifierProperties:setImageUnifierCell_1( l_imageUnifierCell )
            l_cellRatio := (JR_FDiv( JR_D( l_imageUnifierCell:getWidth_0() ), l_imageUnifierCell:getHeight_0() ))
            l_cellRatioString := l_cellRatio:toString_0()
            IF ( l_cellRatioString:length_0() > 4 )
                l_cellRatioString := l_cellRatioString:substring_2( 0, 4 )
            ENDIF
            Self:f_cellRatioJTextField:setText_1( l_cellRatioString )
            ::updateImage_0()
        ENDIF
    RETURN NIL

    
METHOD initComponents_0() CLASS ImageUnifierJPanel
   LOCAL l_commonPhoneStrings, l_jPanel1Layout, l_layout
        l_commonPhoneStrings := CommonPhoneStrings_jcls():getInstance_0()
        Self:f_jScrollPane1 := JScrollPane():jinit_JScrollPane_0()
        Self:f_imageJList := JList():jinit_JList_0()
        Self:f_jScrollPane2 := JScrollPane():jinit_JScrollPane_0()
        Self:f_jPanel1 := JPanel():jinit_JPanel_0()
        Self:f_jButton1 := JButton():jinit_JButton_0()
        Self:f_upJButton := JButton():jinit_JButton_0()
        Self:f_downJButton := JButton():jinit_JButton_0()
        Self:f_fudgeItJButton := JButton():jinit_JButton_0()
        Self:f_jLabel2 := JLabel():jinit_JLabel_0()
        Self:f_columnsJTextField := JTextField():jinit_JTextField_0()
        Self:f_jLabel1 := JLabel():jinit_JLabel_0()
        Self:f_rowsJTextField := JTextField():jinit_JTextField_0()
        Self:f_jLabel3 := JLabel():jinit_JLabel_0()
        Self:f_cellWidthJTextField := JTextField():jinit_JTextField_0()
        Self:f_jLabel4 := JLabel():jinit_JLabel_0()
        Self:f_cellHeightJTextField := JTextField():jinit_JTextField_0()
        Self:f_jLabel5 := JLabel():jinit_JLabel_0()
        Self:f_cellRatioJTextField := JTextField():jinit_JTextField_0()
        Self:f_jLabel6 := JLabel():jinit_JLabel_0()
        Self:f_avgRatioJTextField := JTextField():jinit_JTextField_0()
        Self:f_jButton2 := JButton():jinit_JButton_0()
        Self:f_jButtonOrder := JButton():jinit_JButton_0()
        ::setMinimumSize_1( Dimension():jinit_Dimension_2( 500, 375 ) )
        ::setPreferredSize_1( Dimension():jinit_Dimension_2( 0, 0 ) )
        Self:f_imageJList:setMinimumSize_1( Dimension():jinit_Dimension_2( 50, 0 ) )
        Self:f_jScrollPane1:setViewportView_1( Self:f_imageJList )
        Self:f_jButton1:setText_1( e"Save" )
        Self:f_jButton1:addActionListener_1( ImageUnifierJPanel_ImageUnifierJ_5343281866():jinit_ImageUnifierJPanel_ImageUn_fa665f5d53( Self ) )
        Self:f_upJButton:setText_1( e"Up" )
        Self:f_upJButton:addActionListener_1( ImageUnifierJPanel_ImageUnifierJ_5343281867():jinit_ImageUnifierJPanel_ImageUn_fa665f6114( Self ) )
        Self:f_downJButton:setText_1( e"Down" )
        Self:f_downJButton:addActionListener_1( ImageUnifierJPanel_ImageUnifierJ_5343281868():jinit_ImageUnifierJPanel_ImageUn_fa665f64d5( Self ) )
        Self:f_fudgeItJButton:setText_1( e"Fudge It!" )
        Self:f_fudgeItJButton:addActionListener_1( ImageUnifierJPanel_ImageUnifierJ_5343281869():jinit_ImageUnifierJPanel_ImageUn_fa665f6896( Self ) )
        Self:f_jLabel2:setText_1( e"Columns:" )
        Self:f_columnsJTextField:setText_1( l_commonPhoneStrings:f_TWO )
        Self:f_columnsJTextField:addActionListener_1( ImageUnifierJPanel_ImageUnifierJ_534328186a():jinit_ImageUnifierJPanel_ImageUn_fa665f6c57( Self ) )
        Self:f_columnsJTextField:addPropertyChangeListener_1( ImageUnifierJPanel_ImageUnifierJ_534328186b():jinit_ImageUnifierJPanel_ImageUn_fa665f7018( Self ) )
        Self:f_columnsJTextField:addKeyListener_1( ImageUnifierJPanel_ImageUnifierJ_534328186c():jinit_ImageUnifierJPanel_ImageUn_fa665f73d9( Self ) )
        Self:f_jLabel1:setText_1( e"Rows:" )
        Self:f_rowsJTextField:setText_1( l_commonPhoneStrings:f_TWO )
        Self:f_rowsJTextField:addActionListener_1( ImageUnifierJPanel_ImageUnifierJ_534328186d():jinit_ImageUnifierJPanel_ImageUn_fa665f779a( Self ) )
        Self:f_jLabel3:setText_1( e"Cell Width:" )
        Self:f_cellWidthJTextField:setText_1( e"200" )
        Self:f_cellWidthJTextField:addActionListener_1( ImageUnifierJPanel_ImageUnifierJ_534328186e():jinit_ImageUnifierJPanel_ImageUn_fa665f7b5b( Self ) )
        Self:f_jLabel4:setText_1( e"Cell Height:" )
        Self:f_cellHeightJTextField:setText_1( e"150" )
        Self:f_cellHeightJTextField:addActionListener_1( ImageUnifierJPanel_ImageUnifierJ_1521daf48a():jinit_ImageUnifierJPanel_ImageUn_52658ba261( Self ) )
        Self:f_jLabel5:setText_1( e"Cell Ratio:" )
        Self:f_cellRatioJTextField:setEditable_1( .F. )
        Self:f_jLabel6:setText_1( e"Avg Image Ratio:" )
        Self:f_avgRatioJTextField:setEditable_1( .F. )
        Self:f_jButton2:setText_1( Self:f_commonStrings:f_UPDATE )
        Self:f_jButton2:addActionListener_1( ImageUnifierJPanel_ImageUnifierJ_1521daf48b():jinit_ImageUnifierJPanel_ImageUn_52658ba622( Self ) )
        Self:f_jButtonOrder:setText_1( e"Order" )
        Self:f_jButtonOrder:addActionListener_1( ImageUnifierJPanel_ImageUnifierJ_1521daf48c():jinit_ImageUnifierJPanel_ImageUn_52658ba9e3( Self ) )
        l_jPanel1Layout := GroupLayout():jinit_GroupLayout_1( Self:f_jPanel1 )
        Self:f_jPanel1:setLayout_1( l_jPanel1Layout )
        l_jPanel1Layout:setHorizontalGroup_1( l_jPanel1Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_2( GroupLayout_jcls():f_Alignment:f_TRAILING, l_jPanel1Layout:createSequentialGroup_0():addContainerGap_0():addGroup_1( l_jPanel1Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_TRAILING ):addComponent_4( ::f_jButton1, GroupLayout_jcls():f_DEFAULT_SIZE, 151, Short_jcls():f_MAX_VALUE ):addGroup_1( l_jPanel1Layout:createSequentialGroup_0():addComponent_4( ::f_upJButton, GroupLayout_jcls():f_PREFERRED_SIZE, 71, GroupLayout_jcls():f_PREFERRED_SIZE ):addPreferredGap_3( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED, 10, Short_jcls():f_MAX_VALUE ):addComponent_4( ::f_downJButton, GroupLayout_jcls():f_PREFERRED_SIZE, 70, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addComponent_5( ::f_fudgeItJButton, GroupLayout_jcls():f_Alignment:f_LEADING, GroupLayout_jcls():f_DEFAULT_SIZE, 151, Short_jcls():f_MAX_VALUE ):addGroup_2( GroupLayout_jcls():f_Alignment:f_LEADING, l_jPanel1Layout:createSequentialGroup_0():addComponent_1( ::f_jLabel3 ):addPreferredGap_3( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED, 99, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addGroup_2( GroupLayout_jcls():f_Alignment:f_LEADING, l_jPanel1Layout:createSequentialGroup_0():addComponent_1( ::f_jLabel4 ):addPreferredGap_3( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED, 96, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addComponent_5( ::f_avgRatioJTextField, GroupLayout_jcls():f_Alignment:f_LEADING, GroupLayout_jcls():f_DEFAULT_SIZE, 151, Short_jcls():f_MAX_VALUE ):addComponent_5( ::f_jLabel6, GroupLayout_jcls():f_Alignment:f_LEADING, GroupLayout_jcls():f_DEFAULT_SIZE, 151, Short_jcls():f_MAX_VALUE ):addComponent_5( ::f_cellRatioJTextField, GroupLayout_jcls():f_Alignment:f_LEADING, GroupLayout_jcls():f_DEFAULT_SIZE, 151, Short_jcls():f_MAX_VALUE ):addComponent_5( ::f_jLabel5, GroupLayout_jcls():f_Alignment:f_LEADING, GroupLayout_jcls():f_DEFAULT_SIZE, 151, Short_jcls():f_MAX_VALUE ):addComponent_5( ::f_cellHeightJTextField, GroupLayout_jcls():f_Alignment:f_LEADING, GroupLayout_jcls():f_DEFAULT_SIZE, 151, Short_jcls():f_MAX_VALUE ):addComponent_5( ::f_cellWidthJTextField, GroupLayout_jcls():f_Alignment:f_LEADING, GroupLayout_jcls():f_DEFAULT_SIZE, 151, Short_jcls():f_MAX_VALUE ):addComponent_5( ::f_jButton2, GroupLayout_jcls():f_Alignment:f_LEADING, GroupLayout_jcls():f_DEFAULT_SIZE, 151, Short_jcls():f_MAX_VALUE ):addGroup_2( GroupLayout_jcls():f_Alignment:f_LEADING, l_jPanel1Layout:createSequentialGroup_0():addGroup_1( l_jPanel1Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_1( ::f_jLabel2 ):addComponent_1( ::f_jLabel1 ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_jPanel1Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_4( ::f_rowsJTextField, GroupLayout_jcls():f_DEFAULT_SIZE, 103, Short_jcls():f_MAX_VALUE ):addGroup_1( l_jPanel1Layout:createSequentialGroup_0():addComponent_4( ::f_columnsJTextField, GroupLayout_jcls():f_DEFAULT_SIZE, 102, Short_jcls():f_MAX_VALUE ):addGap_3( 1, 1, 1 ) ) ) ):addComponent_4( ::f_jButtonOrder, GroupLayout_jcls():f_DEFAULT_SIZE, 151, Short_jcls():f_MAX_VALUE ) ):addContainerGap_0() ) )
        l_jPanel1Layout:setVerticalGroup_1( l_jPanel1Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_jPanel1Layout:createSequentialGroup_0():addContainerGap_0():addComponent_1( ::f_jButton1 ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_jPanel1Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_upJButton ):addComponent_1( ::f_downJButton ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_jButtonOrder ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_fudgeItJButton ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_jPanel1Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel2 ):addComponent_4( ::f_columnsJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_jPanel1Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel1 ):addComponent_4( ::f_rowsJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_jLabel3 ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_cellWidthJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_jLabel4 ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_cellHeightJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_jButton2 ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_jLabel5 ):addPreferredGap_3( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED, GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):addComponent_4( ::f_cellRatioJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addGap_3( 7, 7, 7 ):addComponent_1( ::f_jLabel6 ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_avgRatioJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addGap_3( 66, 66, 66 ) ) )
        l_layout := GroupLayout():jinit_GroupLayout_1( Self )
        ::setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addComponent_4( ::f_jScrollPane1, GroupLayout_jcls():f_PREFERRED_SIZE, 84, GroupLayout_jcls():f_PREFERRED_SIZE ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_jPanel1, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_jScrollPane2, GroupLayout_jcls():f_DEFAULT_SIZE, 527, Short_jcls():f_MAX_VALUE ) ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_2( GroupLayout_jcls():f_Alignment:f_TRAILING, l_layout:createSequentialGroup_0():addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_TRAILING ):addComponent_5( ::f_jPanel1, GroupLayout_jcls():f_Alignment:f_LEADING, 0, 445, Short_jcls():f_MAX_VALUE ):addComponent_5( ::f_jScrollPane2, GroupLayout_jcls():f_Alignment:f_LEADING, GroupLayout_jcls():f_DEFAULT_SIZE, 445, Short_jcls():f_MAX_VALUE ):addComponent_5( ::f_jScrollPane1, GroupLayout_jcls():f_Alignment:f_LEADING, GroupLayout_jcls():f_DEFAULT_SIZE, 445, Short_jcls():f_MAX_VALUE ) ):addContainerGap_0() ) )
    RETURN NIL

    
METHOD jButton2ActionPerformed_1(l_evt) CLASS ImageUnifierJPanel
        ::updateOnPropertiesChange_0()
    RETURN NIL

    
METHOD columnsJTextFieldKeyPressed_1(l_evt) CLASS ImageUnifierJPanel
    RETURN NIL

    
METHOD columnsJTextFieldKeyTyped_1(l_evt) CLASS ImageUnifierJPanel
    RETURN NIL

    
METHOD columnsJTextFieldPropertyChange_1(l_evt) CLASS ImageUnifierJPanel
    RETURN NIL

    
METHOD fudgeItJButtonActionPerformed_1(l_evt) CLASS ImageUnifierJPanel
        ::updateImageWithFudgedImages_0()
    RETURN NIL

    
METHOD cellHeightJTextFieldActionPerformed_1(l_evt) CLASS ImageUnifierJPanel
        ::updateOnPropertiesChange_0()
    RETURN NIL

    
METHOD cellWidthJTextFieldActionPerformed_1(l_evt) CLASS ImageUnifierJPanel
        ::updateOnPropertiesChange_0()
    RETURN NIL

    
METHOD columnsJTextFieldActionPerformed_1(l_evt) CLASS ImageUnifierJPanel
        ::updateOnPropertiesChange_0()
    RETURN NIL

    
METHOD rowsJTextFieldActionPerformed_1(l_evt) CLASS ImageUnifierJPanel
        ::updateOnPropertiesChange_0()
    RETURN NIL

    
METHOD jButton1ActionPerformed_1(l_evt) CLASS ImageUnifierJPanel
   LOCAL l_fileArray, l_file, l_filePath, l_extensionIndex, l_outputFile, jvcN87004, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_fileArray := Self:f_imageProcessorInput:getFiles_0()
            l_file := l_fileArray[ 1 ]
            l_filePath := l_file:getAbsolutePath_0()
            l_extensionIndex := l_filePath:indexOf_1( Self:f_imageStrings:f_PNG_EXTENSION )
            l_filePath := StringMaker():jinit_StringMaker_0():append_1( l_filePath:substring_2( 0, l_extensionIndex ) ):append_1( CommonSeps_jcls():getInstance_0():f_UNDERSCORE ):appendint_1( JR_D2I( Self:f_imageUnifierProperties:getColumns_0() ) ):append_1( e"_By_" ):appendint_1( JR_D2I( Self:f_imageUnifierProperties:getRows_0() ) ):append_1( e"_Unified" ):append_1( Self:f_imageStrings:f_PNG_EXTENSION ):toString_0()
            Self:f_logUtil:putF_3( ( e"New File Path: " + l_filePath ), Self, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
            l_outputFile := JFile():jinit_JFile_1( l_filePath )
            ImagePersistanceUtil_jcls():getInstance_0():saveWithBatik_2( FileWrapperUtil_jcls():wrapFile_1( l_outputFile ), Self:f_result )
        RECOVER USING jvcN87004
            IF ValType( jvcN87004 ) != "C"
                jvcN87004 := JR_Caught( jvcN87004 )
                IF JR_InstanceOf( jvcN87004, "Exception" )
                l_e := jvcN87004
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"jButton1ActionPerformed", l_e )
                ELSE
                    Break( jvcN87004 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD downJButtonActionPerformed_1(l_evt) CLASS ImageUnifierJPanel
   LOCAL l_index, l_defaultListModel, l_indexedImageIcon
        l_index := Self:f_imageJList:getSelectedIndex_0()
        l_defaultListModel := Self:f_imageJList:getModel_0()
        IF ( ( l_index >= 0 ) .AND. ( JR_I32( l_index + 1 ) < l_defaultListModel:size_0() ) )
            l_indexedImageIcon := l_defaultListModel:remove_1( l_index )
            l_defaultListModel:insertElementAt_2( l_indexedImageIcon, JR_I32( l_index + 1 ) )
            Self:f_imageJList:setSelectedIndex_1( JR_I32( l_index + 1 ) )
            ::updateImage_0()
        ENDIF
    RETURN NIL

    
METHOD upJButtonActionPerformed_1(l_evt) CLASS ImageUnifierJPanel
   LOCAL l_index, l_defaultListModel, l_indexedImageIcon
        l_index := Self:f_imageJList:getSelectedIndex_0()
        IF ( l_index > 0 )
            l_defaultListModel := Self:f_imageJList:getModel_0()
            l_indexedImageIcon := l_defaultListModel:remove_1( l_index )
            l_defaultListModel:insertElementAt_2( l_indexedImageIcon, JR_I32( l_index - 1 ) )
            Self:f_imageJList:setSelectedIndex_1( JR_I32( l_index - 1 ) )
            ::updateImage_0()
        ENDIF
    RETURN NIL

    
METHOD jButtonOrderActionPerformed_1(l_evt) CLASS ImageUnifierJPanel
   LOCAL l_defaultListModel, l_size, l_last, l_index, jvforN88743, l_indexedImageIcon
        l_defaultListModel := Self:f_imageJList:getModel_0()
        l_size := l_defaultListModel:size_0()
        l_last := JR_I32( l_size - 1 )
        l_index := l_last
        jvforN88743 := .T.
        DO WHILE IIF( jvforN88743, ( jvforN88743 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_indexedImageIcon := l_defaultListModel:remove_1( l_last )
            l_defaultListModel:insertElementAt_2( l_indexedImageIcon, JR_I32( l_last - l_index ) )
        ENDDO
        IF ( l_size > 0 )
            Self:f_imageJList:setSelectedIndex_1( 0 )
            ::updateImage_0()
        ENDIF
    RETURN NIL

    
METHOD getImageProcessorInput_0() CLASS ImageUnifierJPanel
        RETURN Self:f_imageProcessorInput

    
METHOD setImageProcessorInput_1(l_imageProcessorInput) CLASS ImageUnifierJPanel
        Self:f_imageProcessorInput := l_imageProcessorInput
        ::init_0()
    RETURN NIL


CREATE CLASS ImageUnifierJPanel_ImageUnifierJ_5343281866 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageUnifierJPanel_Im_8f21cb743a METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageUnifierJPanel_ImageUn_fa665f5d53 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageUnifierJPanel_ImageUnifierJ_5343281866_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageUnifierJPanel_ImageUnifierJ_5343281866_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageUnifierJPanel_ImageUnifierJ_5343281866_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageUnifierJPanel_ImageUnifierJ_5343281866_jstatics
   RETURN Self

METHOD jm1() CLASS ImageUnifierJPanel_ImageUnifierJ_5343281866
   ImageUnifierJPanel_ImageUnifierJ_5343281866_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageUnifierJPanel_ImageUnifierJ_5343281866
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageUnifierJPanel_ImageUnifierJ_5343281866
   ::JObject:jinit_JObject_0()
   ::initFields_ImageUnifierJPanel_Im_8f21cb743a()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageUnifierJPanel_ImageUnifierJ_5343281866
            ::f_jouter:jButton1ActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ImageUnifierJPanel_ImageUnifierJ_5343281867 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageUnifierJPanel_Im_8f21cb743b METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageUnifierJPanel_ImageUn_fa665f6114 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageUnifierJPanel_ImageUnifierJ_5343281867_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageUnifierJPanel_ImageUnifierJ_5343281867_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageUnifierJPanel_ImageUnifierJ_5343281867_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageUnifierJPanel_ImageUnifierJ_5343281867_jstatics
   RETURN Self

METHOD jm1() CLASS ImageUnifierJPanel_ImageUnifierJ_5343281867
   ImageUnifierJPanel_ImageUnifierJ_5343281867_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageUnifierJPanel_ImageUnifierJ_5343281867
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageUnifierJPanel_ImageUnifierJ_5343281867
   ::JObject:jinit_JObject_0()
   ::initFields_ImageUnifierJPanel_Im_8f21cb743b()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageUnifierJPanel_ImageUnifierJ_5343281867
            ::f_jouter:upJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ImageUnifierJPanel_ImageUnifierJ_5343281868 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageUnifierJPanel_Im_8f21cb743c METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageUnifierJPanel_ImageUn_fa665f64d5 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageUnifierJPanel_ImageUnifierJ_5343281868_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageUnifierJPanel_ImageUnifierJ_5343281868_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageUnifierJPanel_ImageUnifierJ_5343281868_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageUnifierJPanel_ImageUnifierJ_5343281868_jstatics
   RETURN Self

METHOD jm1() CLASS ImageUnifierJPanel_ImageUnifierJ_5343281868
   ImageUnifierJPanel_ImageUnifierJ_5343281868_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageUnifierJPanel_ImageUnifierJ_5343281868
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageUnifierJPanel_ImageUnifierJ_5343281868
   ::JObject:jinit_JObject_0()
   ::initFields_ImageUnifierJPanel_Im_8f21cb743c()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageUnifierJPanel_ImageUnifierJ_5343281868
            ::f_jouter:downJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ImageUnifierJPanel_ImageUnifierJ_5343281869 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageUnifierJPanel_Im_8f21cb743d METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageUnifierJPanel_ImageUn_fa665f6896 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageUnifierJPanel_ImageUnifierJ_5343281869_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageUnifierJPanel_ImageUnifierJ_5343281869_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageUnifierJPanel_ImageUnifierJ_5343281869_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageUnifierJPanel_ImageUnifierJ_5343281869_jstatics
   RETURN Self

METHOD jm1() CLASS ImageUnifierJPanel_ImageUnifierJ_5343281869
   ImageUnifierJPanel_ImageUnifierJ_5343281869_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageUnifierJPanel_ImageUnifierJ_5343281869
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageUnifierJPanel_ImageUnifierJ_5343281869
   ::JObject:jinit_JObject_0()
   ::initFields_ImageUnifierJPanel_Im_8f21cb743d()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageUnifierJPanel_ImageUnifierJ_5343281869
            ::f_jouter:fudgeItJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ImageUnifierJPanel_ImageUnifierJ_534328186a INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageUnifierJPanel_Im_8f21cb743e METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageUnifierJPanel_ImageUn_fa665f6c57 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageUnifierJPanel_ImageUnifierJ_534328186a_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageUnifierJPanel_ImageUnifierJ_534328186a_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageUnifierJPanel_ImageUnifierJ_534328186a_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageUnifierJPanel_ImageUnifierJ_534328186a_jstatics
   RETURN Self

METHOD jm1() CLASS ImageUnifierJPanel_ImageUnifierJ_534328186a
   ImageUnifierJPanel_ImageUnifierJ_534328186a_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageUnifierJPanel_ImageUnifierJ_534328186a
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageUnifierJPanel_ImageUnifierJ_534328186a
   ::JObject:jinit_JObject_0()
   ::initFields_ImageUnifierJPanel_Im_8f21cb743e()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageUnifierJPanel_ImageUnifierJ_534328186a
            ::f_jouter:columnsJTextFieldActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ImageUnifierJPanel_ImageUnifierJ_534328186b INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageUnifierJPanel_Im_8f21cb743f METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageUnifierJPanel_ImageUn_fa665f7018 METHOD jm2(l_jouter)
   METHOD propertyChange_1(l_evt)
ENDCLASS

CREATE CLASS ImageUnifierJPanel_ImageUnifierJ_534328186b_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageUnifierJPanel_ImageUnifierJ_534328186b_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageUnifierJPanel_ImageUnifierJ_534328186b_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageUnifierJPanel_ImageUnifierJ_534328186b_jstatics
   RETURN Self

METHOD jm1() CLASS ImageUnifierJPanel_ImageUnifierJ_534328186b
   ImageUnifierJPanel_ImageUnifierJ_534328186b_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageUnifierJPanel_ImageUnifierJ_534328186b
   RETURN " PropertyChangeListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageUnifierJPanel_ImageUnifierJ_534328186b
   ::JObject:jinit_JObject_0()
   ::initFields_ImageUnifierJPanel_Im_8f21cb743f()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD propertyChange_1(l_evt) CLASS ImageUnifierJPanel_ImageUnifierJ_534328186b
            ::f_jouter:columnsJTextFieldPropertyChange_1( l_evt )
        RETURN NIL


CREATE CLASS ImageUnifierJPanel_ImageUnifierJ_534328186c INHERIT KeyAdapter
   VAR f_jouter
   MESSAGE initFields_ImageUnifierJPanel_Im_8f21cb7440 METHOD jm1()
   MESSAGE jinit_ImageUnifierJPanel_ImageUn_fa665f73d9 METHOD jm2(l_jouter)
   METHOD keyPressed_1(l_evt)
   METHOD keyTyped_1(l_evt)
ENDCLASS

CREATE CLASS ImageUnifierJPanel_ImageUnifierJ_534328186c_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageUnifierJPanel_ImageUnifierJ_534328186c_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageUnifierJPanel_ImageUnifierJ_534328186c_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageUnifierJPanel_ImageUnifierJ_534328186c_jstatics
   RETURN Self

METHOD jm1() CLASS ImageUnifierJPanel_ImageUnifierJ_534328186c
   ImageUnifierJPanel_ImageUnifierJ_534328186c_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS ImageUnifierJPanel_ImageUnifierJ_534328186c
            ::KeyAdapter:jinit_KeyAdapter_0(  )
            ::initFields_ImageUnifierJPanel_Im_8f21cb7440()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD keyPressed_1(l_evt) CLASS ImageUnifierJPanel_ImageUnifierJ_534328186c
            ::f_jouter:columnsJTextFieldKeyPressed_1( l_evt )
        RETURN NIL

        
METHOD keyTyped_1(l_evt) CLASS ImageUnifierJPanel_ImageUnifierJ_534328186c
            ::f_jouter:columnsJTextFieldKeyTyped_1( l_evt )
        RETURN NIL


CREATE CLASS ImageUnifierJPanel_ImageUnifierJ_534328186d INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageUnifierJPanel_Im_8f21cb7441 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageUnifierJPanel_ImageUn_fa665f779a METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageUnifierJPanel_ImageUnifierJ_534328186d_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageUnifierJPanel_ImageUnifierJ_534328186d_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageUnifierJPanel_ImageUnifierJ_534328186d_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageUnifierJPanel_ImageUnifierJ_534328186d_jstatics
   RETURN Self

METHOD jm1() CLASS ImageUnifierJPanel_ImageUnifierJ_534328186d
   ImageUnifierJPanel_ImageUnifierJ_534328186d_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageUnifierJPanel_ImageUnifierJ_534328186d
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageUnifierJPanel_ImageUnifierJ_534328186d
   ::JObject:jinit_JObject_0()
   ::initFields_ImageUnifierJPanel_Im_8f21cb7441()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageUnifierJPanel_ImageUnifierJ_534328186d
            ::f_jouter:rowsJTextFieldActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ImageUnifierJPanel_ImageUnifierJ_534328186e INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageUnifierJPanel_Im_8f21cb7442 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageUnifierJPanel_ImageUn_fa665f7b5b METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageUnifierJPanel_ImageUnifierJ_534328186e_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageUnifierJPanel_ImageUnifierJ_534328186e_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageUnifierJPanel_ImageUnifierJ_534328186e_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageUnifierJPanel_ImageUnifierJ_534328186e_jstatics
   RETURN Self

METHOD jm1() CLASS ImageUnifierJPanel_ImageUnifierJ_534328186e
   ImageUnifierJPanel_ImageUnifierJ_534328186e_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageUnifierJPanel_ImageUnifierJ_534328186e
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageUnifierJPanel_ImageUnifierJ_534328186e
   ::JObject:jinit_JObject_0()
   ::initFields_ImageUnifierJPanel_Im_8f21cb7442()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageUnifierJPanel_ImageUnifierJ_534328186e
            ::f_jouter:cellWidthJTextFieldActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ImageUnifierJPanel_ImageUnifierJ_1521daf48a INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageUnifierJPanel_Im_5517a31336 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageUnifierJPanel_ImageUn_52658ba261 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageUnifierJPanel_ImageUnifierJ_1521daf48a_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageUnifierJPanel_ImageUnifierJ_1521daf48a_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageUnifierJPanel_ImageUnifierJ_1521daf48a_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageUnifierJPanel_ImageUnifierJ_1521daf48a_jstatics
   RETURN Self

METHOD jm1() CLASS ImageUnifierJPanel_ImageUnifierJ_1521daf48a
   ImageUnifierJPanel_ImageUnifierJ_1521daf48a_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageUnifierJPanel_ImageUnifierJ_1521daf48a
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageUnifierJPanel_ImageUnifierJ_1521daf48a
   ::JObject:jinit_JObject_0()
   ::initFields_ImageUnifierJPanel_Im_5517a31336()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageUnifierJPanel_ImageUnifierJ_1521daf48a
            ::f_jouter:cellHeightJTextFieldActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ImageUnifierJPanel_ImageUnifierJ_1521daf48b INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageUnifierJPanel_Im_5517a31337 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageUnifierJPanel_ImageUn_52658ba622 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageUnifierJPanel_ImageUnifierJ_1521daf48b_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageUnifierJPanel_ImageUnifierJ_1521daf48b_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageUnifierJPanel_ImageUnifierJ_1521daf48b_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageUnifierJPanel_ImageUnifierJ_1521daf48b_jstatics
   RETURN Self

METHOD jm1() CLASS ImageUnifierJPanel_ImageUnifierJ_1521daf48b
   ImageUnifierJPanel_ImageUnifierJ_1521daf48b_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageUnifierJPanel_ImageUnifierJ_1521daf48b
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageUnifierJPanel_ImageUnifierJ_1521daf48b
   ::JObject:jinit_JObject_0()
   ::initFields_ImageUnifierJPanel_Im_5517a31337()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageUnifierJPanel_ImageUnifierJ_1521daf48b
            ::f_jouter:jButton2ActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ImageUnifierJPanel_ImageUnifierJ_1521daf48c INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageUnifierJPanel_Im_5517a31338 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageUnifierJPanel_ImageUn_52658ba9e3 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageUnifierJPanel_ImageUnifierJ_1521daf48c_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageUnifierJPanel_ImageUnifierJ_1521daf48c_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageUnifierJPanel_ImageUnifierJ_1521daf48c_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageUnifierJPanel_ImageUnifierJ_1521daf48c_jstatics
   RETURN Self

METHOD jm1() CLASS ImageUnifierJPanel_ImageUnifierJ_1521daf48c
   ImageUnifierJPanel_ImageUnifierJ_1521daf48c_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageUnifierJPanel_ImageUnifierJ_1521daf48c
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageUnifierJPanel_ImageUnifierJ_1521daf48c
   ::JObject:jinit_JObject_0()
   ::initFields_ImageUnifierJPanel_Im_5517a31338()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageUnifierJPanel_ImageUnifierJ_1521daf48c
            ::f_jouter:jButtonOrderActionPerformed_1( l_evt )
        RETURN NIL



