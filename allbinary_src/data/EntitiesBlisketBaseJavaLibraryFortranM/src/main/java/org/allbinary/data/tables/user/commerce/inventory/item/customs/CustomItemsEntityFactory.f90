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
! package org.allbinary.data.tables.user.commerce.inventory.item.customs
module CustomItemsEntityFactory_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use CustomItemsEntity_m
  implicit none

  type, extends(JObject) :: CustomItemsEntityFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getCustomItemsEntityInstance_0 => CustomItemsEntityFactory_jm_getCustomItemsEntityInstance_0
  end type

  class(CustomItemsEntityFactory), pointer, save :: CustomItemsEntityFactory_jcell_instance => null()
  logical, save :: CustomItemsEntityFactory_jset_instance = .false.

contains

  function CustomItemsEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CustomItemsEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CustomItemsEntityFactory)
      jresult => object
    end select
  end function

  function CustomItemsEntityFactory_jstatic_instance() result(jresult)
    class(CustomItemsEntityFactory), pointer :: jresult
    if (.not. CustomItemsEntityFactory_jset_instance) then
      CustomItemsEntityFactory_jset_instance = .true.
      CustomItemsEntityFactory_jcell_instance => CustomItemsEntityFactory_jnew_0()
    end if
    jresult => CustomItemsEntityFactory_jcell_instance
  end function

  subroutine CustomItemsEntityFactory_jsetstatic_instance(jvalue)
    class(CustomItemsEntityFactory), target, optional :: jvalue
    CustomItemsEntityFactory_jset_instance = .true.
    if (present(jvalue)) then
      CustomItemsEntityFactory_jcell_instance => jvalue
    else
      CustomItemsEntityFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function CustomItemsEntityFactory_jnew_0() result(this)
    class(CustomItemsEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'CustomItemsEntityFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function CustomItemsEntityFactory_jm_getInstance_0() result(jresult)
    class(CustomItemsEntityFactory), pointer :: jresult
        jresult => CustomItemsEntityFactory_jstatic_instance()
        return
  end function

  recursive function CustomItemsEntityFactory_jm_getCustomItemsEntityInstance_0(this) result(jresult)
    class(CustomItemsEntityFactory), target :: this
    class(CustomItemsEntity), pointer :: jresult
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
            jresult => CustomItemsEntity_jnew_0()
            return
  end function
end module CustomItemsEntityFactory_m

