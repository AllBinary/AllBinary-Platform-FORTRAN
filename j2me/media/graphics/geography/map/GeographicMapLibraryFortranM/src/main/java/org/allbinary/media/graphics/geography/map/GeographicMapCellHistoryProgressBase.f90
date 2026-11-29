! 
! AllBinary Open License Version 1 
! Copyright (c) 2025 AllBinary 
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
module GeographicMapCellHistoryProgressBase_m
  use JR_m
  implicit none

  type, extends(JObject) :: GeographicMapCellHistoryProgressBase
  contains
    procedure :: jm_init_0 => GeographicMapCellHistoryProgressBase_jm_init_0
    procedure :: jm_isAnyProgress_0 => GeographicMapCellHistoryProgressBase_jm_isAnyProgress_0
  end type

  class(GeographicMapCellHistoryProgressBase), pointer, save :: GeographicMapCellHistoryProgressBase_jcell_instance => null()
  logical, save :: GeographicMapCellHistoryProgressBase_jset_instance = .false.

contains

  function GeographicMapCellHistoryProgressBase_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapCellHistoryProgressBase), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapCellHistoryProgressBase)
      jresult => object
    end select
  end function

  function GeographicMapCellHistoryProgressBase_jstatic_instance() result(jresult)
    class(GeographicMapCellHistoryProgressBase), pointer :: jresult
    if (.not. GeographicMapCellHistoryProgressBase_jset_instance) then
      GeographicMapCellHistoryProgressBase_jset_instance = .true.
      GeographicMapCellHistoryProgressBase_jcell_instance => GeographicMapCellHistoryProgressBase_jnew_0()
    end if
    jresult => GeographicMapCellHistoryProgressBase_jcell_instance
  end function

  subroutine GeographicMapCellHistoryProgressBase_jsetstatic_instance(jvalue)
    class(GeographicMapCellHistoryProgressBase), target, optional :: jvalue
    GeographicMapCellHistoryProgressBase_jset_instance = .true.
    if (present(jvalue)) then
      GeographicMapCellHistoryProgressBase_jcell_instance => jvalue
    else
      GeographicMapCellHistoryProgressBase_jcell_instance => null()
    end if
  end subroutine

  recursive function GeographicMapCellHistoryProgressBase_jnew_0() result(this)
    class(GeographicMapCellHistoryProgressBase), pointer :: this
    allocate(this)
    this%jclass = 'GeographicMapCellHistoryProgressBase'
        continue
  end function

  recursive function GeographicMapCellHistoryProgressBase_jm_getInstance_0() result(jresult)
    class(GeographicMapCellHistoryProgressBase), pointer :: jresult
        jresult => GeographicMapCellHistoryProgressBase_jstatic_instance()
        return
  end function

  recursive subroutine GeographicMapCellHistoryProgressBase_jm_init_0(this)
    class(GeographicMapCellHistoryProgressBase), target :: this
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive function GeographicMapCellHistoryProgressBase_jm_isAnyProgress_0(this) result(jresult)
    class(GeographicMapCellHistoryProgressBase), target :: this
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function
end module GeographicMapCellHistoryProgressBase_m

