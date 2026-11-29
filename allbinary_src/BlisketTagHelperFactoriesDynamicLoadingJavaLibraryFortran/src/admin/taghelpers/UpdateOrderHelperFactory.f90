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
! package admin.taghelpers
module UpdateOrderHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: UpdateOrderHelperFactory
  contains
    procedure :: jm_getInstance_2 => UpdateOrderHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: UpdateOrderHelperFactory_jcell_CLASSNAME
  logical, save :: UpdateOrderHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: UpdateOrderHelperFactory_jcell_FACTORYNAME
  logical, save :: UpdateOrderHelperFactory_jset_FACTORYNAME = .false.

contains

  function UpdateOrderHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UpdateOrderHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UpdateOrderHelperFactory)
      jresult => object
    end select
  end function

  function UpdateOrderHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UpdateOrderHelperFactory_jset_CLASSNAME) then
      UpdateOrderHelperFactory_jset_CLASSNAME = .true.
      UpdateOrderHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.UpdateOrderHelper'
    end if
    jresult = UpdateOrderHelperFactory_jcell_CLASSNAME
  end function

  subroutine UpdateOrderHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    UpdateOrderHelperFactory_jset_CLASSNAME = .true.
    UpdateOrderHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function UpdateOrderHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UpdateOrderHelperFactory_jset_FACTORYNAME) then
      UpdateOrderHelperFactory_jset_FACTORYNAME = .true.
      UpdateOrderHelperFactory_jcell_FACTORYNAME = 'UpdateOrderHelperFactory'
    end if
    jresult = UpdateOrderHelperFactory_jcell_FACTORYNAME
  end function

  subroutine UpdateOrderHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    UpdateOrderHelperFactory_jset_FACTORYNAME = .true.
    UpdateOrderHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function UpdateOrderHelperFactory_jnew_0() result(this)
    class(UpdateOrderHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'UpdateOrderHelperFactory'
        continue
  end function

  recursive function UpdateOrderHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(UpdateOrderHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(UpdateOrderHelperFactory_jstatic_FACTORYNAME(), UpdateOrderHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module UpdateOrderHelperFactory_m

