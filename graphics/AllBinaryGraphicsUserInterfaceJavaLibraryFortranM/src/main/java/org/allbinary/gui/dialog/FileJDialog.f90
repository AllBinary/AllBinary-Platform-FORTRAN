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
! package org.allbinary.gui.dialog
module FileJDialog_m
  use JR_m
  use ARunnable_m
  use File_m
  use LogUtil_m
  use EventQueue_m
  use Frame_m
  use ActionEvent_m
  use ActionListener_m
  use Short_m
  use FileJDialogListenerInterface_m
  implicit none

  type, extends(JDialog) :: FileJDialog
    class(LogUtil), pointer :: f_logUtil => null()
    class(FileJDialogListenerInterface), pointer :: f_finishedListenerInterface => null()
    class(JFileChooser), pointer :: f_jFileChooser1 => null()
  contains
    procedure :: jm_addFinishedListener_1 => FileJDialog_jm_addFinishedListener_1
    procedure :: jm_initComponents_0 => FileJDialog_jm_initComponents_0
    procedure :: jm_jFileChooser1ActionPerformed_1 => FileJDialog_jm_jFileChooser1ActionPerformed_1
    procedure :: jm_getJFileChooser1_0 => FileJDialog_jm_getJFileChooser1_0
    procedure :: jm_setJFileChooser1_1 => FileJDialog_jm_setJFileChooser1_1
  end type


contains

  function FileJDialog_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FileJDialog), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FileJDialog)
      jresult => object
    end select
  end function

  recursive function FileJDialog_jnew_0() result(this)
    class(FileJDialog), pointer :: this
    class(JFileChooser), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'FileJDialog'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        continue ! super()
        call this%jm_initComponents_0()
        jtemp1 => this%jm_getJFileChooser1_0()
        call jtemp1%jm_setMultiSelectionEnabled_1(.true.)
  end function

  recursive function FileJDialog_jnew_2(j_parent, j_modal) result(this)
    class(Frame), target, optional :: j_parent
    logical, value :: j_modal
    class(FileJDialog), pointer :: this
    class(JFileChooser), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'FileJDialog'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        continue ! super()
        call this%jm_initComponents_0()
        jtemp2 => this%jm_getJFileChooser1_0()
        call jtemp2%jm_setMultiSelectionEnabled_1(.true.)
  end function

  recursive subroutine FileJDialog_jm_addFinishedListener_1(this, j_finishedListenerInterface)
    class(FileJDialog), target :: this
    class(FileJDialogListenerInterface), target, optional :: j_finishedListenerInterface
        this%f_finishedListenerInterface => j_finishedListenerInterface
  end subroutine

  recursive subroutine FileJDialog_jm_initComponents_0(this)
    class(FileJDialog), target :: this
    class(GroupLayout), pointer :: j_layout
    class(JObject), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(JObject), pointer :: jtemp7
    class(JObject), pointer :: jtemp8
    class(JObject), pointer :: jtemp9
    class(JObject), pointer :: jtemp10
    class(JObject), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_jFileChooser1 => JFileChooser_jnew_0()
        call this%jm_setDefaultCloseOperation_1(WindowConstants_jstatic_DISPOSE_ON_CLOSE())
        call this%f_jFileChooser1%jm_addActionListener_1(ActionListener_jnew_0())
        j_layout => GroupLayout_jnew_1(this%jm_getContentPane_0())
        jtemp3 => this%jm_getContentPane_0()
        call jtemp3%jm_setLayout_1(j_layout)
        jtemp7 => j_layout%jm_createSequentialGroup_0()
        associate (jstaticref1 => org_jstatic_jdesktop())
        jtemp6 => jtemp7%jm_addContainerGap_2(jstaticref1%f_layout%f_GroupLayout%f_DEFAULT_SIZE, Short_jstatic_MAX_VALUE())
        end associate
        associate (jstaticref2 => org_jstatic_jdesktop())
        jtemp5 => jtemp6%jm_add_4(this%f_jFileChooser1, jstaticref2%f_layout%f_GroupLayout%f_PREFERRED_SIZE, jstaticref2%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref2%f_layout%f_GroupLayout%f_PREFERRED_SIZE)
        end associate
        associate (jstaticref3 => org_jstatic_jdesktop())
        jtemp4 => j_layout%jm_createParallelGroup_1(jstaticref3%f_layout%f_GroupLayout%f_LEADING)
        end associate
        associate (jstaticref4 => org_jstatic_jdesktop())
        call j_layout%jm_setHorizontalGroup_1(jtemp4%jm_add_2(jstaticref4%f_layout%f_GroupLayout%f_TRAILING, jtemp5%jm_addContainerGap_0()))
        end associate
        jtemp11 => j_layout%jm_createSequentialGroup_0()
        jtemp10 => jtemp11%jm_addContainerGap_0()
        associate (jstaticref5 => org_jstatic_jdesktop())
        jtemp9 => jtemp10%jm_add_4(this%f_jFileChooser1, jstaticref5%f_layout%f_GroupLayout%f_PREFERRED_SIZE, 357, jstaticref5%f_layout%f_GroupLayout%f_PREFERRED_SIZE)
        end associate
        associate (jstaticref6 => org_jstatic_jdesktop())
        jtemp8 => j_layout%jm_createParallelGroup_1(jstaticref6%f_layout%f_GroupLayout%f_LEADING)
        end associate
        associate (jstaticref7 => org_jstatic_jdesktop())
        call j_layout%jm_setVerticalGroup_1(jtemp8%jm_add_1(jtemp9%jm_addContainerGap_2(jstaticref7%f_layout%f_GroupLayout%f_DEFAULT_SIZE, Short_jstatic_MAX_VALUE())))
        end associate
        call this%jm_pack_0()
  end subroutine

  recursive subroutine FileJDialog_jm_jFileChooser1ActionPerformed_1(this, j_evt)
    class(FileJDialog), target :: this
    class(ActionEvent), target, optional :: j_evt
    type(JRef), allocatable :: j_files(:)
    class(JFileChooser), pointer :: jtemp12
    class(JFileChooser), pointer :: jtemp13
    class(JFileChooser), pointer :: jtemp14
    logical :: jsc_N73080
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(('Starting Action Command: ' // j_evt%jm_getActionCommand_0()), this, 'ActionPerformed')
        jtemp12 => this%jm_getJFileChooser1_0()
        j_files = jtemp12%jm_getSelectedFiles_0()
        jtemp13 => this%jm_getJFileChooser1_0()
        if ((j_evt%jm_getActionCommand_0() == jtemp13%f_CANCEL_SELECTION)) then
            call this%jm_setVisible_1(.false.)
        end if
        jtemp14 => this%jm_getJFileChooser1_0()
        if ((j_evt%jm_getActionCommand_0() == jtemp14%f_APPROVE_SELECTION)) then
            jsc_N73080 = allocated(j_files)
            if (jsc_N73080) then
                jsc_N73080 = (size(j_files, 1) > 0)
            end if
            if (jsc_N73080) then
                call this%f_finishedListenerInterface%jm_onFiles_1(j_files)
            end if
        end if
  end subroutine

  recursive subroutine FileJDialog_jm_main_1(j_args)
    type(JString) :: j_args(:)
    class(FileJDialog), pointer :: jtemp15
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

  recursive function FileJDialog_jm_getJFileChooser1_0(this) result(jresult)
    class(FileJDialog), target :: this
    class(JFileChooser), pointer :: jresult
        jresult => this%f_jFileChooser1
        return
  end function

  recursive subroutine FileJDialog_jm_setJFileChooser1_1(this, j_jFileChooser1)
    class(FileJDialog), target :: this
    class(JFileChooser), target, optional :: j_jFileChooser1
        this%f_jFileChooser1 => j_jFileChooser1
  end subroutine
end module FileJDialog_m

function FileJDialog_jnew_0_jext() result(this)
  use FileJDialog_m, only: JObject, FileJDialog_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => FileJDialog_jnew_0()
end function

