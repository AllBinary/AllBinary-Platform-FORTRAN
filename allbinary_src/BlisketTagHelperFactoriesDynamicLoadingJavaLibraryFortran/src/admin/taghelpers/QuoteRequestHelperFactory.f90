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
module QuoteRequestHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: QuoteRequestHelperFactory
  contains
    procedure :: jm_getInstance_2 => QuoteRequestHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: QuoteRequestHelperFactory_jcell_CLASSNAME
  logical, save :: QuoteRequestHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: QuoteRequestHelperFactory_jcell_FACTORYNAME
  logical, save :: QuoteRequestHelperFactory_jset_FACTORYNAME = .false.

contains

  function QuoteRequestHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(QuoteRequestHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (QuoteRequestHelperFactory)
      jresult => object
    end select
  end function

  function QuoteRequestHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. QuoteRequestHelperFactory_jset_CLASSNAME) then
      QuoteRequestHelperFactory_jset_CLASSNAME = .true.
      QuoteRequestHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.QuoteRequestHelper'
    end if
    jresult = QuoteRequestHelperFactory_jcell_CLASSNAME
  end function

  subroutine QuoteRequestHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    QuoteRequestHelperFactory_jset_CLASSNAME = .true.
    QuoteRequestHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function QuoteRequestHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. QuoteRequestHelperFactory_jset_FACTORYNAME) then
      QuoteRequestHelperFactory_jset_FACTORYNAME = .true.
      QuoteRequestHelperFactory_jcell_FACTORYNAME = 'QuodeRequestHelperFactory'
    end if
    jresult = QuoteRequestHelperFactory_jcell_FACTORYNAME
  end function

  subroutine QuoteRequestHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    QuoteRequestHelperFactory_jset_FACTORYNAME = .true.
    QuoteRequestHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function QuoteRequestHelperFactory_jnew_0() result(this)
    class(QuoteRequestHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'QuoteRequestHelperFactory'
        continue
  end function

  recursive function QuoteRequestHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(QuoteRequestHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(QuoteRequestHelperFactory_jstatic_FACTORYNAME(), QuoteRequestHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module QuoteRequestHelperFactory_m

