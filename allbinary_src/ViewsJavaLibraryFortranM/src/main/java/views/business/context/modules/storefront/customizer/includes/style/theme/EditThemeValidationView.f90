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
module EditThemeValidationView_m
  use JR_m
  use CategoryFactoryInterface_m
  use CategoryInterface_m
  use StoreThemeCategoryFactory_m
  use StoreThemeCategoryInterface_m
  use StoreThemeCategoryPathValidationView_m
  use CategoryLoaderFactory_m
  use CategoryLoaderInterface_m
  use DomNodeInterface_m
  use DomDocumentHelper_m
  use XmlDocumentHelper_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use ThemeCustomizerView_m
  implicit none

  type, extends(ThemeCustomizerView) :: EditThemeValidationView
  contains
    procedure :: jm_isValid_0 => EditThemeValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => EditThemeValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => EditThemeValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => EditThemeValidationView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => EditThemeValidationView_jm_getTransformInfoInterface_0
  end type

  ! EditThemeValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: EditThemeValidationView_jas_ValidationComponentInterface
    class(EditThemeValidationView), pointer :: jtarget => null()
  end type


contains

  function EditThemeValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EditThemeValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EditThemeValidationView)
      jresult => object
    class is (EditThemeValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function EditThemeValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(EditThemeValidationView), target :: object
    class(EditThemeValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'EditThemeValidationView'
    jresult%jtarget => object
  end function

  recursive function EditThemeValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(EditThemeValidationView), pointer :: this
    allocate(this)
    this%jclass = 'EditThemeValidationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function EditThemeValidationView_jm_isValid_0(this) result(jresult)
    class(EditThemeValidationView), target :: this
    logical :: jresult
    logical :: j_isValid
    class(CategoryFactoryInterface), pointer :: j_categoryFactoryInterface
    class(CategoryLoaderInterface), pointer :: j_categoryLoaderInterface
    class(StoreThemeCategoryInterface), pointer :: j_rootStoreThemeCategoryInterface
    class(StoreThemeCategoryInterface), pointer :: j_storeThemeCategoryInterface
    class(DomNodeInterface), pointer :: j_domNodeInterface
    class(Document), pointer :: j_document
    character(len=:), allocatable :: j_documentString
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(TransformInfoInterface), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_isValid = .true.
            j_categoryFactoryInterface => StoreThemeCategoryFactory_jnew_1(this%jm_getTransformInfoInterface_0())
            j_categoryLoaderInterface => CategoryLoaderFactory_jm_getInstance_1(j_categoryFactoryInterface)
            j_rootStoreThemeCategoryInterface => StoreThemeCategoryInterface_jcast(j_categoryFactoryInterface%jm_getRootInstance_0())
            j_storeThemeCategoryInterface => StoreThemeCategoryInterface_jcast(j_categoryLoaderInterface%jm_getAll_1(CategoryInterface_jcast(j_rootStoreThemeCategoryInterface)))
            this%f_validationInterface => StoreThemeCategoryPathValidationView_jnew_1(StoreThemeCategoryInterface_jcast(j_storeThemeCategoryInterface))
            j_isValid = this%f_validationInterface%jm_isValid_0()
            j_domNodeInterface => DomNodeInterface_jcast(this%f_validationInterface)
            j_document => DomDocumentHelper_jm_create_0()
            call j_document%jm_appendChild_1(j_domNodeInterface%jm_toXmlNode_1(j_document))
            j_documentString = XmlDocumentHelper_jm_toString_1(j_document)
            associate (jstatic_N71741 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71741%jm_contains_1(jtemp1%f_VIEWERROR)) then
                call this%f_logUtil%jm_putF_3(('Setting Data: ' // j_documentString), this, this%f_commonStrings%f_CONSTRUCTOR)
            end if
            end associate
            jtemp2 => this%jm_getTransformInfoInterface_0()
            call jtemp2%jm_setData_1(j_documentString)
            jresult = j_isValid
            return
  end function

  recursive function EditThemeValidationView_jm_validationInfo_0(this) result(jresult)
    class(EditThemeValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp4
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
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_validationInterface%jm_validationInfo_0())
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function EditThemeValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(EditThemeValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function EditThemeValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(EditThemeValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function EditThemeValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(EditThemeValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%ThemeCustomizerView%jm_getTransformInfoInterface_0()
        return
  end function
end module EditThemeValidationView_m

