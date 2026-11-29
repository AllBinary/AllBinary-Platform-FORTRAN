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
! package org.allbinary.graphics.j2me.dialog
module RotateJDialog_m
  use JR_m
  use ARunnable_m
  use HashMap_m
  use HashMapJDialogListenerInterface_m
  use StdUtil_m
  use LogUtil_m
  use CommonStrings_m
  use EventQueue_m
  use Frame_m
  use ActionEvent_m
  use ActionListener_m
  use WindowAdapter_m
  use WindowEvent_m
  use System_m
  use Integer_m
  use Short_m
  implicit none

  type, extends(JDialog) :: RotateJDialog
    class(LogUtil), pointer :: f_logUtil => null()
    class(HashMap), pointer :: f_hashMap => null()
    class(JTextField), pointer :: f_angleIncrementJTextField => null()
    class(JButton), pointer :: f_jButton1 => null()
    class(JLabel), pointer :: f_jLabel1 => null()
    class(JLabel), pointer :: f_jLabel2 => null()
    class(JPanel), pointer :: f_jPanel1 => null()
    class(JTextField), pointer :: f_totalRotationJTextField => null()
  contains
    procedure :: jm_initComponents_0 => RotateJDialog_jm_initComponents_0
    procedure :: jm_jButton1ActionPerformed_1 => RotateJDialog_jm_jButton1ActionPerformed_1
  end type


contains

  function RotateJDialog_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RotateJDialog), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RotateJDialog)
      jresult => object
    end select
  end function

  recursive function RotateJDialog_jnew_2(j_parent, j_modal) result(this)
    class(Frame), target, optional :: j_parent
    logical, value :: j_modal
    class(RotateJDialog), pointer :: this
    class(StdUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'RotateJDialog'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    jtemp1 => StdUtil_jm_getInstance_0()
    this%f_hashMap => jtemp1%jm_createHashMap_0()
    
    
    
    
    
    
        continue ! super()
        call this%jm_initComponents_0()
  end function

  recursive subroutine RotateJDialog_jm_initComponents_0(this)
    class(RotateJDialog), target :: this
    class(GroupLayout), pointer :: j_jPanel1Layout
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
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_angleIncrementJTextField => JTextField_jnew_0()
        this%f_jLabel1 => JLabel_jnew_0()
        this%f_totalRotationJTextField => JTextField_jnew_0()
        this%f_jLabel2 => JLabel_jnew_0()
        this%f_jPanel1 => JPanel_jnew_0()
        this%f_jButton1 => JButton_jnew_0()
        call this%jm_setDefaultCloseOperation_1(WindowConstants_jstatic_DISPOSE_ON_CLOSE())
        call this%f_angleIncrementJTextField%jm_setText_1('36')
        call this%f_jLabel1%jm_setText_1('Angle Increment:')
        call this%f_totalRotationJTextField%jm_setText_1('360')
        call this%f_jLabel2%jm_setText_1('Total Angular Rotation:')
        call this%f_jButton1%jm_setText_1('OK')
        call this%f_jButton1%jm_addActionListener_1(ActionListener_jnew_0())
        j_jPanel1Layout => GroupLayout_jnew_1(this%f_jPanel1)
        call this%f_jPanel1%jm_setLayout_1(j_jPanel1Layout)
        associate (jstatic_N77668 => GroupLayout_jstatic_Alignment())
        jtemp5 => j_jPanel1Layout%jm_createSequentialGroup_0()
        jtemp4 => jtemp5%jm_addGap_3(62, 62, 62)
        jtemp3 => jtemp4%jm_addComponent_1(this%f_jButton1)
        jtemp2 => j_jPanel1Layout%jm_createParallelGroup_1(jstatic_N77668%f_LEADING)
        call j_jPanel1Layout%jm_setHorizontalGroup_1(jtemp2%jm_addGroup_1(jtemp3%jm_addContainerGap_2(62, Short_jstatic_MAX_VALUE())))
        end associate
        associate (jstatic_N77834 => GroupLayout_jstatic_Alignment())
        jtemp6 => j_jPanel1Layout%jm_createParallelGroup_1(jstatic_N77834%f_LEADING)
        call j_jPanel1Layout%jm_setVerticalGroup_1(jtemp6%jm_addComponent_1(this%f_jButton1))
        end associate
        j_layout => GroupLayout_jnew_1(this%jm_getContentPane_0())
        jtemp7 => this%jm_getContentPane_0()
        call jtemp7%jm_setLayout_1(j_layout)
        associate (jstatic_N78007 => GroupLayout_jstatic_Alignment(), jstatic_N78120 => GroupLayout_jstatic_Alignment(), jstatic_N78174 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N78233 => GroupLayout_jstatic_Alignment(), jstatic_N78269 => GroupLayout_jstatic_Alignment(), jstatic_N78341 => GroupLayout_jstatic_Alignment(), jstatic_N78418 => GroupLayout_jstatic_Alignment())
        jtemp16 => j_layout%jm_createParallelGroup_1(jstatic_N78120%f_TRAILING)
        jtemp15 => jtemp16%jm_addComponent_1(this%f_jLabel1)
        jtemp14 => j_layout%jm_createSequentialGroup_0()
        jtemp18 => j_layout%jm_createParallelGroup_1(jstatic_N78233%f_LEADING)
        jtemp13 => jtemp14%jm_addContainerGap_0()
        jtemp17 => jtemp18%jm_addComponent_5(this%f_totalRotationJTextField, jstatic_N78269%f_TRAILING, GroupLayout_jstatic_DEFAULT_SIZE(), 31, Short_jstatic_MAX_VALUE())
        jtemp12 => jtemp13%jm_addGroup_1(jtemp15%jm_addComponent_1(this%f_jLabel2))
        jtemp11 => jtemp12%jm_addPreferredGap_1(jstatic_N78174%f_UNRELATED)
        jtemp10 => jtemp11%jm_addGroup_1(jtemp17%jm_addComponent_5(this%f_angleIncrementJTextField, jstatic_N78341%f_TRAILING, GroupLayout_jstatic_PREFERRED_SIZE(), 31, GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp9 => j_layout%jm_createParallelGroup_1(jstatic_N78007%f_LEADING)
        jtemp8 => jtemp9%jm_addGroup_1(jtemp10%jm_addContainerGap_0())
        call j_layout%jm_setHorizontalGroup_1(jtemp8%jm_addComponent_5(this%f_jPanel1, jstatic_N78418%f_TRAILING, GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE()))
        end associate
        associate (jstatic_N78539 => GroupLayout_jstatic_Alignment(), jstatic_N78666 => GroupLayout_jstatic_Alignment(), jstatic_N78768 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N78827 => GroupLayout_jstatic_Alignment(), jstatic_N78929 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp28 => j_layout%jm_createParallelGroup_1(jstatic_N78666%f_BASELINE)
        jtemp27 => jtemp28%jm_addComponent_4(this%f_angleIncrementJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp26 => j_layout%jm_createSequentialGroup_0()
        jtemp30 => j_layout%jm_createParallelGroup_1(jstatic_N78827%f_BASELINE)
        jtemp25 => jtemp26%jm_addContainerGap_0()
        jtemp29 => jtemp30%jm_addComponent_4(this%f_totalRotationJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp24 => jtemp25%jm_addGroup_1(jtemp27%jm_addComponent_1(this%f_jLabel1))
        jtemp23 => jtemp24%jm_addPreferredGap_1(jstatic_N78768%f_RELATED)
        jtemp22 => jtemp23%jm_addGroup_1(jtemp29%jm_addComponent_1(this%f_jLabel2))
        jtemp21 => jtemp22%jm_addPreferredGap_3(jstatic_N78929%f_RELATED, 16, Short_jstatic_MAX_VALUE())
        jtemp20 => jtemp21%jm_addComponent_4(this%f_jPanel1, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp19 => j_layout%jm_createParallelGroup_1(jstatic_N78539%f_LEADING)
        call j_layout%jm_setVerticalGroup_1(jtemp19%jm_addGroup_1(jtemp20%jm_addContainerGap_0()))
        end associate
        call this%jm_pack_0()
  end subroutine

  recursive subroutine RotateJDialog_jm_jButton1ActionPerformed_1(this, j_evt)
    class(RotateJDialog), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(CommonStrings), pointer :: j_commonStrings
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jdiscardRef => this%f_hashMap%jm_put_2(JR_intString(0), Integer_jm_parseInt_1(this%f_angleIncrementJTextField%jm_getText_0()))
            jdiscardRef => this%f_hashMap%jm_put_2(JR_intString(1), Integer_jm_parseInt_1(this%f_totalRotationJTextField%jm_getText_0()))
            associate (jstatic_N79267 => HashMapJDialogListenerInterface_jcast(this%jm_getParent_0()))
            call jstatic_N79267%jm_onHashMap_1(this%f_hashMap)
            end associate
            call this%jm_setVisible_1(.false.)
  end subroutine

  recursive subroutine RotateJDialog_jm_main_1(j_args)
    type(JString) :: j_args(:)
    class(RotateJDialog), pointer :: j_dialog
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call EventQueue_jm_invokeLater_1(ARunnable_jnew_0())
  end subroutine
end module RotateJDialog_m

