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
! package org.allbinary.data.generator
module UniqueIdGenerator_m
  use JR_m
  use IOException_m
  use LogUtil_m
  use AbDataInputStream_m
  use AbDataOutputStream_m
  use AbFileInputStream_m
  use AbFileOutputStream_m
  use DataOutputStreamFactory_m
  use StreamUtil_m
  use AbFile_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Long_m
  use IdGeneratorInterface_m
  implicit none

  type, extends(IdGeneratorInterface) :: UniqueIdGenerator
    class(LogUtil), pointer :: f_logUtil => null()
    class(AbFile), pointer :: f_newFile => null()
    integer(8) :: f_id = 0_8
  contains
    procedure :: jm_initialize_1 => UniqueIdGenerator_jm_initialize_1
    procedure :: jm_setFile_2 => UniqueIdGenerator_jm_setFile_2
    procedure :: jm_getNext_0 => UniqueIdGenerator_jm_getNext_0
  end type

  character(len=:), allocatable, save :: UniqueIdGenerator_jcell_EXT
  logical, save :: UniqueIdGenerator_jset_EXT = .false.

contains

  function UniqueIdGenerator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UniqueIdGenerator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UniqueIdGenerator)
      jresult => object
    end select
  end function

  function UniqueIdGenerator_jstatic_EXT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UniqueIdGenerator_jset_EXT) then
      UniqueIdGenerator_jset_EXT = .true.
      UniqueIdGenerator_jcell_EXT = '.unq'
    end if
    jresult = UniqueIdGenerator_jcell_EXT
  end function

  subroutine UniqueIdGenerator_jsetstatic_EXT(jvalue)
    character(len=*), intent(in) :: jvalue
    UniqueIdGenerator_jset_EXT = .true.
    UniqueIdGenerator_jcell_EXT = jvalue
  end subroutine

  recursive function UniqueIdGenerator_jnew_0() result(this)
    class(UniqueIdGenerator), pointer :: this
    allocate(this)
    this%jclass = 'UniqueIdGenerator'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    this%f_id = 0_8
        continue
  end function

  recursive subroutine UniqueIdGenerator_jm_initialize_1(this, j_value)
    class(UniqueIdGenerator), target :: this
    integer(4), value :: j_value
    class(AbDataOutputStream), pointer :: j_idData
    class(CommonStrings), pointer :: j_commonStrings
    class(DataOutputStreamFactory), pointer :: jtemp1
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
            jdiscardBoolean = this%f_newFile%jm_createNewFile_0()
            jtemp1 => DataOutputStreamFactory_jm_getInstance_0()
            j_idData => jtemp1%jm_getInstanceForAbFile_1(this%f_newFile)
            call j_idData%jm_writeLong_1(int(j_value, 8))
  end subroutine

  recursive subroutine UniqueIdGenerator_jm_setFile_2(this, j_filePathName, j_name)
    class(UniqueIdGenerator), target :: this
    character(len=*), intent(in) :: j_filePathName
    character(len=*), intent(in) :: j_name
        this%f_newFile => AbFile_jm_createAbFile_1(j_filePathName)
  end subroutine

  recursive function UniqueIdGenerator_jm_getNext_0(this) result(jresult)
    class(UniqueIdGenerator), target :: this
    character(len=:), allocatable :: jresult
    class(AbDataInputStream), pointer :: j_idData
    class(AbDataOutputStream), pointer :: j_idOutData
    class(AbFileInputStream), pointer :: j_idFile
    class(AbFileOutputStream), pointer :: j_idOutFile
    integer(8) :: j_idLong
    class(CommonStrings), pointer :: j_commonStrings
    class(StreamUtil), pointer :: jtemp3
    class(StreamUtil), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_idData => null()
        j_idOutData => null()
        continue ! try
            j_idFile => AbFileInputStream_jm_createFromAbFile_1(this%f_newFile)
            j_idData => AbDataInputStream_jnew_1(j_idFile)
            this%f_id = j_idData%jm_readLong_0()
            j_idOutFile => AbFileOutputStream_jm_createFromAbFile_1(this%f_newFile)
            j_idOutData => AbDataOutputStream_jnew_1(j_idOutFile)
            call j_idOutData%jm_writeLong_1((this%f_id + 1_8))
            j_idLong = this%f_id
            jresult = JR_toString(j_idLong)
            return
            jtemp3 => StreamUtil_jm_getInstance_0()
            jdiscardBoolean = jtemp3%jm_close_1(j_idData)
            jtemp4 => StreamUtil_jm_getInstance_0()
            jdiscardBoolean = jtemp4%jm_close_1(j_idOutData)
  end function
end module UniqueIdGenerator_m

