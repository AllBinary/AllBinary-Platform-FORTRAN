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
! package views.business.context.modules.storefront.customizer.includes.style.css
module CssCustomizerView_m
  use JR_m
  use DomNodeInterface_m
  use LogUtil_m
  use ValidationInterface_m
  use TransformInfoInterface_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(HttpStoreComponentView) :: CssCustomizerView
    class(ValidationInterface), pointer :: f_styleValidationInterface => null()
  contains
    procedure :: jm_addDomNodeInterfaces_0 => CssCustomizerView_jm_addDomNodeInterfaces_0
    procedure :: jm_view_0 => CssCustomizerView_jm_view_0
  end type


contains

  function CssCustomizerView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CssCustomizerView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CssCustomizerView)
      jresult => object
    end select
  end function

  recursive function CssCustomizerView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(CssCustomizerView), pointer :: this
    allocate(this)
    this%jclass = 'CssCustomizerView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
  end function

  recursive subroutine CssCustomizerView_jm_addDomNodeInterfaces_0(this)
    class(CssCustomizerView), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_addDomNodeInterface_1(DomNodeInterface_jcast(this%f_styleValidationInterface))
  end subroutine

  recursive function CssCustomizerView_jm_view_0(this) result(jresult)
    class(CssCustomizerView), target :: this
    character(len=:), allocatable :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%jm_addDomNodeInterfaces_0()
            jresult = this%HttpStoreComponentView%jm_view_0()
            return
  end function
end module CssCustomizerView_m

