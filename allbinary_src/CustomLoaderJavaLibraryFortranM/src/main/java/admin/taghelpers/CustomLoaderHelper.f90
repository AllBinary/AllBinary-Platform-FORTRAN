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
module CustomLoaderHelper_m
  use JR_m
  use HashMap_m
  use AppUrlGlobals_m
  use URLGLOBALS_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(JObject) :: CustomLoaderHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_getWebappPath_0 => CustomLoaderHelper_jm_getWebappPath_0
    procedure :: jm_setWebappPath_1 => CustomLoaderHelper_jm_setWebappPath_1
  end type


contains

  function CustomLoaderHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CustomLoaderHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CustomLoaderHelper)
      jresult => object
    end select
  end function

  recursive function CustomLoaderHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(CustomLoaderHelper), pointer :: this
    allocate(this)
    this%jclass = 'CustomLoaderHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
        continue
  end function

  recursive function CustomLoaderHelper_jnew_0() result(this)
    class(CustomLoaderHelper), pointer :: this
    allocate(this)
    this%jclass = 'CustomLoaderHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
        continue
  end function

  recursive function CustomLoaderHelper_jm_getWebappPath_0(this) result(jresult)
    class(CustomLoaderHelper), target :: this
    character(len=:), allocatable :: jresult
        continue ! try
            jresult = URLGLOBALS_jm_getWebappPath_0()
            return
  end function

  recursive subroutine CustomLoaderHelper_jm_setWebappPath_1(this, j_path)
    class(CustomLoaderHelper), target :: this
    character(len=*), intent(in) :: j_path
    class(AppUrlGlobals), pointer :: j_urlGlobals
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
            j_urlGlobals => AppUrlGlobals_jnew_0()
            call j_urlGlobals%jm_setWebappPath_1(j_path)
            call URLGLOBALS_jm_init_1(j_urlGlobals)
  end subroutine
end module CustomLoaderHelper_m

