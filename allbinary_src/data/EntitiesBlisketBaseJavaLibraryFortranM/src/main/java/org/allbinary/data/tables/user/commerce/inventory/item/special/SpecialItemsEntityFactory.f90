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
! package org.allbinary.data.tables.user.commerce.inventory.item.special
module SpecialItemsEntityFactory_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use SpecialItemsEntity_m
  implicit none

  type, extends(JObject) :: SpecialItemsEntityFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getSpecialItemsEntityInstance_0 => SpecialItemsEntityFactory_jm_getSpecialItemsEntityInstance_0
  end type

  class(SpecialItemsEntityFactory), pointer, save :: SpecialItemsEntityFactory_jcell_instance => null()
  logical, save :: SpecialItemsEntityFactory_jset_instance = .false.

contains

  function SpecialItemsEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SpecialItemsEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SpecialItemsEntityFactory)
      jresult => object
    end select
  end function

  function SpecialItemsEntityFactory_jstatic_instance() result(jresult)
    class(SpecialItemsEntityFactory), pointer :: jresult
    if (.not. SpecialItemsEntityFactory_jset_instance) then
      SpecialItemsEntityFactory_jset_instance = .true.
      SpecialItemsEntityFactory_jcell_instance => SpecialItemsEntityFactory_jnew_0()
    end if
    jresult => SpecialItemsEntityFactory_jcell_instance
  end function

  subroutine SpecialItemsEntityFactory_jsetstatic_instance(jvalue)
    class(SpecialItemsEntityFactory), target, optional :: jvalue
    SpecialItemsEntityFactory_jset_instance = .true.
    if (present(jvalue)) then
      SpecialItemsEntityFactory_jcell_instance => jvalue
    else
      SpecialItemsEntityFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function SpecialItemsEntityFactory_jnew_0() result(this)
    class(SpecialItemsEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'SpecialItemsEntityFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function SpecialItemsEntityFactory_jm_getInstance_0() result(jresult)
    class(SpecialItemsEntityFactory), pointer :: jresult
        jresult => SpecialItemsEntityFactory_jstatic_instance()
        return
  end function

  recursive function SpecialItemsEntityFactory_jm_getSpecialItemsEntityInstance_0(this) result(jresult)
    class(SpecialItemsEntityFactory), target :: this
    class(SpecialItemsEntity), pointer :: jresult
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
            jresult => SpecialItemsEntity_jnew_0()
            return
  end function
end module SpecialItemsEntityFactory_m

