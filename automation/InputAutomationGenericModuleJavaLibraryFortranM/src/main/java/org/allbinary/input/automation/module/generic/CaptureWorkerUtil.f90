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
! package org.allbinary.input.automation.module.generic
module CaptureWorkerUtil_m
  use JR_m
  use BasicArrayList_m
  use ProfileActionScriptConditionInterface_m
  use LogUtil_m
  use CommonStrings_m
  use Long_m
  implicit none

  type, extends(JObject) :: CaptureWorkerUtil
    class(LogUtil), pointer :: f_logUtil => null()
  end type


contains

  function CaptureWorkerUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CaptureWorkerUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CaptureWorkerUtil)
      jresult => object
    end select
  end function

  recursive function CaptureWorkerUtil_jnew_0() result(this)
    class(CaptureWorkerUtil), pointer :: this
    allocate(this)
    this%jclass = 'CaptureWorkerUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive subroutine CaptureWorkerUtil_jm_processProfileActionConditions_2(j_vector, j_frame)
    class(BasicArrayList), target, optional :: j_vector
    integer(8), value :: j_frame
    class(LogUtil), pointer :: j_logUtil
    class(CommonStrings), pointer :: j_commonStrings
    integer(4) :: j_size
    class(ProfileActionScriptConditionInterface), pointer :: j_profileActionConditionInterface
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_logUtil => LogUtil_jm_getInstance_0()
        j_commonStrings => CommonStrings_jm_getInstance_0()
        call j_logUtil%jm_putF_3(j_commonStrings%f_START, JR_boxString('CaptureWorkerUtil'), 'processProfileActionConditions')
        j_size = j_vector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_profileActionConditionInterface => ProfileActionScriptConditionInterface_jcast(j_vector%jm_get_1(j_index))
            if (j_profileActionConditionInterface%jm_shouldProcess_1(j_frame)) then
                call j_profileActionConditionInterface%jm_process_1(j_frame)
            else
                continue
            end if
            j_index = j_index + 1
        end do
  end subroutine
end module CaptureWorkerUtil_m

