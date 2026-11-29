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
! package org.allbinary.logic.io
module SmallDelete_m
  use JR_m
  use DataOutputStream_m
  use FileOutputStream_m
  use LogUtil_m
  use AbFileSystem_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(JObject) :: SmallDelete
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    character(len=:), allocatable :: f_fileName
    character(len=:), allocatable :: f_string
  contains
    procedure :: jm_deleteAtStart_2 => SmallDelete_jm_deleteAtStart_2
    procedure :: jm_deleteBetween_3 => SmallDelete_jm_deleteBetween_3
  end type


contains

  function SmallDelete_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SmallDelete), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SmallDelete)
      jresult => object
    end select
  end function

  recursive function SmallDelete_jnew_1(j_fileName) result(this)
    character(len=*), intent(in) :: j_fileName
    class(SmallDelete), pointer :: this
    class(AbFileSystem), pointer :: jtemp1
    allocate(this)
    this%jclass = 'SmallDelete'
    this%f_fileName = ''
    this%f_string = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
        this%f_fileName = j_fileName
        jtemp1 => AbFileSystem_jm_getInstance_0()
        this%f_string = jtemp1%jm_readAsString_1(j_fileName)
  end function

  recursive function SmallDelete_jm_deleteAtStart_2(this, j_start, j_end) result(jresult)
    class(SmallDelete), target :: this
    character(len=*), intent(in) :: j_start
    character(len=*), intent(in) :: j_end
    logical :: jresult
    integer(4) :: j_beginIndex
    integer(4) :: j_endIndex
    character(len=:), allocatable :: j_text
    class(FileOutputStream), pointer :: j_idFile
    class(DataOutputStream), pointer :: j_idOutData
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            continue
            continue
            j_beginIndex = JR_indexOf(this%f_string, j_start)
            j_endIndex = JR_indexOf(this%f_string, j_end)
            if ((((((j_endIndex > j_beginIndex) .and. (j_beginIndex >= 0)) .and. (j_endIndex >= 0)) .and. (j_beginIndex < 10)) .and. (j_endIndex < 525))) then
                j_text = JR_substring(this%f_string, j_endIndex, len(this%f_string))
                j_idFile => FileOutputStream_jnew_1(this%f_fileName)
                j_idOutData => DataOutputStream_jnew_1(j_idFile)
                call j_idOutData%jm_writeBytes_1(j_text)
                jresult = .true.
                return
            end if
            jresult = .false.
            return
  end function

  recursive function SmallDelete_jm_deleteBetween_3(this, j_start, j_end, j_newText) result(jresult)
    class(SmallDelete), target :: this
    character(len=*), intent(in) :: j_start
    character(len=*), intent(in) :: j_end
    character(len=*), intent(in) :: j_newText
    logical :: jresult
    integer(4) :: j_beginIndex
    integer(4) :: j_endIndex
    character(len=:), allocatable :: j_newStart
    character(len=:), allocatable :: j_text
    class(FileOutputStream), pointer :: j_idFile
    class(DataOutputStream), pointer :: j_idOutData
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            continue
            continue
            j_beginIndex = JR_indexOf(this%f_string, j_start)
            j_endIndex = JR_indexOf(this%f_string, j_end)
            if ((((((j_endIndex > j_beginIndex) .and. (j_beginIndex >= 0)) .and. (j_endIndex >= 0)) .and. (j_beginIndex < 50)) .and. (j_endIndex < 425))) then
                j_newStart = JR_substring(this%f_string, 0, j_beginIndex)
                j_text = JR_substring(this%f_string, (j_endIndex + len(j_end)), len(this%f_string))
                j_idFile => FileOutputStream_jnew_1(this%f_fileName)
                j_idOutData => DataOutputStream_jnew_1(j_idFile)
                call j_idOutData%jm_writeBytes_1(((j_newStart // j_newText) // j_text))
                jresult = .true.
                return
            end if
            jresult = .false.
            return
  end function
end module SmallDelete_m

