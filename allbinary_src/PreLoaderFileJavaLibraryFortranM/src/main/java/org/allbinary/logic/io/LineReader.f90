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
module LineReader_m
  use JR_m
  use DataInputStream_m
  use LogUtil_m
  use CommonSeps_m
  use CommonStrings_m
  use AbFileInputStream_m
  implicit none

  type, extends(JObject) :: LineReader
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    character(len=:), allocatable :: f_fileName
    character(len=:), allocatable :: f_string
    integer(4) :: f_index = 0
    class(AbFileInputStream), pointer :: f_idFile => null()
    class(DataInputStream), pointer :: f_idData => null()
  contains
    procedure :: jm_hasNext_0 => LineReader_jm_hasNext_0
    procedure :: jm_next_0 => LineReader_jm_next_0
  end type


contains

  function LineReader_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LineReader), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LineReader)
      jresult => object
    end select
  end function

  recursive function LineReader_jnew_1(j_fileName) result(this)
    character(len=*), intent(in) :: j_fileName
    class(LineReader), pointer :: this
    integer(4), allocatable :: j_bytes(:)
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'LineReader'
    this%f_fileName = ''
    this%f_string = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    this%f_index = 0
    
    
        continue ! try
            j_bytes = JR_newIntArray(100000)
            this%f_fileName = j_fileName
            this%f_idFile => AbFileInputStream_jnew_1(j_fileName)
            jdiscardInt = this%f_idFile%jm_read_1(j_bytes)
            this%f_string = JR_fromBytes(j_bytes)
  end function

  recursive function LineReader_jm_hasNext_0(this) result(jresult)
    class(LineReader), target :: this
    logical :: jresult
    integer(4) :: j_nextIndex
    class(CommonSeps), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp1 => CommonSeps_jm_getInstance_0()
            j_nextIndex = JR_indexOf(this%f_string, jtemp1%f_NEW_LINE, this%f_index)
            if ((j_nextIndex == (-1))) then
                jresult = .false.
                return
            end if
            jresult = .true.
            return
  end function

  recursive function LineReader_jm_next_0(this) result(jresult)
    class(LineReader), target :: this
    character(len=:), allocatable :: jresult
    integer(4) :: j_nextIndex
    character(len=:), allocatable :: j_temp
    class(CommonSeps), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp2 => CommonSeps_jm_getInstance_0()
            j_nextIndex = JR_indexOf(this%f_string, jtemp2%f_NEW_LINE, this%f_index)
            if ((j_nextIndex == (-1))) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            j_temp = JR_substring(this%f_string, this%f_index, j_nextIndex)
            this%f_index = (j_nextIndex + 1)
            jresult = j_temp
            return
  end function
end module LineReader_m

