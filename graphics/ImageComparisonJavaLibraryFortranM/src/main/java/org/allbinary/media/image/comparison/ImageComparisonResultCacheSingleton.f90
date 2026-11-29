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
! package org.allbinary.media.image.comparison
module ImageComparisonResultCacheSingleton_m
  use JR_m
  use LogUtil_m
  use CacheInterface_m
  use CacheInterfaceFactory_m
  use CachePolicyFactory_m
  use CacheTypeFactory_m
  use CommonStrings_m
  implicit none

  type, extends(JObject) :: ImageComparisonResultCacheSingleton
    class(LogUtil), pointer :: f_logUtil => null()
  end type

  class(CacheInterface), pointer, save :: ImageComparisonResultCacheSingleton_jcell_cacheInterface => null()
  logical, save :: ImageComparisonResultCacheSingleton_jset_cacheInterface = .false.

contains

  function ImageComparisonResultCacheSingleton_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageComparisonResultCacheSingleton), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageComparisonResultCacheSingleton)
      jresult => object
    end select
  end function

  function ImageComparisonResultCacheSingleton_jstatic_cacheInterface() result(jresult)
    class(CacheInterface), pointer :: jresult
    if (.not. ImageComparisonResultCacheSingleton_jset_cacheInterface) then
      ImageComparisonResultCacheSingleton_jset_cacheInterface = .true.
      ImageComparisonResultCacheSingleton_jcell_cacheInterface => null()
    end if
    jresult => ImageComparisonResultCacheSingleton_jcell_cacheInterface
  end function

  subroutine ImageComparisonResultCacheSingleton_jsetstatic_cacheInterface(jvalue)
    class(CacheInterface), target, optional :: jvalue
    ImageComparisonResultCacheSingleton_jset_cacheInterface = .true.
    if (present(jvalue)) then
      ImageComparisonResultCacheSingleton_jcell_cacheInterface => jvalue
    else
      ImageComparisonResultCacheSingleton_jcell_cacheInterface => null()
    end if
  end subroutine

  recursive function ImageComparisonResultCacheSingleton_jnew_0() result(this)
    class(ImageComparisonResultCacheSingleton), pointer :: this
    allocate(this)
    this%jclass = 'ImageComparisonResultCacheSingleton'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function ImageComparisonResultCacheSingleton_jm_getInstance_0() result(jresult)
    class(CacheInterface), pointer :: jresult
        jresult => ImageComparisonResultCacheSingleton_jstatic_cacheInterface()
        return
  end function
end module ImageComparisonResultCacheSingleton_m

