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
module AuthenticationHelperUtil_m
  use JR_m
  use BasicArrayList_m
  use BasicUserRole_m
  use UserRole_m
  use URLGLOBALS_m
  use HttpFilePermissions_m
  use HttpRequestUtil_m
  use LogUtil_m
  use AbPath_m
  use StringUtil_m
  use CommonLabels_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use AuthenticationHelper_m
  implicit none

  type, extends(JObject) :: AuthenticationHelperUtil
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_isAuthorized_2 => AuthenticationHelperUtil_jm_isAuthorized_2
  end type

  class(AuthenticationHelperUtil), pointer, save :: AuthenticationHelperUtil_jcell_instance => null()
  logical, save :: AuthenticationHelperUtil_jset_instance = .false.

contains

  function AuthenticationHelperUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AuthenticationHelperUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AuthenticationHelperUtil)
      jresult => object
    end select
  end function

  function AuthenticationHelperUtil_jstatic_instance() result(jresult)
    class(AuthenticationHelperUtil), pointer :: jresult
    if (.not. AuthenticationHelperUtil_jset_instance) then
      AuthenticationHelperUtil_jset_instance = .true.
      AuthenticationHelperUtil_jcell_instance => AuthenticationHelperUtil_jnew_0()
    end if
    jresult => AuthenticationHelperUtil_jcell_instance
  end function

  subroutine AuthenticationHelperUtil_jsetstatic_instance(jvalue)
    class(AuthenticationHelperUtil), target, optional :: jvalue
    AuthenticationHelperUtil_jset_instance = .true.
    if (present(jvalue)) then
      AuthenticationHelperUtil_jcell_instance => jvalue
    else
      AuthenticationHelperUtil_jcell_instance => null()
    end if
  end subroutine

  function AuthenticationHelperUtil_jnew_0() result(this)
    class(AuthenticationHelperUtil), pointer :: this
    allocate(this)
    this%jclass = 'AuthenticationHelperUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
  end function

  recursive function AuthenticationHelperUtil_jm_getInstance_0() result(jresult)
    class(AuthenticationHelperUtil), pointer :: jresult
        jresult => AuthenticationHelperUtil_jstatic_instance()
        return
  end function

  recursive function AuthenticationHelperUtil_jm_isAuthorized_2(this, j_authenticationHelper, j_filePath) result(jresult)
    class(AuthenticationHelperUtil), target :: this
    class(AuthenticationHelper), target, optional :: j_authenticationHelper
    character(len=*), intent(in) :: j_filePath
    logical :: jresult
    integer(4) :: j_endIndex
    class(AbPath), pointer :: j_fullPath
    class(HttpFilePermissions), pointer :: j_downloadFilePermissions
    class(BasicArrayList), pointer :: j_userRoles
    class(UserRole), pointer :: j_userRole
    class(BasicUserRole), pointer :: j_basicUserRole
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(CommonLabels), pointer :: jtemp2
    class(HttpRequestUtil), pointer :: jtemp3
    class(StringUtil), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N70810 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70810%jm_contains_1(jtemp1%f_VIEWERROR)) then
            jtemp2 => CommonLabels_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3((jtemp2%f_START // j_filePath), this, 'isAuthorized()')
        end if
        end associate
        jtemp3 => HttpRequestUtil_jm_getInstance_0()
        j_endIndex = jtemp3%jm_getLastSeparatorIndex_1(j_filePath)
        jtemp4 => StringUtil_jm_getInstance_0()
        j_fullPath => AbPath_jnew_2((URLGLOBALS_jm_getWebappPath_0() // JR_substring(j_filePath, 0, j_endIndex)), jtemp4%f_EMPTY_STRING)
        j_downloadFilePermissions => HttpFilePermissions_jnew_1(j_fullPath)
        j_userRoles => j_downloadFilePermissions%jm_getUserRoles_0()
        j_userRole => j_authenticationHelper%jm_getRole_0()
        j_basicUserRole => j_userRole%jm_getBasicUserRole_0()
        if (j_userRoles%jm_contains_1(j_basicUserRole)) then
            associate (jstatic_N71467 => LogConfigTypes_jstatic_LOGGING())
            jtemp6 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71467%jm_contains_1(jtemp6%f_VIEW)) then
                call this%f_logUtil%jm_putF_3('Authorized', this, 'isAuthorized()')
            end if
            end associate
            jresult = .true.
            return
        else
            associate (jstatic_N71332 => LogConfigTypes_jstatic_LOGGING())
            jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71332%jm_contains_1(jtemp5%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('Not Authorized: ' // j_basicUserRole%jm_toString_0()), this, 'isAuthorized()')
            end if
            end associate
            jresult = .false.
            return
        end if
  end function
end module AuthenticationHelperUtil_m

