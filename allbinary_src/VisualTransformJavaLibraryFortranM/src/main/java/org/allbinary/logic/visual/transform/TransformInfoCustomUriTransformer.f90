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
module TransformInfoCustomUriTransformer_m
  use JR_m
  use BasicUriResolver_m
  use CustomUriResolver_m
  use AbeClientInformationInterface_m
  use TransformInfoInterface_m
  use TransformInfoObjectConfigAndManipulatorFactory_m
  use TransformInfoObjectConfigInterface_m
  use BasicTransformer_m
  implicit none

  type, extends(BasicTransformer) :: TransformInfoCustomUriTransformer
  end type


contains

  function TransformInfoCustomUriTransformer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoCustomUriTransformer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoCustomUriTransformer)
      jresult => object
    end select
  end function

  recursive function TransformInfoCustomUriTransformer_jnew_2(j_abeClientInformation, j_transformInfoInterface) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(TransformInfoCustomUriTransformer), pointer :: this
    class(TransformInfoObjectConfigInterface), pointer :: j_transformInfoObjectConfigInterface
    class(TransformInfoObjectConfigAndManipulatorFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransformInfoCustomUriTransformer'
        continue ! super()
        jtemp1 => TransformInfoObjectConfigAndManipulatorFactory_jm_getInstance_0()
        j_transformInfoObjectConfigInterface => TransformInfoObjectConfigInterface_jcast(jtemp1%jm_getInstance_2(j_abeClientInformation, j_transformInfoInterface))
        call this%jm_setURIResolver_1(URIResolver_jcast(CustomUriResolver_jnew_2(j_transformInfoObjectConfigInterface%jm_getImportUriPath_0(), BasicUriResolver_jcast(this%jm_getURIResolver_0()))))
  end function
end module TransformInfoCustomUriTransformer_m

