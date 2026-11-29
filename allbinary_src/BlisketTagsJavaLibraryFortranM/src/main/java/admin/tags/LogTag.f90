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
module LogTag_m
  use JR_m
  use LogHelperFactory_m
  use TableTag_m
  implicit none

  type, extends(TableTag) :: LogTag
  end type


contains

  function LogTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LogTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LogTag)
      jresult => object
    end select
  end function

  recursive function LogTag_jnew_0() result(this)
    class(LogTag), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'LogTag'
        call this%jm_setTagHelperFactory_1(LogHelperFactory_jas_TagHelperFactoryInterface_jnew(LogHelperFactory_jnew_0()))
        call this%jm_setTagRequestHelperFactory_1(LogHelperFactory_jas_TagHelperFactoryInterface_jnew(LogHelperFactory_jnew_0()))
  end function
end module LogTag_m

function LogTag_jnew_0_jext() result(this)
  use LogTag_m, only: JObject, LogTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => LogTag_jnew_0()
end function

