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
! package org.allbinary.data.tables.user.commerce.inventory.item.options
module BasicOptionItemsEntityFactory_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use BasicOptionItemsEntity_m
  implicit none

  type, extends(JObject) :: BasicOptionItemsEntityFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getBasicOptionItemsEntityInstance_0 => BasicOptionItemsEntityFactory_jm_getBasicOptionItemsEn_bb71a5b5
  end type

  class(BasicOptionItemsEntityFactory), pointer, save :: BasicOptionItemsEntityFactory_jcell_instance => null()
  logical, save :: BasicOptionItemsEntityFactory_jset_instance = .false.

contains

  function BasicOptionItemsEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicOptionItemsEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicOptionItemsEntityFactory)
      jresult => object
    end select
  end function

  function BasicOptionItemsEntityFactory_jstatic_instance() result(jresult)
    class(BasicOptionItemsEntityFactory), pointer :: jresult
    if (.not. BasicOptionItemsEntityFactory_jset_instance) then
      BasicOptionItemsEntityFactory_jset_instance = .true.
      BasicOptionItemsEntityFactory_jcell_instance => BasicOptionItemsEntityFactory_jnew_0()
    end if
    jresult => BasicOptionItemsEntityFactory_jcell_instance
  end function

  subroutine BasicOptionItemsEntityFactory_jsetstatic_instance(jvalue)
    class(BasicOptionItemsEntityFactory), target, optional :: jvalue
    BasicOptionItemsEntityFactory_jset_instance = .true.
    if (present(jvalue)) then
      BasicOptionItemsEntityFactory_jcell_instance => jvalue
    else
      BasicOptionItemsEntityFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function BasicOptionItemsEntityFactory_jnew_0() result(this)
    class(BasicOptionItemsEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'BasicOptionItemsEntityFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function BasicOptionItemsEntityFactory_jm_getInstance_0() result(jresult)
    class(BasicOptionItemsEntityFactory), pointer :: jresult
        jresult => BasicOptionItemsEntityFactory_jstatic_instance()
        return
  end function

  recursive function BasicOptionItemsEntityFactory_jm_getBasicOptionItemsEn_bb71a5b5(this) result(jresult)
    class(BasicOptionItemsEntityFactory), target :: this
    class(BasicOptionItemsEntity), pointer :: jresult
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
            jresult => BasicOptionItemsEntity_jnew_0()
            return
  end function
end module BasicOptionItemsEntityFactory_m

