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
! package org.allbinary.logic.communication.http.request
module NameSpaceRequestParam_m
  use JR_m
  use HashMap_m
  use StdUtil_m
  use LogUtil_m
  use StringUtil_m
  use Tokenizer_m
  use HtmlNameMathData_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Integer_m
  use NameSpaceRequestParamData_m
  implicit none

  type, extends(JObject) :: NameSpaceRequestParam
    class(LogUtil), pointer :: f_logUtil => null()
    class(BasicArrayList), pointer :: f_nameSpaceVector => null()
    class(HashMap), pointer :: f_nameSpacePropertiesHashMap => null()
    character(len=:), allocatable :: f_value
  contains
    procedure :: jm_getPackages_0 => NameSpaceRequestParam_jm_getPackages_0
    procedure :: jm_getPackageProperties_1 => NameSpaceRequestParam_jm_getPackageProperties_1
    procedure :: jm_getValue_0 => NameSpaceRequestParam_jm_getValue_0
    procedure :: jm_generatePackagePropertiesHashMap_1 => NameSpaceRequestParam_jm_generatePackagePropertiesHashMap_1
  end type


contains

  function NameSpaceRequestParam_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NameSpaceRequestParam), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NameSpaceRequestParam)
      jresult => object
    end select
  end function

  recursive function NameSpaceRequestParam_jnew_2(j_nameSpace, j_value) result(this)
    character(len=*), intent(in) :: j_nameSpace
    character(len=*), intent(in) :: j_value
    class(NameSpaceRequestParam), pointer :: this
    integer(4) :: j_beginIndex
    character(len=:), allocatable :: j_packages
    class(Tokenizer), pointer :: j_sepTokenizer
    class(BasicArrayList), pointer :: j_nameSpaceWithPropertiesVector
    class(Tokenizer), pointer :: j_nameSpaceAndPropertiesTokenizer
    integer(4) :: j_packageIndex
    class(BasicArrayList), pointer :: j_list
    integer(4) :: j_index
    integer(4) :: j_size
    character(len=:), allocatable :: j_nameSpaceWithProperties
    class(BasicArrayList), pointer :: j_nameSpaceAndPropertiesVector
    character(len=:), allocatable :: j_packageName
    character(len=:), allocatable :: j_properties
    class(HashMap), pointer :: j_packagePropertiesHashMap
    class(StdUtil), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    integer(4) :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'NameSpaceRequestParam'
    this%f_value = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        this%f_nameSpaceVector => BasicArrayListD_jnew_0()
        jtemp1 => StdUtil_jm_getInstance_0()
        this%f_nameSpacePropertiesHashMap => jtemp1%jm_createHashMap_0()
        this%f_value = j_value
        j_beginIndex = JR_indexOf(j_nameSpace, NameSpaceRequestParamData_jstatic_NAME())
        if ((j_beginIndex < 0)) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        associate (jstatic_N69938 => NameSpaceRequestParamData_jstatic_NAME(), jstatic_N69963 => NameSpaceRequestParamData_jstatic_SEP())
        j_packages = JR_substring(j_nameSpace, ((j_beginIndex + jstatic_N69938%jm_length_0()) + jstatic_N69963%jm_length_0()))
        end associate
        j_sepTokenizer => Tokenizer_jnew_1(NameSpaceRequestParamData_jstatic_SEP())
        j_nameSpaceWithPropertiesVector => j_sepTokenizer%jm_getTokensFromString_2(j_packages, BasicArrayListD_jnew_0())
        associate (jstatic_N70133 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70133%jm_contains_1(jtemp2%f_HTTPREQUEST)) then
            call this%f_logUtil%jm_putF_3((JR_unescape('\nSep Tokens: ') // j_nameSpaceWithPropertiesVector%jm_toString_0()), this, 'NameSpaceRequestParam()')
        end if
        end associate
        j_nameSpaceAndPropertiesTokenizer => Tokenizer_jnew_1(NameSpaceRequestParamData_jstatic_PROPERTIES())
        j_packageIndex = 0
        j_list => BasicArrayListD_jnew_0()
        j_index = 0
        j_size = j_nameSpaceWithPropertiesVector%jm_size_0()
        do while ((j_index < j_size))
            jtemp3 = j_index
            j_index = j_index + 1
            j_nameSpaceWithProperties = JR_toString(j_nameSpaceWithPropertiesVector%jm_get_1(jtemp3))
            call j_list%jm_clear_0()
            j_nameSpaceAndPropertiesVector => j_nameSpaceAndPropertiesTokenizer%jm_getTokensFromString_2(j_nameSpaceWithProperties, j_list)
            associate (jstatic_N70615 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70615%jm_contains_1(jtemp4%f_HTTPREQUEST)) then
                call this%f_logUtil%jm_putF_3((JR_unescape('\nPackageName and PackageName Properties Tokens: ') // j_nameSpaceAndPropertiesVector%jm_toString_0()), this, 'NameSpaceRequestParam()')
            end if
            end associate
            if ((j_nameSpaceAndPropertiesVector%jm_size_0() > 0)) then
                j_packageName = JR_toString(j_nameSpaceAndPropertiesVector%jm_get_1(0))
                if (.false.) then
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
                jdiscardBoolean = this%f_nameSpaceVector%jm_add_1(JR_boxString(j_packageName))
                if ((j_nameSpaceAndPropertiesVector%jm_size_0() > 1)) then
                    j_properties = JR_toString(j_nameSpaceAndPropertiesVector%jm_get_1(1))
                    j_packagePropertiesHashMap => this%jm_generatePackagePropertiesHashMap_1(j_properties)
                    jdiscardRef => this%f_nameSpacePropertiesHashMap%jm_put_2(JR_intString(j_packageIndex), j_packagePropertiesHashMap)
                end if
                j_packageIndex = j_packageIndex + 1
            end if
        end do
        associate (jstatic_N71178 => LogConfigTypes_jstatic_LOGGING())
        jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71178%jm_contains_1(jtemp5%f_HTTPREQUEST)) then
            call this%f_logUtil%jm_putF_3(('NameSpace: ' // this%f_nameSpaceVector%jm_toString_0()), this, 'NameSpaceRequestParam()')
        end if
        end associate
  end function

  recursive function NameSpaceRequestParam_jm_getPackages_0(this) result(jresult)
    class(NameSpaceRequestParam), target :: this
    class(BasicArrayList), pointer :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N71371 => LogConfigTypes_jstatic_LOGGING())
        jtemp6 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71371%jm_contains_1(jtemp6%f_HTTPREQUEST)) then
            call this%f_logUtil%jm_putF_3(('NameSpace: ' // this%f_nameSpaceVector%jm_toString_0()), this, 'getPackages()')
        end if
        end associate
        jresult => this%f_nameSpaceVector
        return
  end function

  recursive function NameSpaceRequestParam_jm_getPackageProperties_1(this, j_packageIndex) result(jresult)
    class(NameSpaceRequestParam), target :: this
    integer(4), value :: j_packageIndex
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_packagePropertiesHashMap
    class(StdUtil), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_packagePropertiesHashMap => HashMap_jcast(this%f_nameSpacePropertiesHashMap%jm_get_1(JR_intString(j_packageIndex)))
        if ((.not. associated(j_packagePropertiesHashMap))) then
            jtemp7 => StdUtil_jm_getInstance_0()
            j_packagePropertiesHashMap => jtemp7%jm_createHashMap_0()
        end if
        associate (jstatic_N71695 => LogConfigTypes_jstatic_LOGGING())
        jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71695%jm_contains_1(jtemp8%f_HTTPREQUEST)) then
            call this%f_logUtil%jm_putF_3(('Package Properties: ' // j_packagePropertiesHashMap%jm_toString_0()), this, 'getPackagesProperties()')
        end if
        end associate
        jresult => j_packagePropertiesHashMap
        return
  end function

  recursive function NameSpaceRequestParam_jm_getValue_0(this) result(jresult)
    class(NameSpaceRequestParam), target :: this
    character(len=:), allocatable :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N71873 => LogConfigTypes_jstatic_LOGGING())
        jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71873%jm_contains_1(jtemp9%f_HTTPREQUEST)) then
            call this%f_logUtil%jm_putF_3((JR_unescape('\nValue: ') // this%f_value), this, 'getValue()')
        end if
        end associate
        jresult = this%f_value
        return
  end function

  recursive function NameSpaceRequestParam_jm_generatePackagePropertiesHashMap_1(this, j_properties) result(jresult)
    class(NameSpaceRequestParam), target :: this
    character(len=*), intent(in) :: j_properties
    class(HashMap), pointer :: jresult
    class(Tokenizer), pointer :: j_propertiesTokenizer
    class(HashMap), pointer :: j_packagePropertiesHashMap
    class(BasicArrayList), pointer :: j_propertyVector
    class(BasicArrayList), pointer :: j_list
    class(Tokenizer), pointer :: j_propertyTokenizer
    integer(4) :: j_index
    integer(4) :: j_size
    character(len=:), allocatable :: j_property
    class(BasicArrayList), pointer :: j_propertyNameValueVector
    integer(4) :: j_index2
    character(len=:), allocatable :: j_propertyName
    character(len=:), allocatable :: j_propertyValue
    class(StdUtil), pointer :: jtemp10
    class(HtmlNameMathData), pointer :: jtemp11
    integer(4) :: jtemp12
    class(StringUtil), pointer :: jtemp13
    integer(4) :: jtemp14
    class(LogConfigTypeFactory), pointer :: jtemp15
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_propertiesTokenizer => Tokenizer_jnew_1(NameSpaceRequestParamData_jstatic_PROPERTIESSEPARATOR())
        jtemp10 => StdUtil_jm_getInstance_0()
        j_packagePropertiesHashMap => jtemp10%jm_createHashMap_0()
        j_propertyVector => j_propertiesTokenizer%jm_getTokensFromString_2(j_properties, BasicArrayListD_jnew_0())
        j_list => BasicArrayListD_jnew_0()
        jtemp11 => HtmlNameMathData_jm_getInstance_0()
        j_propertyTokenizer => Tokenizer_jnew_1(jtemp11%f_EQUALS)
        j_index = 0
        j_size = j_propertyVector%jm_size_0()
        do while ((j_index < j_size))
            j_property = JR_toString(j_propertyVector%jm_get_1(j_index))
            call j_list%jm_clear_0()
            j_propertyNameValueVector => j_propertyTokenizer%jm_getTokensFromString_2(j_property, j_list)
            j_index2 = 0
            do while ((j_index2 < j_propertyNameValueVector%jm_size_0()))
                jtemp12 = j_index2
                j_index2 = j_index2 + 1
                j_propertyName = JR_toString(j_propertyNameValueVector%jm_get_1(jtemp12))
                if ((j_propertyNameValueVector%jm_size_0() > 1)) then
                    jtemp14 = j_index2
                    j_index2 = j_index2 + 1
                    j_propertyValue = JR_toString(j_propertyNameValueVector%jm_get_1(jtemp14))
                    associate (jstatic_N72825 => LogConfigTypes_jstatic_LOGGING())
                    jtemp15 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N72825%jm_contains_1(jtemp15%f_HTTPREQUEST)) then
                        call this%f_logUtil%jm_putF_3((((JR_unescape('\nProperty Name: ') // j_propertyName) // JR_unescape('\nProperty Value: ')) // j_propertyValue), this, 'generatePackagePropertiesHashMap()')
                    end if
                    end associate
                    jdiscardRef => j_packagePropertiesHashMap%jm_put_2(j_propertyName, j_propertyValue)
                else
                    jtemp13 => StringUtil_jm_getInstance_0()
                    jdiscardRef => j_packagePropertiesHashMap%jm_put_2(j_propertyName, jtemp13%f_EMPTY_STRING)
                end if
            end do
        end do
        jresult => j_packagePropertiesHashMap
        return
  end function
end module NameSpaceRequestParam_m

