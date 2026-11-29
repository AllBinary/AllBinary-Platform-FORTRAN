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
! package org.allbinary.media.graphics.geography.map
module GeographicMapCellType_m
  use JR_m
  use LogUtil_m
  use SmallIntegerSingletonFactory_m
  use Integer_m
  use GeographicMapCellTypeFactory_m
  use Integer_m
  implicit none

  type, extends(JObject) :: GeographicMapCellType
    class(LogUtil), pointer :: f_logUtil => null()
    integer(4) :: f_type = 0
  contains
    procedure :: jm_getType_0 => GeographicMapCellType_jm_getType_0
    procedure :: jm_toString_0 => GeographicMapCellType_jm_toString_0
  end type

  type(JRef), allocatable, save :: GeographicMapCellType_jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY(:)
  logical, save :: GeographicMapCellType_jset_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY = .false.
  class(GeographicMapCellType), pointer, save :: GeographicMapCellType_jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE => null()
  logical, save :: GeographicMapCellType_jset_NULL_GEOGRAPHIC_MAP_CELL_TYPE = .false.

contains

  function GeographicMapCellType_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapCellType), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapCellType)
      jresult => object
    end select
  end function

  function GeographicMapCellType_jstatic_NULL_GEOGRAPHIC_MAP_CELL_3b478859() result(jresult)
    type(JRef), allocatable :: jresult(:)
    if (.not. GeographicMapCellType_jset_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY) then
      GeographicMapCellType_jset_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY = .true.
      GeographicMapCellType_jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY = JR_newRefArray(0)
    end if
    jresult = GeographicMapCellType_jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY
  end function

  subroutine GeographicMapCellType_jsetstatic_NULL_GEOGRAPHIC_MAP_C_b6ece123(jvalue)
    type(JRef) :: jvalue(:)
    GeographicMapCellType_jset_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY = .true.
    GeographicMapCellType_jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY = jvalue
  end subroutine

  function GeographicMapCellType_jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE() result(jresult)
    class(GeographicMapCellType), pointer :: jresult
    if (.not. GeographicMapCellType_jset_NULL_GEOGRAPHIC_MAP_CELL_TYPE) then
      GeographicMapCellType_jset_NULL_GEOGRAPHIC_MAP_CELL_TYPE = .true.
      GeographicMapCellType_jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE => GeographicMapCellType_jnew_2(Integer_jstatic_MIN_VALUE(), 0)
    end if
    jresult => GeographicMapCellType_jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE
  end function

  subroutine GeographicMapCellType_jsetstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE(jvalue)
    class(GeographicMapCellType), target, optional :: jvalue
    GeographicMapCellType_jset_NULL_GEOGRAPHIC_MAP_CELL_TYPE = .true.
    if (present(jvalue)) then
      GeographicMapCellType_jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE => jvalue
    else
      GeographicMapCellType_jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE => null()
    end if
  end subroutine

  recursive function GeographicMapCellType_jnew_2(j_type, j_reset) result(this)
    integer(4), value :: j_type
    integer(4), value :: j_reset
    class(GeographicMapCellType), pointer :: this
    class(GeographicMapCellTypeFactory), pointer :: j_geographicMapCellTypeFactory
    type(JRef), allocatable :: j_geographicMapCellTypeArray(:)
    allocate(this)
    this%jclass = 'GeographicMapCellType'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_type = j_type
        if ((j_type /= Integer_jstatic_MIN_VALUE())) then
            j_geographicMapCellTypeFactory => GeographicMapCellTypeFactory_jm_getInstance_0()
            j_geographicMapCellTypeArray = j_geographicMapCellTypeFactory%jm_getGeographicMapCellTypeArray_0()
            if (((.not. associated(GeographicMapCellType_jcast(j_geographicMapCellTypeArray((j_type) + 1)%v))) .or. (j_reset == 1))) then
                j_geographicMapCellTypeArray((j_type) + 1)%v => this
            else
                if ((j_reset /= (-1))) then
                    error stop JR_toString(JR_newJObject('RuntimeException'))
                end if
            end if
        end if
  end function

  recursive function GeographicMapCellType_jm_getType_0(this) result(jresult)
    class(GeographicMapCellType), target :: this
    integer(4) :: jresult
        jresult = this%f_type
        return
  end function

  recursive function GeographicMapCellType_jm_toString_0(this) result(jresult)
    class(GeographicMapCellType), target :: this
    character(len=:), allocatable :: jresult
    integer(4) :: jtemp1
    class(SmallIntegerSingletonFactory), pointer :: jtemp2
        jtemp2 => SmallIntegerSingletonFactory_jm_getInstance_0()
        jtemp1 = jtemp2%jm_getAt_1(this%f_type)
        jresult = JR_toString(jtemp1)
        return
  end function
end module GeographicMapCellType_m

