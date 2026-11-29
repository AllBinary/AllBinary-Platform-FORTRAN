!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! 
! Created By: Travis Berthelot
!  
! Generated Code Do Not Modify
! package org.allbinary.input.automation.module.actions.script.condition.processors.output
module ImageActionScriptOutputJPanel_m
  use JR_m
  use BasicArrayList_m
  use InputImageType_m
  use LogUtil_m
  use CommonStrings_m
  use Dimension_m
  use Insets_m
  use ActionEvent_m
  use ActionListener_m
  use Short_m
  use ImageActionScriptOutputInterface_m
  use ImageTypes_m
  use DefaultListModel_m
  implicit none

  type, extends(JPanel) :: ImageActionScriptOutputJPanel
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(ImageActionScriptOutputInterface), pointer :: f_capturedImageActionScriptOutputInterface => null()
    class(JButton), pointer :: f_capturedImageActionJButton => null()
    class(JDialog), pointer :: f_capturedImageActionJDialog => null()
    class(JCheckBox), pointer :: f_displayJCheckBox => null()
    class(JList), pointer :: f_itemTypesJList => null()
    class(JLabel), pointer :: f_jLabel1 => null()
    class(JScrollPane), pointer :: f_jScrollPane1 => null()
    class(JButton), pointer :: f_okJButton => null()
    class(JCheckBox), pointer :: f_saveJCheckBox => null()
    class(JLabel), pointer :: f_titleJLabel => null()
  contains
    procedure :: jm_set_0 => ImageActionScriptOutputJPanel_jm_set_0
    procedure :: jm_update_0 => ImageActionScriptOutputJPanel_jm_update_0
    procedure :: jm_setImageTypeJlistModel_0 => ImageActionScriptOutputJPanel_jm_setImageTypeJlistModel_0
    procedure :: jm_getCapturedImageActionJDialog_0 => ImageActionScriptOutputJPanel_jm_getCapturedImageActio_7dfb9b12
    procedure :: jm_setCapturedImageActionJDialog_1 => ImageActionScriptOutputJPanel_jm_setCapturedImageActio_78e4fe1f
    procedure :: jm_initComponents_0 => ImageActionScriptOutputJPanel_jm_initComponents_0
    procedure :: jm_displayJCheckBoxActionPerformed_1 => ImageActionScriptOutputJPanel_jm_displayJCheckBoxActio_7583f89d
    procedure :: jm_okJButtonActionPerformed_1 => ImageActionScriptOutputJPanel_jm_okJButtonActionPerformed_1
    procedure :: jm_capturedImageActionJButtonActionPerformed_1 => ImageActionScriptOutputJPanel_jm_capturedImageActionJB_29ff22df
  end type


contains

  function ImageActionScriptOutputJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageActionScriptOutputJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageActionScriptOutputJPanel)
      jresult => object
    end select
  end function

  recursive function ImageActionScriptOutputJPanel_jnew_1(j_capturedImageActionScriptOutputInterface) result(this)
    class(ImageActionScriptOutputInterface), target, optional :: j_capturedImageActionScriptOutputInterface
    class(ImageActionScriptOutputJPanel), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ImageActionScriptOutputJPanel'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        call this%jm_initComponents_0()
        this%f_capturedImageActionScriptOutputInterface => j_capturedImageActionScriptOutputInterface
        call this%jm_set_0()
  end function

  recursive subroutine ImageActionScriptOutputJPanel_jm_set_0(this)
    class(ImageActionScriptOutputJPanel), target :: this
    class(ImageTypes), pointer :: j_imageTypes
    class(BasicArrayList), pointer :: j_vector
    integer(4), allocatable :: j_selectedArray(:)
    integer(4) :: j_size
    class(InputImageType), pointer :: j_imageType
    integer(4) :: j_index
    integer(4) :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setImageTypeJlistModel_0()
        j_imageTypes => this%f_capturedImageActionScriptOutputInterface%jm_getImageTypes_0()
        j_vector => j_imageTypes%jm_getVector_0()
        j_selectedArray = JR_newIntArray(j_vector%jm_size_0())
        j_size = j_vector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_imageType => InputImageType_jcast(j_vector%jm_get_1(j_index))
            jtemp1 = j_index
            j_index = j_index + 1
            j_selectedArray((jtemp1) + 1) = j_imageType%jm_getIndex_0()
            j_index = j_index + 1
        end do
        call this%f_itemTypesJList%jm_setSelectedIndices_1(j_selectedArray)
        if (this%f_capturedImageActionScriptOutputInterface%jm_isSaved_0()) then
            call this%f_saveJCheckBox%jm_setSelected_1(.true.)
        end if
        if (this%f_capturedImageActionScriptOutputInterface%jm_isSaved_0()) then
            call this%f_displayJCheckBox%jm_setSelected_1(.true.)
        end if
        call this%f_capturedImageActionScriptOutputInterface%jm_log_0()
  end subroutine

  recursive subroutine ImageActionScriptOutputJPanel_jm_update_0(this)
    class(ImageActionScriptOutputJPanel), target :: this
    type(JRef), allocatable :: j_anyType(:)
    class(ImageTypes), pointer :: j_imageTypes
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_anyType = this%f_itemTypesJList%jm_getSelectedValues_0()
        j_imageTypes => ImageTypes_jm_valueOf_1(j_anyType)
        call this%f_capturedImageActionScriptOutputInterface%jm_setImageTypes_1(j_imageTypes)
        if (this%f_saveJCheckBox%jm_isSelected_0()) then
            call this%f_capturedImageActionScriptOutputInterface%jm_setSaved_1(.true.)
        else
            call this%f_capturedImageActionScriptOutputInterface%jm_setSaved_1(.false.)
        end if
        if (this%f_displayJCheckBox%jm_isSelected_0()) then
            call this%f_capturedImageActionScriptOutputInterface%jm_setDisplay_1(.true.)
        else
            call this%f_capturedImageActionScriptOutputInterface%jm_setDisplay_1(.false.)
        end if
        call this%f_capturedImageActionScriptOutputInterface%jm_log_0()
  end subroutine

  recursive subroutine ImageActionScriptOutputJPanel_jm_setImageTypeJlistModel_0(this)
    class(ImageActionScriptOutputJPanel), target :: this
    class(DefaultListModel), pointer :: j_defaultListModel
    class(BasicArrayList), pointer :: j_vector
    integer(4) :: j_size
    class(InputImageType), pointer :: j_imageType
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_defaultListModel => DefaultListModel_jnew_0()
        j_vector => InputImageType_jm_getAllAsVector_0()
        j_size = j_vector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_imageType => InputImageType_jcast(j_vector%jm_get_1(j_index))
            call j_defaultListModel%jm_addElement_1(j_imageType%jm_getName_0())
            j_index = j_index + 1
        end do
        call this%f_itemTypesJList%jm_setModel_1(j_defaultListModel)
  end subroutine

  recursive function ImageActionScriptOutputJPanel_jm_getCapturedImageActio_7dfb9b12(this) result(jresult)
    class(ImageActionScriptOutputJPanel), target :: this
    class(JDialog), pointer :: jresult
        jresult => this%f_capturedImageActionJDialog
        return
  end function

  recursive subroutine ImageActionScriptOutputJPanel_jm_setCapturedImageActio_78e4fe1f(this, j_capturedImageActionJDialog)
    class(ImageActionScriptOutputJPanel), target :: this
    class(JDialog), target, optional :: j_capturedImageActionJDialog
        this%f_capturedImageActionJDialog => j_capturedImageActionJDialog
  end subroutine

  recursive subroutine ImageActionScriptOutputJPanel_jm_initComponents_0(this)
    class(ImageActionScriptOutputJPanel), target :: this
    class(GroupLayout), pointer :: j_capturedImageActionJDialogLayout
    class(GroupLayout), pointer :: j_layout
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(JObject), pointer :: jtemp7
    class(JObject), pointer :: jtemp8
    class(JObject), pointer :: jtemp9
    class(JObject), pointer :: jtemp10
    class(JObject), pointer :: jtemp11
    class(JObject), pointer :: jtemp12
    class(JObject), pointer :: jtemp13
    class(JObject), pointer :: jtemp14
    class(JObject), pointer :: jtemp15
    class(JObject), pointer :: jtemp16
    class(JObject), pointer :: jtemp17
    class(JObject), pointer :: jtemp18
    class(JObject), pointer :: jtemp19
    class(JObject), pointer :: jtemp20
    class(JObject), pointer :: jtemp21
    class(JObject), pointer :: jtemp22
    class(JObject), pointer :: jtemp23
    class(JObject), pointer :: jtemp24
    class(JObject), pointer :: jtemp25
    class(JObject), pointer :: jtemp26
    class(JObject), pointer :: jtemp27
    class(JObject), pointer :: jtemp28
    class(JObject), pointer :: jtemp29
    class(JObject), pointer :: jtemp30
    class(JObject), pointer :: jtemp31
    class(JObject), pointer :: jtemp32
    class(JObject), pointer :: jtemp33
    class(JObject), pointer :: jtemp34
    class(JObject), pointer :: jtemp35
    class(JObject), pointer :: jtemp36
    class(JObject), pointer :: jtemp37
    class(JObject), pointer :: jtemp38
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_capturedImageActionJDialog => JDialog_jnew_0()
        this%f_titleJLabel => JLabel_jnew_0()
        this%f_okJButton => JButton_jnew_0()
        this%f_saveJCheckBox => JCheckBox_jnew_0()
        this%f_displayJCheckBox => JCheckBox_jnew_0()
        this%f_jScrollPane1 => JScrollPane_jnew_0()
        this%f_itemTypesJList => JList_jnew_0()
        this%f_capturedImageActionJButton => JButton_jnew_0()
        this%f_jLabel1 => JLabel_jnew_0()
        call this%f_capturedImageActionJDialog%jm_setMinimumSize_1(Dimension_jnew_2(250, 250))
        call this%f_titleJLabel%jm_setText_1('Image Output Options')
        call this%f_okJButton%jm_setText_1('OK')
        call this%f_okJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_saveJCheckBox%jm_setText_1('Save To File')
        call this%f_saveJCheckBox%jm_setBorder_1(BorderFactory_jm_createEmptyBorder_4(0, 0, 0, 0))
        call this%f_saveJCheckBox%jm_setMargin_1(Insets_jnew_4(0, 0, 0, 0))
        call this%f_displayJCheckBox%jm_setText_1('Display')
        call this%f_displayJCheckBox%jm_setBorder_1(BorderFactory_jm_createEmptyBorder_4(0, 0, 0, 0))
        call this%f_displayJCheckBox%jm_setMargin_1(Insets_jnew_4(0, 0, 0, 0))
        call this%f_displayJCheckBox%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_itemTypesJList%jm_setModel_1(AbstractListModel_jnew_0())
        call this%f_jScrollPane1%jm_setViewportView_1(this%f_itemTypesJList)
        j_capturedImageActionJDialogLayout => GroupLayout_jnew_1(this%f_capturedImageActionJDialog%jm_getContentPane_0())
        jtemp2 => this%f_capturedImageActionJDialog%jm_getContentPane_0()
        call jtemp2%jm_setLayout_1(j_capturedImageActionJDialogLayout)
        associate (jstatic_N71806 => GroupLayout_jstatic_Alignment(), jstatic_N71904 => GroupLayout_jstatic_Alignment(), jstatic_N72058 => GroupLayout_jstatic_Alignment(), jstatic_N72117 => GroupLayout_jstatic_Alignment(), jstatic_N72165 => GroupLayout_jstatic_Alignment())
        jtemp16 => j_capturedImageActionJDialogLayout%jm_createParallelGroup_1(jstatic_N72117%f_LEADING)
        jtemp15 => jtemp16%jm_addComponent_1(this%f_displayJCheckBox)
        jtemp18 => j_capturedImageActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp17 => jtemp18%jm_addGap_3(84, 84, 84)
        jtemp14 => j_capturedImageActionJDialogLayout%jm_createParallelGroup_1(jstatic_N72058%f_LEADING)
        jtemp10 => j_capturedImageActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp13 => jtemp14%jm_addGroup_1(jtemp15%jm_addComponent_2(this%f_saveJCheckBox, jstatic_N72165%f_TRAILING))
        jtemp9 => jtemp10%jm_addGap_3(61, 61, 61)
        jtemp12 => j_capturedImageActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp11 => jtemp12%jm_addContainerGap_0()
        jtemp20 => j_capturedImageActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp8 => j_capturedImageActionJDialogLayout%jm_createParallelGroup_1(jstatic_N71904%f_LEADING)
        jtemp19 => jtemp20%jm_addContainerGap_0()
        jtemp7 => jtemp8%jm_addGroup_1(jtemp9%jm_addComponent_1(this%f_titleJLabel))
        jtemp6 => jtemp7%jm_addGroup_1(jtemp11%jm_addGroup_1(jtemp13%jm_addGroup_1(jtemp17%jm_addComponent_1(this%f_okJButton))))
        jtemp5 => j_capturedImageActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp4 => jtemp5%jm_addGroup_1(jtemp6%jm_addGroup_1(jtemp19%jm_addComponent_4(this%f_jScrollPane1, GroupLayout_jstatic_DEFAULT_SIZE(), 216, Short_jstatic_MAX_VALUE())))
        jtemp3 => j_capturedImageActionJDialogLayout%jm_createParallelGroup_1(jstatic_N71806%f_LEADING)
        call j_capturedImageActionJDialogLayout%jm_setHorizontalGroup_1(jtemp3%jm_addGroup_1(jtemp4%jm_addContainerGap_0()))
        end associate
        associate (jstatic_N72394 => GroupLayout_jstatic_Alignment(), jstatic_N72586 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N72626 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp31 => j_capturedImageActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp30 => jtemp31%jm_addComponent_1(this%f_titleJLabel)
        jtemp29 => jtemp30%jm_addGap_3(5, 5, 5)
        jtemp28 => jtemp29%jm_addComponent_4(this%f_jScrollPane1, GroupLayout_jstatic_DEFAULT_SIZE(), 105, Short_jstatic_MAX_VALUE())
        jtemp27 => jtemp28%jm_addPreferredGap_1(jstatic_N72586%f_RELATED)
        jtemp26 => jtemp27%jm_addComponent_1(this%f_saveJCheckBox)
        jtemp25 => jtemp26%jm_addPreferredGap_1(jstatic_N72626%f_RELATED)
        jtemp24 => jtemp25%jm_addComponent_1(this%f_displayJCheckBox)
        jtemp23 => jtemp24%jm_addGap_3(9, 9, 9)
        jtemp22 => jtemp23%jm_addComponent_1(this%f_okJButton)
        jtemp21 => j_capturedImageActionJDialogLayout%jm_createParallelGroup_1(jstatic_N72394%f_LEADING)
        call j_capturedImageActionJDialogLayout%jm_setVerticalGroup_1(jtemp21%jm_addGroup_1(jtemp22%jm_addContainerGap_0()))
        end associate
        call this%jm_setMinimumSize_1(Dimension_jnew_2(100, 0))
        call this%f_capturedImageActionJButton%jm_setText_1('Edit')
        call this%f_capturedImageActionJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel1%jm_setText_1('Capture Image:')
        j_layout => GroupLayout_jnew_1(this)
        call this%jm_setLayout_1(j_layout)
        associate (jstatic_N73020 => GroupLayout_jstatic_Alignment(), jstatic_N73099 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp35 => j_layout%jm_createSequentialGroup_0()
        jtemp34 => jtemp35%jm_addComponent_1(this%f_jLabel1)
        jtemp33 => jtemp34%jm_addPreferredGap_3(jstatic_N73099%f_RELATED, GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE())
        jtemp32 => j_layout%jm_createParallelGroup_1(jstatic_N73020%f_LEADING)
        call j_layout%jm_setHorizontalGroup_1(jtemp32%jm_addGroup_1(jtemp33%jm_addComponent_1(this%f_capturedImageActionJButton)))
        end associate
        associate (jstatic_N73218 => GroupLayout_jstatic_Alignment(), jstatic_N73277 => GroupLayout_jstatic_Alignment())
        jtemp38 => j_layout%jm_createParallelGroup_1(jstatic_N73277%f_BASELINE)
        jtemp37 => jtemp38%jm_addComponent_1(this%f_jLabel1)
        jtemp36 => j_layout%jm_createParallelGroup_1(jstatic_N73218%f_LEADING)
        call j_layout%jm_setVerticalGroup_1(jtemp36%jm_addGroup_1(jtemp37%jm_addComponent_1(this%f_capturedImageActionJButton)))
        end associate
  end subroutine

  recursive subroutine ImageActionScriptOutputJPanel_jm_displayJCheckBoxActio_7583f89d(this, j_evt)
    class(ImageActionScriptOutputJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive subroutine ImageActionScriptOutputJPanel_jm_okJButtonActionPerformed_1(this, j_evt)
    class(ImageActionScriptOutputJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JDialog), pointer :: jtemp39
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_update_0()
        jtemp39 => this%jm_getCapturedImageActionJDialog_0()
        call jtemp39%jm_setVisible_1(.false.)
  end subroutine

  recursive subroutine ImageActionScriptOutputJPanel_jm_capturedImageActionJB_29ff22df(this, j_evt)
    class(ImageActionScriptOutputJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JDialog), pointer :: jtemp40
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp40 => this%jm_getCapturedImageActionJDialog_0()
        call jtemp40%jm_setVisible_1(.true.)
  end subroutine
end module ImageActionScriptOutputJPanel_m

