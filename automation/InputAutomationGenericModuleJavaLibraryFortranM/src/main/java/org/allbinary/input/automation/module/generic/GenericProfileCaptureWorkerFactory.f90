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
module GenericProfileCaptureWorkerFactory_m
  use JR_m
  use BasicArrayList_m
  use GenericProfile_m
  use GenericProfileDataWorkerType_m
  use SavedCaptureGenericProfileDataWorkerType_m
  use CaptureWorkerInterface_m
  use ScreenCaptureImagesWorker_m
  use SavedCaptureImagesWorker_m
  implicit none

  type, extends(JObject) :: GenericProfileCaptureWorkerFactory
  end type


contains

  function GenericProfileCaptureWorkerFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericProfileCaptureWorkerFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericProfileCaptureWorkerFactory)
      jresult => object
    end select
  end function

  recursive function GenericProfileCaptureWorkerFactory_jnew_0() result(this)
    class(GenericProfileCaptureWorkerFactory), pointer :: this
    allocate(this)
    this%jclass = 'GenericProfileCaptureWorkerFactory'
        continue
  end function

  recursive function GenericProfileCaptureWorkerFactory_jm_getInstance_1(j_genericProfile) result(jresult)
    class(GenericProfile), target, optional :: j_genericProfile
    class(CaptureWorkerInterface), pointer :: jresult
    class(BasicArrayList), pointer :: j_vector
    integer(4) :: j_size
    class(GenericProfileDataWorkerType), pointer :: j_genericProfileDataWorkerType
    integer(4) :: j_index
        j_vector => j_genericProfile%jm_getGenericProfileDataWorkerTypeVector_0()
        j_size = j_vector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_genericProfileDataWorkerType => GenericProfileDataWorkerType_jcast(j_vector%jm_get_1(j_index))
            if (JR_same(j_genericProfileDataWorkerType, GenericProfileDataWorkerType_jstatic_SCREEN_CAPTURE())) then
                jresult => ScreenCaptureImagesWorker_jas_CaptureWorkerInterface_jnew(ScreenCaptureImagesWorker_jnew_0())
                return
            else if (JR_same(j_genericProfileDataWorkerType, GenericProfileDataWorkerType_jstatic_SAVED_CAPTURE())) then
                jresult => SavedCaptureImagesWorker_jas_CaptureWorkerInterface_jnew(SavedCaptureImagesWorker_jnew_1(SavedCaptureGenericProfileDataWorkerType_jcast(j_genericProfileDataWorkerType)))
                return
            end if
            j_index = j_index + 1
        end do
        error stop JR_toString(JR_newJObject('Exception'))
  end function
end module GenericProfileCaptureWorkerFactory_m

