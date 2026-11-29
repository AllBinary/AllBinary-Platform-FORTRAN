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
! package org.allbinary.data.tables.user.commerce.inventory.item.groups
module BasicGroupItemsEntityFactory_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use BasicGroupItemsEntity_m
  implicit none

  type, extends(JObject) :: BasicGroupItemsEntityFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getBasicGroupItemsEntityInstance_0 => BasicGroupItemsEntityFactory_jm_getBasicGroupItemsEnti_ef0dd0b7
  end type

  class(BasicGroupItemsEntityFactory), pointer, save :: BasicGroupItemsEntityFactory_jcell_instance => null()
  logical, save :: BasicGroupItemsEntityFactory_jset_instance = .false.

contains

  function BasicGroupItemsEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicGroupItemsEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicGroupItemsEntityFactory)
      jresult => object
    end select
  end function

  function BasicGroupItemsEntityFactory_jstatic_instance() result(jresult)
    class(BasicGroupItemsEntityFactory), pointer :: jresult
    if (.not. BasicGroupItemsEntityFactory_jset_instance) then
      BasicGroupItemsEntityFactory_jset_instance = .true.
      BasicGroupItemsEntityFactory_jcell_instance => BasicGroupItemsEntityFactory_jnew_0()
    end if
    jresult => BasicGroupItemsEntityFactory_jcell_instance
  end function

  subroutine BasicGroupItemsEntityFactory_jsetstatic_instance(jvalue)
    class(BasicGroupItemsEntityFactory), target, optional :: jvalue
    BasicGroupItemsEntityFactory_jset_instance = .true.
    if (present(jvalue)) then
      BasicGroupItemsEntityFactory_jcell_instance => jvalue
    else
      BasicGroupItemsEntityFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function BasicGroupItemsEntityFactory_jnew_0() result(this)
    class(BasicGroupItemsEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'BasicGroupItemsEntityFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function BasicGroupItemsEntityFactory_jm_getInstance_0() result(jresult)
    class(BasicGroupItemsEntityFactory), pointer :: jresult
        jresult => BasicGroupItemsEntityFactory_jstatic_instance()
        return
  end function

  recursive function BasicGroupItemsEntityFactory_jm_getBasicGroupItemsEnti_ef0dd0b7(this) result(jresult)
    class(BasicGroupItemsEntityFactory), target :: this
    class(BasicGroupItemsEntity), pointer :: jresult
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
            jresult => BasicGroupItemsEntity_jnew_0()
            return
  end function
end module BasicGroupItemsEntityFactory_m

