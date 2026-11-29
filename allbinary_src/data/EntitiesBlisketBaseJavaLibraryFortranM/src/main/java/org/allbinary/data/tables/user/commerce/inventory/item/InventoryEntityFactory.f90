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
! package org.allbinary.data.tables.user.commerce.inventory.item
module InventoryEntityFactory_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use InventoryEntity_m
  implicit none

  type, extends(JObject) :: InventoryEntityFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getInventoryEntityInstance_0 => InventoryEntityFactory_jm_getInventoryEntityInstance_0
  end type

  class(InventoryEntityFactory), pointer, save :: InventoryEntityFactory_jcell_instance => null()
  logical, save :: InventoryEntityFactory_jset_instance = .false.

contains

  function InventoryEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InventoryEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InventoryEntityFactory)
      jresult => object
    end select
  end function

  function InventoryEntityFactory_jstatic_instance() result(jresult)
    class(InventoryEntityFactory), pointer :: jresult
    if (.not. InventoryEntityFactory_jset_instance) then
      InventoryEntityFactory_jset_instance = .true.
      InventoryEntityFactory_jcell_instance => InventoryEntityFactory_jnew_0()
    end if
    jresult => InventoryEntityFactory_jcell_instance
  end function

  subroutine InventoryEntityFactory_jsetstatic_instance(jvalue)
    class(InventoryEntityFactory), target, optional :: jvalue
    InventoryEntityFactory_jset_instance = .true.
    if (present(jvalue)) then
      InventoryEntityFactory_jcell_instance => jvalue
    else
      InventoryEntityFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function InventoryEntityFactory_jnew_0() result(this)
    class(InventoryEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'InventoryEntityFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function InventoryEntityFactory_jm_getInstance_0() result(jresult)
    class(InventoryEntityFactory), pointer :: jresult
        jresult => InventoryEntityFactory_jstatic_instance()
        return
  end function

  recursive function InventoryEntityFactory_jm_getInventoryEntityInstance_0(this) result(jresult)
    class(InventoryEntityFactory), target :: this
    class(InventoryEntity), pointer :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult => InventoryEntity_jnew_0()
            return
  end function
end module InventoryEntityFactory_m

