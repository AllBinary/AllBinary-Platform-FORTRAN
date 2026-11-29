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
module SmallInsert_m
  use JR_m
  use DataOutputStream_m
  use FileOutputStream_m
  use LogUtil_m
  use AbFileSystem_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use System_m
  implicit none

  type, extends(JObject) :: SmallInsert
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    character(len=:), allocatable :: f_fileName
    character(len=:), allocatable :: f_string
  contains
    procedure :: jm_atBeginning_1 => SmallInsert_jm_atBeginning_1
    procedure :: jm_after_2 => SmallInsert_jm_after_2
    procedure :: jm_atEnd_1 => SmallInsert_jm_atEnd_1
  end type


contains

  function SmallInsert_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SmallInsert), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SmallInsert)
      jresult => object
    end select
  end function

  recursive function SmallInsert_jnew_1(j_fileName) result(this)
    character(len=*), intent(in) :: j_fileName
    class(SmallInsert), pointer :: this
    class(AbFileSystem), pointer :: jtemp1
    allocate(this)
    this%jclass = 'SmallInsert'
    this%f_fileName = ''
    this%f_string = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
        this%f_fileName = j_fileName
        jtemp1 => AbFileSystem_jm_getInstance_0()
        this%f_string = jtemp1%jm_readAsString_1(j_fileName)
  end function

  recursive function SmallInsert_jm_atBeginning_1(this, j_text) result(jresult)
    class(SmallInsert), target :: this
    character(len=*), intent(in) :: j_text
    logical :: jresult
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
            j_idFile => FileOutputStream_jnew_1(this%f_fileName)
            j_idOutData => DataOutputStream_jnew_1(j_idFile)
            call j_idOutData%jm_writeBytes_1((j_text // this%f_string))
            jresult = .true.
            return
  end function

  recursive function SmallInsert_jm_after_2(this, j_text, j_after) result(jresult)
    class(SmallInsert), target :: this
    character(len=*), intent(in) :: j_text
    character(len=*), intent(in) :: j_after
    logical :: jresult
    integer(4) :: j_index
    character(len=:), allocatable :: j_start
    character(len=:), allocatable :: j_end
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
            j_index = JR_indexOf(this%f_string, j_after)
            if ((j_index < 0)) then
                call JR_println(((('No such start: ' // j_after) // ' in: ') // this%f_string))
                jresult = .false.
                return
            end if
            j_index = (j_index + len(j_after))
            j_start = JR_substring(this%f_string, 0, j_index)
            j_end = JR_substring(this%f_string, (j_index + 1), len(this%f_string))
            j_idFile => FileOutputStream_jnew_1(this%f_fileName)
            j_idOutData => DataOutputStream_jnew_1(j_idFile)
            call j_idOutData%jm_writeBytes_1(((j_start // j_text) // j_end))
            call j_idOutData%jm_close_0()
            call j_idFile%jm_close_0()
            jresult = .true.
            return
  end function

  recursive function SmallInsert_jm_atEnd_1(this, j_text) result(jresult)
    class(SmallInsert), target :: this
    character(len=*), intent(in) :: j_text
    logical :: jresult
    class(FileOutputStream), pointer :: j_idFile
    class(DataOutputStream), pointer :: j_idOutData
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_idFile => FileOutputStream_jnew_1(this%f_fileName)
            j_idOutData => DataOutputStream_jnew_1(j_idFile)
            call j_idOutData%jm_writeBytes_1((this%f_string // j_text))
            jresult = .true.
            return
  end function
end module SmallInsert_m

