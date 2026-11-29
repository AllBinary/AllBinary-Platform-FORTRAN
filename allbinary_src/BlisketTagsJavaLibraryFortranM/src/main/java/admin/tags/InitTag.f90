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
module InitTag_m
  use JR_m
  use InitHelperFactory_m
  use TableTag_m
  implicit none

  type, extends(TableTag) :: InitTag
  end type


contains

  function InitTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InitTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InitTag)
      jresult => object
    end select
  end function

  recursive function InitTag_jnew_0() result(this)
    class(InitTag), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InitTag'
        call this%jm_setTagHelperFactory_1(InitHelperFactory_jas_TagHelperFactoryInterface_jnew(InitHelperFactory_jnew_0()))
        call this%jm_setTagRequestHelperFactory_1(InitHelperFactory_jas_TagHelperFactoryInterface_jnew(InitHelperFactory_jnew_0()))
  end function
end module InitTag_m

function InitTag_jnew_0_jext() result(this)
  use InitTag_m, only: JObject, InitTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => InitTag_jnew_0()
end function

