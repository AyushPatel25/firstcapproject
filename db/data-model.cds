namespace employee.model.db;

using { 
    cuid, 
    managed,
    sap.common.Countries, 
} from '@sap/cds/common';

type CommonFields {
    firstName: String(40);
    lastName: String(40);
    address: String(300);
    mobile: String(13);
    email: String(50);
}

entity Employees : CommonFields, cuid, managed{
    //key employeeID: UUID;
    // firstName: String(40);
    // lastName: String(40);
    // address: String(300);
    // mobile: String(13);
    salary: Decimal(10,2);
    // email: String(50);
    designation: String(50);
    country: Association to Countries;
    //familyMembers: Association to many FamilyMembers on familyMembers.employee = $self; //$self means refering to Employees property
    familyMembers: Composition of many FamilyMembers on familyMembers.employee = $self;
}

entity FamilyMembers  : CommonFields, cuid, managed{
    //key familyMemID : UUID;
    relationShip : String;
    employee: Association to Employees; //Managed Association 
    // Association to one Employees;
    //employeeID: String;//Unmanaged Association
    //employeeDet: Association to Employees on employeeDet.ID = employeeID; //Unmanged Association
}
