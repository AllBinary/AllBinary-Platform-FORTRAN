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
! package views.admin.storefront
module AddValidationStoreFrontView_m
  use JR_m
  use StoreFront_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use FREEBLISKET_PATH_GLOBALS_m
  use URLGLOBALS_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use AbFile_m
  use AbPath_m
  use StringMaker_m
  use StringUtil_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use HttpContextView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use ValidationOnlyTempUtil_m
  use Boolean_m
  use WeblisketSession_m
  implicit none

  type, extends(HttpContextView) :: AddValidationStoreFrontView
    class(StoreFrontInterface), pointer :: f_newStoreFrontInterface => null()
  contains
    procedure :: jm_isValid_0 => AddValidationStoreFrontView_jm_isValid_0
    procedure :: jm_getStoreViewsPath_0 => AddValidationStoreFrontView_jm_getStoreViewsPath_0
    procedure :: jm_validationInfo_0 => AddValidationStoreFrontView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => AddValidationStoreFrontView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => AddValidationStoreFrontView_jm_toValidationInfoNode_1
    procedure :: jm_view_0 => AddValidationStoreFrontView_jm_view_0
    procedure :: jm_getTransformInfoInterface_0 => AddValidationStoreFrontView_jm_getTransformInfoInterface_0
  end type

  ! AddValidationStoreFrontView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: AddValidationStoreFrontView_jas_ValidationComponentInterface
    class(AddValidationStoreFrontView), pointer :: jtarget => null()
  end type


contains

  function AddValidationStoreFrontView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AddValidationStoreFrontView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AddValidationStoreFrontView)
      jresult => object
    class is (AddValidationStoreFrontView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function AddValidationStoreFrontView_jas_ValidationComponentInt_04c8a125(object) result(jresult)
    class(AddValidationStoreFrontView), target :: object
    class(AddValidationStoreFrontView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'AddValidationStoreFrontView'
    jresult%jtarget => object
  end function

  recursive function AddValidationStoreFrontView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(AddValidationStoreFrontView), pointer :: this
    class(PageContext), pointer :: jtemp1
    class(WeblisketSession), pointer :: jtemp2
    allocate(this)
    this%jclass = 'AddValidationStoreFrontView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        jtemp1 => this%jm_getPageContext_0()
        this%f_newStoreFrontInterface => StoreFrontInterface_jcast(StoreFront_jnew_1(HttpServletRequest_jcast(jtemp1%jm_getRequest_0())))
        if (.false.) then
            jtemp2 => this%jm_getWeblisketSession_0()
        call this%f_newStoreFrontInterface%jm_setName_1(jtemp2%jm_getStoreName_0())
        end if
  end function

  recursive function AddValidationStoreFrontView_jm_isValid_0(this) result(jresult)
    class(AddValidationStoreFrontView), target :: this
    logical :: jresult
    logical :: j_valid
    class(AbFile), pointer :: jtemp3
    class(StringUtil), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_valid = .true.
            if (JR_same(this%f_newStoreFrontInterface%jm_isValid_0(), .false.)) then
                j_valid = .false.
            end if
            if (associated(StoreFrontFactory_jm_getInstance_1(this%f_newStoreFrontInterface%jm_getName_0()))) then
                j_valid = .false.
            end if
            jtemp4 => StringUtil_jm_getInstance_0()
            jtemp3 => AbFile_jm_createAbFileFromAbPath_1(AbPath_jnew_2(this%jm_getStoreViewsPath_0(), jtemp4%f_EMPTY_STRING))
            if (jtemp3%jm_isFile_0()) then
                j_valid = .false.
            end if
            jresult = j_valid
            return
  end function

  recursive function AddValidationStoreFrontView_jm_getStoreViewsPath_0(this) result(jresult)
    class(AddValidationStoreFrontView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getMainPath_0())
        jtemp6 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp6%f_XSLPATH)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_newStoreFrontInterface%jm_getName_0())
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function AddValidationStoreFrontView_jm_validationInfo_0(this) result(jresult)
    class(AddValidationStoreFrontView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(AbFile), pointer :: jtemp7
    class(StringUtil), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringBuffer => StringMaker_jnew_0()
            if (JR_same(this%f_newStoreFrontInterface%jm_isValid_0(), .false.)) then
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_newStoreFrontInterface%jm_validationInfo_0())
            end if
            if (associated(StoreFrontFactory_jm_getInstance_1(this%f_newStoreFrontInterface%jm_getName_0()))) then
                jdiscardRef => j_stringBuffer%jm_append_1('Store name already used<br/>')
            end if
            jtemp8 => StringUtil_jm_getInstance_0()
            jtemp7 => AbFile_jm_createAbFileFromAbPath_1(AbPath_jnew_2(this%jm_getStoreViewsPath_0(), jtemp8%f_EMPTY_STRING))
            if (jtemp7%jm_isFile_0()) then
                jdiscardRef => j_stringBuffer%jm_append_1('Store name clashes with template name<br/>')
            end if
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function AddValidationStoreFrontView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(AddValidationStoreFrontView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function AddValidationStoreFrontView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(AddValidationStoreFrontView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function AddValidationStoreFrontView_jm_view_0(this) result(jresult)
    class(AddValidationStoreFrontView), target :: this
    character(len=:), allocatable :: jresult
    class(ValidationOnlyTempUtil), pointer :: jtemp10
        jtemp10 => ValidationOnlyTempUtil_jm_getInstance_0()
        jresult = jtemp10%jm_view_1(AddValidationStoreFrontView_jas_ValidationComponentInt_04c8a125(this))
        return
  end function

  recursive function AddValidationStoreFrontView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(AddValidationStoreFrontView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%HttpContextView%jm_getTransformInfoInterface_0()
        return
  end function
end module AddValidationStoreFrontView_m

