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
module UpdateOrderTag_m
  use JR_m
  use UpdateOrderHelperFactory_m
  use TableTag_m
  implicit none

  type, extends(TableTag) :: UpdateOrderTag
  end type


contains

  function UpdateOrderTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UpdateOrderTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UpdateOrderTag)
      jresult => object
    end select
  end function

  recursive function UpdateOrderTag_jnew_0() result(this)
    class(UpdateOrderTag), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'UpdateOrderTag'
        call this%jm_setTagHelperFactory_1(UpdateOrderHelperFactory_jas_TagHelperFactoryInterface_jnew(UpdateOrderHelperFactory_jnew_0()))
        call this%jm_setTagRequestHelperFactory_1(UpdateOrderHelperFactory_jas_TagHelperFactoryInterface_jnew(UpdateOrderHelperFactory_jnew_0()))
  end function
end module UpdateOrderTag_m

function UpdateOrderTag_jnew_0_jext() result(this)
  use UpdateOrderTag_m, only: JObject, UpdateOrderTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => UpdateOrderTag_jnew_0()
end function

