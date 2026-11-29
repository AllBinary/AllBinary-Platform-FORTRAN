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
module StaticPagesRequestHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: StaticPagesRequestHelperFactory
  contains
    procedure :: jm_getInstance_2 => StaticPagesRequestHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: StaticPagesRequestHelperFactory_jcell_CLASSNAME
  logical, save :: StaticPagesRequestHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: StaticPagesRequestHelperFactory_jcell_FACTORYNAME
  logical, save :: StaticPagesRequestHelperFactory_jset_FACTORYNAME = .false.

contains

  function StaticPagesRequestHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StaticPagesRequestHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StaticPagesRequestHelperFactory)
      jresult => object
    end select
  end function

  function StaticPagesRequestHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. StaticPagesRequestHelperFactory_jset_CLASSNAME) then
      StaticPagesRequestHelperFactory_jset_CLASSNAME = .true.
      StaticPagesRequestHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.StaticPagesRequestHelper'
    end if
    jresult = StaticPagesRequestHelperFactory_jcell_CLASSNAME
  end function

  subroutine StaticPagesRequestHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    StaticPagesRequestHelperFactory_jset_CLASSNAME = .true.
    StaticPagesRequestHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function StaticPagesRequestHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. StaticPagesRequestHelperFactory_jset_FACTORYNAME) then
      StaticPagesRequestHelperFactory_jset_FACTORYNAME = .true.
      StaticPagesRequestHelperFactory_jcell_FACTORYNAME = 'StaticPagesRequestHelperFactory'
    end if
    jresult = StaticPagesRequestHelperFactory_jcell_FACTORYNAME
  end function

  subroutine StaticPagesRequestHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    StaticPagesRequestHelperFactory_jset_FACTORYNAME = .true.
    StaticPagesRequestHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function StaticPagesRequestHelperFactory_jnew_0() result(this)
    class(StaticPagesRequestHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'StaticPagesRequestHelperFactory'
        continue
  end function

  recursive function StaticPagesRequestHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(StaticPagesRequestHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(StaticPagesRequestHelperFactory_jstatic_FACTORYNAME(), StaticPagesRequestHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module StaticPagesRequestHelperFactory_m

