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
module AdminConfigurationTag_m
  use JR_m
  use AdminConfigurationHelperFactory_m
  use AdminConfigurationRequestHelperFactory_m
  use TableTag_m
  implicit none

  type, extends(TableTag) :: AdminConfigurationTag
  end type


contains

  function AdminConfigurationTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdminConfigurationTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdminConfigurationTag)
      jresult => object
    end select
  end function

  recursive function AdminConfigurationTag_jnew_0() result(this)
    class(AdminConfigurationTag), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AdminConfigurationTag'
        call this%jm_setTagHelperFactory_1(AdminConfigurationHelperFactory_jas_TagHelperFactoryIn_0a81814b(AdminConfigurationHelperFactory_jnew_0()))
        call this%jm_setTagRequestHelperFactory_1(AdminConfigurationRequestHelperFactory_jas_TagHelperFa_7eaa33cc(AdminConfigurationRequestHelperFactory_jnew_0()))
  end function
end module AdminConfigurationTag_m

function AdminConfigurationTag_jnew_0_jext() result(this)
  use AdminConfigurationTag_m, only: JObject, AdminConfigurationTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => AdminConfigurationTag_jnew_0()
end function

