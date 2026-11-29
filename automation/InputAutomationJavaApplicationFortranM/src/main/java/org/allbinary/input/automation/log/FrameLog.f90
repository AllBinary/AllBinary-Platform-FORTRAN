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
! package org.allbinary.input.automation.log
module FrameLog_m
  use JR_m
  use File_m
  use FileOutputStream_m
  use BasicArrayList_m
  use ImageOutputData_m
  use LongUtil_m
  use StringMaker_m
  use CommonSeps_m
  use Long_m
  use String_m
  use Long_m
  implicit none

  type, extends(JObject) :: FrameLog
    integer(8) :: f_frame = 0_8
    class(StringMaker), pointer :: f_infoStringBuffer => null()
    class(StringMaker), pointer :: f_actionsStringBuffer => null()
  contains
    procedure :: jm_addInfo_1 => FrameLog_jm_addInfo_1
    procedure :: jm_addActions_1 => FrameLog_jm_addActions_1
    procedure :: jm_addAction_1 => FrameLog_jm_addAction_1
    procedure :: jm_write_0 => FrameLog_jm_write_0
    procedure :: jm_getFrame_0 => FrameLog_jm_getFrame_0
  end type

  integer(4), allocatable, save :: FrameLog_jcell_frameBytes(:)
  logical, save :: FrameLog_jset_frameBytes = .false.
  integer(4), allocatable, save :: FrameLog_jcell_info(:)
  logical, save :: FrameLog_jset_info = .false.
  integer(4), allocatable, save :: FrameLog_jcell_actions(:)
  logical, save :: FrameLog_jset_actions = .false.

contains

  function FrameLog_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FrameLog), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FrameLog)
      jresult => object
    end select
  end function

  function FrameLog_jstatic_frameBytes() result(jresult)
    integer(4), allocatable :: jresult(:)
    character(len=:), allocatable :: jtemp1
    if (.not. FrameLog_jset_frameBytes) then
      FrameLog_jset_frameBytes = .true.
      jtemp1 = 'Frame: '
    FrameLog_jcell_frameBytes = JR_getBytes(jtemp1)
    end if
    jresult = FrameLog_jcell_frameBytes
  end function

  subroutine FrameLog_jsetstatic_frameBytes(jvalue)
    integer(4) :: jvalue(:)
    FrameLog_jset_frameBytes = .true.
    FrameLog_jcell_frameBytes = jvalue
  end subroutine

  function FrameLog_jstatic_info() result(jresult)
    integer(4), allocatable :: jresult(:)
    character(len=:), allocatable :: jtemp2
    if (.not. FrameLog_jset_info) then
      FrameLog_jset_info = .true.
      jtemp2 = JR_unescape('Info: \n')
    FrameLog_jcell_info = JR_getBytes(jtemp2)
    end if
    jresult = FrameLog_jcell_info
  end function

  subroutine FrameLog_jsetstatic_info(jvalue)
    integer(4) :: jvalue(:)
    FrameLog_jset_info = .true.
    FrameLog_jcell_info = jvalue
  end subroutine

  function FrameLog_jstatic_actions() result(jresult)
    integer(4), allocatable :: jresult(:)
    character(len=:), allocatable :: jtemp3
    if (.not. FrameLog_jset_actions) then
      FrameLog_jset_actions = .true.
      jtemp3 = JR_unescape('Actions: \n')
    FrameLog_jcell_actions = JR_getBytes(jtemp3)
    end if
    jresult = FrameLog_jcell_actions
  end function

  subroutine FrameLog_jsetstatic_actions(jvalue)
    integer(4) :: jvalue(:)
    FrameLog_jset_actions = .true.
    FrameLog_jcell_actions = jvalue
  end subroutine

  recursive function FrameLog_jnew_1(j_frame) result(this)
    integer(8), value :: j_frame
    class(FrameLog), pointer :: this
    allocate(this)
    this%jclass = 'FrameLog'
    
    this%f_infoStringBuffer => StringMaker_jnew_0()
    this%f_actionsStringBuffer => StringMaker_jnew_0()
        this%f_frame = j_frame
  end function

  recursive subroutine FrameLog_jm_addInfo_1(this, j_infoString)
    class(FrameLog), target :: this
    character(len=*), intent(in) :: j_infoString
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardRef => this%f_infoStringBuffer%jm_append_1(j_infoString)
  end subroutine

  recursive subroutine FrameLog_jm_addActions_1(this, j_vectorOfStrings)
    class(FrameLog), target :: this
    class(BasicArrayList), target, optional :: j_vectorOfStrings
    integer(4) :: j_size
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_size = j_vectorOfStrings%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            call this%jm_addAction_1(JR_toString(j_vectorOfStrings%jm_get_1(j_index)))
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine FrameLog_jm_addAction_1(this, j_action)
    class(FrameLog), target :: this
    character(len=*), intent(in) :: j_action
    class(CommonSeps), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardRef => this%f_actionsStringBuffer%jm_append_1(j_action)
        jtemp4 => CommonSeps_jm_getInstance_0()
        jdiscardRef => this%f_actionsStringBuffer%jm_append_1(jtemp4%f_NEW_LINE)
  end subroutine

  recursive subroutine FrameLog_jm_write_0(this)
    class(FrameLog), target :: this
    class(StringMaker), pointer :: j_filePathStringBuffer
    character(len=:), allocatable :: j_filePath
    class(FileOutputStream), pointer :: j_fileOutputStream
    character(len=:), allocatable :: jtemp5
    integer(8) :: jtemp6
    character(len=:), allocatable :: jtemp7
    character(len=:), allocatable :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_filePathStringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_filePathStringBuffer%jm_append_1(ImageOutputData_jstatic_SAVE_PATH())
        jdiscardRef => j_filePathStringBuffer%jm_append_1(LongUtil_jm_fillIn_1(JR_toString(this%f_frame)))
        jdiscardRef => j_filePathStringBuffer%jm_append_1('.txt')
        j_filePath = j_filePathStringBuffer%jm_toString_0()
        j_fileOutputStream => FileOutputStream_jnew_1(File_jnew_1(j_filePath))
        call j_fileOutputStream%jm_write_1(FrameLog_jstatic_frameBytes())
        jtemp6 = this%jm_getFrame_0()
        jtemp5 = JR_toString(jtemp6)
        call j_fileOutputStream%jm_write_1b(JR_getBytes(jtemp5))
        call j_fileOutputStream%jm_write_1(10)
        call j_fileOutputStream%jm_write_1(FrameLog_jstatic_info())
        jtemp7 = this%f_infoStringBuffer%jm_toString_0()
        call j_fileOutputStream%jm_write_1b(JR_getBytes(jtemp7))
        call j_fileOutputStream%jm_write_1(10)
        call j_fileOutputStream%jm_write_1(FrameLog_jstatic_actions())
        jtemp8 = this%f_actionsStringBuffer%jm_toString_0()
        call j_fileOutputStream%jm_write_1b(JR_getBytes(jtemp8))
        call j_fileOutputStream%jm_close_0()
  end subroutine

  recursive function FrameLog_jm_getFrame_0(this) result(jresult)
    class(FrameLog), target :: this
    integer(8) :: jresult
        jresult = this%f_frame
        return
  end function
end module FrameLog_m

