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
! package admin.tags
module PermissionItemsTag_m
  use JR_m
  use PermissionItemsHelperFactory_m
  use PermissionItemsRequestHelperFactory_m
  use TableTag_m
  implicit none

  type, extends(TableTag) :: PermissionItemsTag
  end type


contains

  function PermissionItemsTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PermissionItemsTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PermissionItemsTag)
      jresult => object
    end select
  end function

  recursive function PermissionItemsTag_jnew_0() result(this)
    class(PermissionItemsTag), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'PermissionItemsTag'
        call this%jm_setTagHelperFactory_1(PermissionItemsHelperFactory_jas_TagHelperFactoryInterface_jnew(PermissionItemsHelperFactory_jnew_0()))
        call this%jm_setTagRequestHelperFactory_1(PermissionItemsRequestHelperFactory_jas_TagHelperFacto_97011382(PermissionItemsRequestHelperFactory_jnew_0()))
  end function
end module PermissionItemsTag_m

function PermissionItemsTag_jnew_0_jext() result(this)
  use PermissionItemsTag_m, only: JObject, PermissionItemsTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => PermissionItemsTag_jnew_0()
end function

