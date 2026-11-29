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
  use BasicArrayList_m
  use BasicArrayListD_m
  use IdGeneratorEntity_m
  use IdGeneratorEntityFactory_m
  use CommonStrings_m
  use LogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Long_m
  use IdGeneratorInterface_m
  implicit none

  type, extends(IdGeneratorInterface) :: UniqueIdGenerator
    class(LogUtil), pointer :: f_logUtil => null()
    class(IdGeneratorEntity), pointer :: f_idGeneratorEntity => null()
    character(len=:), allocatable :: f_name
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
    this%f_name = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        this%f_idGeneratorEntity => IdGeneratorEntity_jcast(IdGeneratorEntityFactory_jm_getInstance_0())
  end function

  recursive subroutine UniqueIdGenerator_jm_initialize_1(this, j_value)
    class(UniqueIdGenerator), target :: this
    integer(4), value :: j_value
    class(BasicArrayList), pointer :: j_vector
    class(CommonStrings), pointer :: j_commonStrings
    class(JObject), pointer :: jtemp1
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
            j_vector => BasicArrayListD_jnew_0()
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(this%f_name))
            jtemp1 => JR_intString(j_value)
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(JR_toString(jtemp1)))
            call this%f_idGeneratorEntity%jm_insert_1(j_vector)
  end subroutine

  recursive subroutine UniqueIdGenerator_jm_setFile_2(this, j_filePathName, j_name)
    class(UniqueIdGenerator), target :: this
    character(len=*), intent(in) :: j_filePathName
    character(len=*), intent(in) :: j_name
        this%f_name = j_name
  end subroutine

  recursive function UniqueIdGenerator_jm_getNext_0(this) result(jresult)
    class(UniqueIdGenerator), target :: this
    character(len=:), allocatable :: jresult
    integer(8) :: j_idLong
    integer(8) :: j_newValue
    class(CommonStrings), pointer :: j_commonStrings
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
            j_idLong = this%f_idGeneratorEntity%jm_get_1(this%f_name)
            j_newValue = JR_longString((int(j_idLong, 8) + 1_8))
            call this%f_idGeneratorEntity%jm_update_2(this%f_name, j_newValue)
            jresult = JR_toString(j_idLong)
            return
  end function
end module UniqueIdGenerator_m

