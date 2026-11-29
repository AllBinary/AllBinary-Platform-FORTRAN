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
module GeographicMapCellTypeFactory_m
  use JR_m
  use LogUtil_m
  use GeographicMapCellType_m
  implicit none

  type, extends(JObject) :: GeographicMapCellTypeFactory
    class(LogUtil), pointer :: f_logUtil => null()
    type(JRef), allocatable :: f_geographicMapCellTypeArray(:)
  contains
    procedure :: jm_get_1 => GeographicMapCellTypeFactory_jm_get_1
    procedure :: jm_getGeographicMapCellTypeArray_0 => GeographicMapCellTypeFactory_jm_getGeographicMapCellTypeArray_0
    procedure :: jm_getStartType_0 => GeographicMapCellTypeFactory_jm_getStartType_0
    procedure :: jm_getEndType_0 => GeographicMapCellTypeFactory_jm_getEndType_0
    procedure :: jm_getEmptyType_0 => GeographicMapCellTypeFactory_jm_getEmptyType_0
    procedure :: jm_isPath_1 => GeographicMapCellTypeFactory_jm_isPath_1
  end type

  class(GeographicMapCellTypeFactory), pointer, save :: GeographicMapCellTypeFactory_jcell_instance => null()
  logical, save :: GeographicMapCellTypeFactory_jset_instance = .false.

contains

  function GeographicMapCellTypeFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapCellTypeFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapCellTypeFactory)
      jresult => object
    end select
  end function

  function GeographicMapCellTypeFactory_jstatic_instance() result(jresult)
    class(GeographicMapCellTypeFactory), pointer :: jresult
    if (.not. GeographicMapCellTypeFactory_jset_instance) then
      GeographicMapCellTypeFactory_jset_instance = .true.
      GeographicMapCellTypeFactory_jcell_instance => GeographicMapCellTypeFactory_jnew_0()
    end if
    jresult => GeographicMapCellTypeFactory_jcell_instance
  end function

  subroutine GeographicMapCellTypeFactory_jsetstatic_instance(jvalue)
    class(GeographicMapCellTypeFactory), target, optional :: jvalue
    GeographicMapCellTypeFactory_jset_instance = .true.
    if (present(jvalue)) then
      GeographicMapCellTypeFactory_jcell_instance => jvalue
    else
      GeographicMapCellTypeFactory_jcell_instance => null()
    end if
  end subroutine

  function GeographicMapCellTypeFactory_jnew_0() result(this)
    class(GeographicMapCellTypeFactory), pointer :: this
    allocate(this)
    this%jclass = 'GeographicMapCellTypeFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_geographicMapCellTypeArray = JR_newRefArray(512)
  end function

  recursive function GeographicMapCellTypeFactory_jm_getInstance_0() result(jresult)
    class(GeographicMapCellTypeFactory), pointer :: jresult
        jresult => GeographicMapCellTypeFactory_jstatic_instance()
        return
  end function

  recursive function GeographicMapCellTypeFactory_jm_get_1(this, j_type) result(jresult)
    class(GeographicMapCellTypeFactory), target :: this
    integer(4), value :: j_type
    class(GeographicMapCellType), pointer :: jresult
        jresult => GeographicMapCellType_jcast(this%f_geographicMapCellTypeArray((j_type) + 1)%v)
        return
  end function

  recursive function GeographicMapCellTypeFactory_jm_getGeographicMapCellTypeArray_0(this) result(jresult)
    class(GeographicMapCellTypeFactory), target :: this
    type(JRef), allocatable :: jresult(:)
        jresult = this%f_geographicMapCellTypeArray
        return
  end function

  recursive function GeographicMapCellTypeFactory_jm_getStartType_0(this) result(jresult)
    class(GeographicMapCellTypeFactory), target :: this
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function GeographicMapCellTypeFactory_jm_getEndType_0(this) result(jresult)
    class(GeographicMapCellTypeFactory), target :: this
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function GeographicMapCellTypeFactory_jm_getEmptyType_0(this) result(jresult)
    class(GeographicMapCellTypeFactory), target :: this
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function GeographicMapCellTypeFactory_jm_isPath_1(this, j_cellType) result(jresult)
    class(GeographicMapCellTypeFactory), target :: this
    class(GeographicMapCellType), target, optional :: j_cellType
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function
end module GeographicMapCellTypeFactory_m

