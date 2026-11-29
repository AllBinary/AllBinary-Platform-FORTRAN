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
! package org.allbinary.media.graphics.geography.map.platform
module BasicPlatormGeographicMapCellType_m
  use JR_m
  use SmallIntegerSingletonFactory_m
  use GeographicMapCellType_m
  use BasicArrayList_m
  use BasicArrayListS_m
  use Integer_m
  implicit none

  type, extends(JObject) :: BasicPlatormGeographicMapCellType
    integer(4), allocatable :: f_types(:)
  contains
    procedure :: jm_isType_1 => BasicPlatormGeographicMapCellType_jm_isType_1
    procedure :: jm_hasType_1 => BasicPlatormGeographicMapCellType_jm_hasType_1
  end type


contains

  function BasicPlatormGeographicMapCellType_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicPlatormGeographicMapCellType), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicPlatormGeographicMapCellType)
      jresult => object
    end select
  end function

  recursive function BasicPlatormGeographicMapCellType_jnew_1(j_types) result(this)
    class(BasicArrayList), target, optional :: j_types
    class(BasicPlatormGeographicMapCellType), pointer :: this
    integer(4) :: j_size
    integer(4), allocatable :: j_typeArray(:)
    integer(4) :: j_typeAsInteger
    integer(4) :: j_type
    integer(4) :: j_index
    allocate(this)
    this%jclass = 'BasicPlatormGeographicMapCellType'
    
        j_size = j_types%jm_size_0()
        j_typeArray = JR_newIntArray(j_size)
        continue
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_typeAsInteger = JR_unboxInt(j_types%jm_get_1(j_index))
            j_type = int(j_typeAsInteger, 4)
            GeographicMapCellType_jnew_2(j_type, 0)
            j_typeArray((j_index) + 1) = j_type
            j_index = j_index + 1
        end do
        this%f_types = j_typeArray
  end function

  recursive function BasicPlatormGeographicMapCellType_jm_createType_1(j_type) result(jresult)
    integer(4), value :: j_type
    class(BasicPlatormGeographicMapCellType), pointer :: jresult
    class(BasicArrayList), pointer :: j_types
    class(BasicPlatormGeographicMapCellType), pointer :: j_basicPlatormGeographicMapCellType
    class(SmallIntegerSingletonFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_types => BasicArrayListS_jnew_1(1)
        jtemp1 => SmallIntegerSingletonFactory_jm_getInstance_0()
        jdiscardBoolean = j_types%jm_add_1(JR_boxInt(jtemp1%jm_getAt_1(j_type)))
        j_basicPlatormGeographicMapCellType => BasicPlatormGeographicMapCellType_jnew_1(j_types)
        jresult => j_basicPlatormGeographicMapCellType
        return
  end function

  recursive function BasicPlatormGeographicMapCellType_jm_isType_1(this, j_type) result(jresult)
    class(BasicPlatormGeographicMapCellType), target :: this
    class(GeographicMapCellType), target, optional :: j_type
    logical :: jresult
        jresult = this%jm_hasType_1(j_type%jm_getType_0())
        return
  end function

  recursive function BasicPlatormGeographicMapCellType_jm_hasType_1(this, j_type) result(jresult)
    class(BasicPlatormGeographicMapCellType), target :: this
    integer(4), value :: j_type
    logical :: jresult
    integer(4) :: j_size
    integer(4) :: j_index
        j_size = size(this%f_types, 1)
        j_index = 0
        do while ((j_index < j_size))
            if ((this%f_types((j_index) + 1) == j_type)) then
                jresult = .true.
                return
            end if
            j_index = j_index + 1
        end do
        jresult = .false.
        return
  end function
end module BasicPlatormGeographicMapCellType_m

