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
! package org.allbinary.business.user.commerce.money.tax
module TaxFactory_m
  use JR_m
  use DynamicObjectData_m
  use StoreFrontInterface_m
  use TaxData_m
  use SimpleStateTaxModule_m
  use TaxModuleInterface_m
  use DomNodeHelper_m
  use DomSearchHelper_m
  use DomDocumentHelper_m
  use FREEBLISKET_PATH_GLOBALS_m
  use URLGLOBALS_m
  use LogUtil_m
  use CryptFileReader_m
  use AbPath_m
  use AbPathData_m
  use StringMaker_m
  use AbeFactory_m
  use AbeClientInformationInterface_m
  use TransformInfoObjectConfigData_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use NodeList_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(JObject) :: TaxFactory
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    character(len=:), allocatable :: f_TAXATIONFILENAME
  contains
    procedure :: jm_getInstance_2 => TaxFactory_jm_getInstance_2
  end type

  class(TaxFactory), pointer, save :: TaxFactory_jcell_instance => null()
  logical, save :: TaxFactory_jset_instance = .false.

contains

  function TaxFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TaxFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TaxFactory)
      jresult => object
    end select
  end function

  function TaxFactory_jstatic_instance() result(jresult)
    class(TaxFactory), pointer :: jresult
    if (.not. TaxFactory_jset_instance) then
      TaxFactory_jset_instance = .true.
      TaxFactory_jcell_instance => TaxFactory_jnew_0()
    end if
    jresult => TaxFactory_jcell_instance
  end function

  subroutine TaxFactory_jsetstatic_instance(jvalue)
    class(TaxFactory), target, optional :: jvalue
    TaxFactory_jset_instance = .true.
    if (present(jvalue)) then
      TaxFactory_jcell_instance => jvalue
    else
      TaxFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function TaxFactory_jnew_0() result(this)
    class(TaxFactory), pointer :: this
    allocate(this)
    this%jclass = 'TaxFactory'
    this%f_TAXATIONFILENAME = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_TAXATIONFILENAME = 'taxationMethod.xml'
        continue
  end function

  recursive function TaxFactory_jm_getInstance_0() result(jresult)
    class(TaxFactory), pointer :: jresult
        jresult => TaxFactory_jstatic_instance()
        return
  end function

  recursive function TaxFactory_jm_getInstance_2(this, j_abeClientInformation, j_storeFrontInterface) result(jresult)
    class(TaxFactory), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    class(TaxModuleInterface), pointer :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(AbPath), pointer :: j_abPath
    class(TransformInfoObjectConfigData), pointer :: j_transformInfoObjectConfigData
    character(len=:), allocatable :: j_data
    class(Document), pointer :: j_document
    class(NodeList), pointer :: j_taxNameNodeList
    class(Node), pointer :: j_node
    class(NodeList), pointer :: j_nodeList
    class(Node), pointer :: j_classNameNode
    character(len=:), allocatable :: j_className
    integer(4) :: j_index
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp1
    class(AbPathData), pointer :: jtemp2
    class(AbPathData), pointer :: jtemp3
    class(AbPathData), pointer :: jtemp4
    class(CryptFileReader), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(AbeFactory), pointer :: jtemp8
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
        jtemp1 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp1%f_XSLPATH)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontInterface%jm_getName_0())
        jtemp2 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp2%f_SEPARATOR)
        jdiscardRef => j_stringBuffer%jm_append_1('generic')
        jtemp3 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp3%f_SEPARATOR)
        jdiscardRef => j_stringBuffer%jm_append_1('taxes')
        jtemp4 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp4%f_SEPARATOR)
        j_abPath => AbPath_jnew_2(j_stringBuffer%jm_toString_0(), this%f_TAXATIONFILENAME)
        j_transformInfoObjectConfigData => TransformInfoObjectConfigData_jm_getInstance_0()
        jtemp5 => CryptFileReader_jnew_2(j_transformInfoObjectConfigData%f_UNCRYPTED_EXTENSION, j_transformInfoObjectConfigData%f_ENCRYPTED_EXTENSION)
        j_data = jtemp5%jm_get_1(j_abPath)
        j_document => DomDocumentHelper_jm_create_1(j_data)
        j_taxNameNodeList => j_document%jm_getElementsByTagName_1(TaxData_jstatic_NAME())
        j_index = 0
        do while ((j_index < j_taxNameNodeList%jm_getLength_0()))
            j_node => j_taxNameNodeList%jm_item_1(j_index)
            j_nodeList => j_node%jm_getChildNodes_0()
            if (associated(j_nodeList)) then
                j_classNameNode => DomSearchHelper_jm_getNode_2(DynamicObjectData_jstatic_NAME(), j_nodeList)
                if (associated(j_classNameNode)) then
                    j_className = DomNodeHelper_jm_getTextNodeValue_1(j_classNameNode)
                    jtemp8 => AbeFactory_jm_getInstance_0()
                    jresult => TaxModuleInterface_jcast(jtemp8%jm_getInstance_2(j_abeClientInformation, j_className))
                    return
                else
                    associate (jstatic_N73478 => LogConfigTypes_jstatic_LOGGING())
                    jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N73478%jm_contains_1(jtemp7%f_TAX)) then
                        call this%f_logUtil%jm_putF_3('Class Node Null', this, this%f_commonStrings%f_GET_INSTANCE)
                    end if
                    end associate
                end if
            else
                associate (jstatic_N73256 => LogConfigTypes_jstatic_LOGGING())
                jtemp6 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N73256%jm_contains_1(jtemp6%f_TAX)) then
                    call this%f_logUtil%jm_putF_3('Tax Name Node Node Children', this, this%f_commonStrings%f_GET_INSTANCE)
                end if
                end associate
            end if
            j_index = j_index + 1
        end do
        jresult => TaxModuleInterface_jcast(SimpleStateTaxModule_jnew_0())
        return
  end function
end module TaxFactory_m

