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
! package org.allbinary.logic.system.loader
module SecuredNativeLibraryHelperWrapper_m
  use JR_m
  use AbKeys_m
  use AbeClientInformationInterface_m
  use LicensingException_m
  use NativeLibraryHelperWrapper_m
  use SecuredNativeLibraryInterface_m
  implicit none

  type, extends(NativeLibraryHelperWrapper) :: SecuredNativeLibraryHelperWrapper
    class(SecuredNativeLibraryInterface), pointer :: f_securedNativeLibraryInterface => null()
  contains
    procedure :: jm_unlock_1 => SecuredNativeLibraryHelperWrapper_jm_unlock_1
  end type


contains

  function SecuredNativeLibraryHelperWrapper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SecuredNativeLibraryHelperWrapper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SecuredNativeLibraryHelperWrapper)
      jresult => object
    end select
  end function

  recursive function SecuredNativeLibraryHelperWrapper_jnew_1(j_securedNativeLibraryInterface) result(this)
    class(SecuredNativeLibraryInterface), target, optional :: j_securedNativeLibraryInterface
    class(SecuredNativeLibraryHelperWrapper), pointer :: this
    allocate(this)
    this%jclass = 'SecuredNativeLibraryHelperWrapper'
    
        continue ! super()
        this%f_securedNativeLibraryInterface => j_securedNativeLibraryInterface
  end function

  recursive function SecuredNativeLibraryHelperWrapper_jm_unlock_1(this, j_abeClientInformation) result(jresult)
    class(SecuredNativeLibraryHelperWrapper), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    logical :: jresult
    class(AbKeys), pointer :: jtemp1
        jtemp1 => AbKeys_jm_getInstance_0()
        jresult = this%f_securedNativeLibraryInterface%jm_unlock_1(jtemp1%jm_getKey_2(j_abeClientInformation, this%f_securedNativeLibraryInterface%jm_getName_0()))
        return
  end function
end module SecuredNativeLibraryHelperWrapper_m

