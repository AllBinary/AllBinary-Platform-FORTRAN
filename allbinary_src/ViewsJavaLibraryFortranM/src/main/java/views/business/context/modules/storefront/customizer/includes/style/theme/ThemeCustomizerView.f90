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
! package views.business.context.modules.storefront.customizer.includes.style.theme
module ThemeCustomizerView_m
  use JR_m
  use DomNodeInterface_m
  use LogUtil_m
  use ValidationInterface_m
  use TransformInfoInterface_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(HttpStoreComponentView) :: ThemeCustomizerView
    class(ValidationInterface), pointer :: f_validationInterface => null()
  contains
    procedure :: jm_addDomNodeInterfaces_0 => ThemeCustomizerView_jm_addDomNodeInterfaces_0
    procedure :: jm_view_0 => ThemeCustomizerView_jm_view_0
  end type


contains

  function ThemeCustomizerView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ThemeCustomizerView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ThemeCustomizerView)
      jresult => object
    end select
  end function

  recursive function ThemeCustomizerView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(ThemeCustomizerView), pointer :: this
    allocate(this)
    this%jclass = 'ThemeCustomizerView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
  end function

  recursive subroutine ThemeCustomizerView_jm_addDomNodeInterfaces_0(this)
    class(ThemeCustomizerView), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_addDomNodeInterface_1(DomNodeInterface_jcast(this%f_validationInterface))
  end subroutine

  recursive function ThemeCustomizerView_jm_view_0(this) result(jresult)
    class(ThemeCustomizerView), target :: this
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
end module ThemeCustomizerView_m

