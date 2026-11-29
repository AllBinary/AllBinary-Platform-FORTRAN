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
! package org.allbinary.logic.visual.transform
module StoreTransformer_m
  use JR_m
  use BasicUriResolver_m
  use StoreUriResolver_m
  use AbeClientInformationInterface_m
  use TransformInfoInterface_m
  use BasicTransformer_m
  implicit none

  type, extends(BasicTransformer) :: StoreTransformer
  end type


contains

  function StoreTransformer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreTransformer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreTransformer)
      jresult => object
    end select
  end function

  recursive function StoreTransformer_jnew_2(j_abeClientInformation, j_transformInfoInterface) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(StoreTransformer), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StoreTransformer'
        continue ! super()
        call this%jm_setURIResolver_1(URIResolver_jcast(StoreUriResolver_jnew_2(this%jm_getTransformInfoInterface_0(), BasicUriResolver_jcast(this%jm_getURIResolver_0()))))
  end function
end module StoreTransformer_m

