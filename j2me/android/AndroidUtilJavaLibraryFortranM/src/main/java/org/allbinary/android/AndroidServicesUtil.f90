! 
! AllBinary Open License Version 1 
! Copyright (c) 2019 AllBinary 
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
! package org.allbinary.android
module AndroidServicesUtil_m
  use JR_m
  use List_m
  use ActivityManager_m
  use RunningServiceInfo_m
  use ComponentName_m
  use Context_m
  use ResourceUtil_m
  use LogUtil_m
  implicit none

  type, extends(JObject) :: AndroidServicesUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(ResourceUtil), pointer :: f_resourceUtil => null()
    integer(4) :: f_SERVICE_LIMIT_MAX = 0
    character(len=:), allocatable :: f_IS_SERVICE_RUNNING
    character(len=:), allocatable :: f_SERVICE_NOT_FOUND_RUNNING
  contains
    procedure :: jm_isServiceRunning_1 => AndroidServicesUtil_jm_isServiceRunning_1
  end type

  class(AndroidServicesUtil), pointer, save :: AndroidServicesUtil_jcell_instance => null()
  logical, save :: AndroidServicesUtil_jset_instance = .false.

contains

  function AndroidServicesUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AndroidServicesUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AndroidServicesUtil)
      jresult => object
    end select
  end function

  function AndroidServicesUtil_jstatic_instance() result(jresult)
    class(AndroidServicesUtil), pointer :: jresult
    if (.not. AndroidServicesUtil_jset_instance) then
      AndroidServicesUtil_jset_instance = .true.
      AndroidServicesUtil_jcell_instance => AndroidServicesUtil_jnew_0()
    end if
    jresult => AndroidServicesUtil_jcell_instance
  end function

  subroutine AndroidServicesUtil_jsetstatic_instance(jvalue)
    class(AndroidServicesUtil), target, optional :: jvalue
    AndroidServicesUtil_jset_instance = .true.
    if (present(jvalue)) then
      AndroidServicesUtil_jcell_instance => jvalue
    else
      AndroidServicesUtil_jcell_instance => null()
    end if
  end subroutine

  function AndroidServicesUtil_jnew_0() result(this)
    class(AndroidServicesUtil), pointer :: this
    allocate(this)
    this%jclass = 'AndroidServicesUtil'
    this%f_IS_SERVICE_RUNNING = ''
    this%f_SERVICE_NOT_FOUND_RUNNING = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_resourceUtil => ResourceUtil_jm_getInstance_0()
    this%f_SERVICE_LIMIT_MAX = 1000
    this%f_IS_SERVICE_RUNNING = 'isServiceRunning'
    this%f_SERVICE_NOT_FOUND_RUNNING = 'Service not found Running: '
  end function

  recursive function AndroidServicesUtil_jm_getInstance_0() result(jresult)
    class(AndroidServicesUtil), pointer :: jresult
        jresult => AndroidServicesUtil_jstatic_instance()
        return
  end function

  recursive function AndroidServicesUtil_jm_isServiceRunning_1(this, j_name) result(jresult)
    class(AndroidServicesUtil), target :: this
    character(len=*), intent(in) :: j_name
    logical :: jresult
    class(ActivityManager), pointer :: j_activityManager
    class(JObject), pointer :: j_runningServicesList
    class(RunningServiceInfo), pointer :: j_runningServiceInfo
    class(ComponentName), pointer :: j_serviceComponent
    character(len=:), allocatable :: j_serviceName
    integer(4) :: j_size
    integer(4) :: j_index
    class(Context), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => this%f_resourceUtil%jm_getContext_0()
        j_activityManager => ActivityManager_jcast(jtemp1%jm_getSystemService_1(Context_jstatic_ACTIVITY_SERVICE()))
        j_runningServicesList => j_activityManager%jm_getRunningServices_1(this%f_SERVICE_LIMIT_MAX)
        continue
        continue
        continue
        j_size = j_runningServicesList%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_runningServiceInfo => j_runningServicesList%jm_get_1(j_index)
            j_serviceComponent => j_runningServiceInfo%f_service
            j_serviceName = j_serviceComponent%jm_toString_0()
            if ((JR_indexOf(j_serviceName, j_name) >= 0)) then
                jresult = .true.
                return
            end if
            j_index = j_index + 1
        end do
        call this%f_logUtil%jm_putF_3((this%f_SERVICE_NOT_FOUND_RUNNING // j_name), this, this%f_IS_SERVICE_RUNNING)
        jresult = .false.
        return
  end function
end module AndroidServicesUtil_m

