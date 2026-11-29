! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
! package org.allbinary.thread
module ConcurrentImageLoadingProcessor_m
  use JR_m
  use ProgressCanvas_m
  use ProgressCanvasFactory_m
  use ImageCache_m
  use LogUtil_m
  use CommonStrings_m
  use BaseImageLoadingProcessor_m
  use ABRunnable_m
  use ImageThreadPool_m
  use ThreadPool_m
  implicit none

  type, extends(BaseImageLoadingProcessor) :: ConcurrentImageLoadingProcessor
    class(LogUtil), pointer :: f_logUtil => null()
    class(ABRunnable), pointer :: f_runnable => null()
  contains
    procedure :: jm_runTask_0 => ConcurrentImageLoadingProcessor_jm_runTask_0
  end type


contains

  function ConcurrentImageLoadingProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ConcurrentImageLoadingProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ConcurrentImageLoadingProcessor)
      jresult => object
    end select
  end function

  recursive function ConcurrentImageLoadingProcessor_jnew_1(j_imageCache) result(this)
    class(ImageCache), target, optional :: j_imageCache
    class(ConcurrentImageLoadingProcessor), pointer :: this
    allocate(this)
    this%jclass = 'ConcurrentImageLoadingProcessor'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_runnable => ImageCacheRunnable_jnew_1(j_imageCache)
  end function

  recursive subroutine ConcurrentImageLoadingProcessor_jm_runTask_0(this)
    class(ConcurrentImageLoadingProcessor), target :: this
    class(ThreadPool), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. this%f_runnable%jm_isRunning_0())) then
            jtemp1 => ImageThreadPool_jm_getInstance_0()
            call jtemp1%jm_runTask_1(this%f_runnable)
        end if
  end subroutine
end module ConcurrentImageLoadingProcessor_m

