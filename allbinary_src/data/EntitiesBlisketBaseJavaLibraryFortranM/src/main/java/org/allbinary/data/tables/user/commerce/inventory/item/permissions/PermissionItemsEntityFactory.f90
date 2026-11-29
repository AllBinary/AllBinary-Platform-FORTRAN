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
! package org.allbinary.data.tables.user.commerce.inventory.item.permissions
module PermissionItemsEntityFactory_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use PermissionItemsEntity_m
  implicit none

  type, extends(JObject) :: PermissionItemsEntityFactory
    class(LogUtil), pointer :: f_logUtil => null()
  end type

  class(PermissionItemsEntityFactory), pointer, save :: PermissionItemsEntityFactory_jcell_instance => null()
  logical, save :: PermissionItemsEntityFactory_jset_instance = .false.

contains

  function PermissionItemsEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PermissionItemsEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PermissionItemsEntityFactory)
      jresult => object
    end select
  end function

  function PermissionItemsEntityFactory_jstatic_instance() result(jresult)
    class(PermissionItemsEntityFactory), pointer :: jresult
    if (.not. PermissionItemsEntityFactory_jset_instance) then
      PermissionItemsEntityFactory_jset_instance = .true.
      PermissionItemsEntityFactory_jcell_instance => PermissionItemsEntityFactory_jnew_0()
    end if
    jresult => PermissionItemsEntityFactory_jcell_instance
  end function

  subroutine PermissionItemsEntityFactory_jsetstatic_instance(jvalue)
    class(PermissionItemsEntityFactory), target, optional :: jvalue
    PermissionItemsEntityFactory_jset_instance = .true.
    if (present(jvalue)) then
      PermissionItemsEntityFactory_jcell_instance => jvalue
    else
      PermissionItemsEntityFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function PermissionItemsEntityFactory_jnew_0() result(this)
    class(PermissionItemsEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'PermissionItemsEntityFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function PermissionItemsEntityFactory_jm_getInstance_0() result(jresult)
    class(PermissionItemsEntityFactory), pointer :: jresult
        jresult => PermissionItemsEntityFactory_jstatic_instance()
        return
  end function

  recursive function PermissionItemsEntityFactory_jm_getPermissionItemsEnti_0fcf3577() result(jresult)
    class(PermissionItemsEntity), pointer :: jresult
    class(LogUtil), pointer :: j_logUtil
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
        j_logUtil => LogUtil_jm_getInstance_0()
        continue ! try
            jresult => PermissionItemsEntity_jnew_0()
            return
  end function
end module PermissionItemsEntityFactory_m

