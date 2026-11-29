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
! package org.allbinary.logic.visual.transform.info
module TransformInfoHttpComposite_m
  use JR_m
  use HashMap_m
  use WeblisketSession_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformInfoHttpInterface_m
  use TransformInfoInterface_m
  implicit none

  type, extends(JObject) :: TransformInfoHttpComposite
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(TransformInfoHttpInterface), pointer :: f_transformInfoInterface => null()
  contains
    procedure :: jm_getTransformInfoInterface_0 => TransformInfoHttpComposite_jm_getTransformInfoInterface_0
    procedure :: jm_getWeblisketSession_0 => TransformInfoHttpComposite_jm_getWeblisketSession_0
    procedure :: jm_getPageContext_0 => TransformInfoHttpComposite_jm_getPageContext_0
    procedure :: jm_getPropertiesHashMap_0 => TransformInfoHttpComposite_jm_getPropertiesHashMap_0
  end type


contains

  function TransformInfoHttpComposite_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoHttpComposite), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoHttpComposite)
      jresult => object
    end select
  end function

  recursive function TransformInfoHttpComposite_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(TransformInfoHttpComposite), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransformInfoHttpComposite'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        associate (jstatic_N69690 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69690%jm_contains_1(jtemp1%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('View Name: ' // j_transformInfoInterface%jm_getName_0()), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        this%f_transformInfoInterface => TransformInfoHttpInterface_jcast(j_transformInfoInterface)
  end function

  recursive function TransformInfoHttpComposite_jm_getTransformInfoInterface_0(this) result(jresult)
    class(TransformInfoHttpComposite), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%f_transformInfoInterface
        return
  end function

  recursive function TransformInfoHttpComposite_jm_getWeblisketSession_0(this) result(jresult)
    class(TransformInfoHttpComposite), target :: this
    class(WeblisketSession), pointer :: jresult
        jresult => WeblisketSession_jnew_2(this%jm_getPropertiesHashMap_0(), this%jm_getPageContext_0())
        return
  end function

  recursive function TransformInfoHttpComposite_jm_getPageContext_0(this) result(jresult)
    class(TransformInfoHttpComposite), target :: this
    class(PageContext), pointer :: jresult
        jresult => this%f_transformInfoInterface%jm_getPageContext_0()
        return
  end function

  recursive function TransformInfoHttpComposite_jm_getPropertiesHashMap_0(this) result(jresult)
    class(TransformInfoHttpComposite), target :: this
    class(HashMap), pointer :: jresult
        jresult => this%f_transformInfoInterface%jm_getPropertiesHashMap_0()
        return
  end function
end module TransformInfoHttpComposite_m

