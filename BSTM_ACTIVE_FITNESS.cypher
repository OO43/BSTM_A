// =============================
// CREATE CUSTOMER NODES
// =============================
CREATE (:Customer {Customer_ID:'BAC01', First_Name:'AKE', Last_Name:'PIANO', Address:'12 CONCEPT ROAD', Phone_No:7770034756, Activity_Preference:'SWIMMING'});
CREATE (:Customer {Customer_ID:'BAC02', First_Name:'OFA', Last_Name:'OLOLADE', Address:'69 KULOSA ROAD', Phone_No:7779587438, Activity_Preference:'SAUNA'});
CREATE (:Customer {Customer_ID:'BAC03', First_Name:'DIVINE', Last_Name:'AZAMAN', Address:'01 HEIS CLOSE', Phone_No:7771084685, Activity_Preference:'FITNESS GYM'});
CREATE (:Customer {Customer_ID:'BAC04', First_Name:'ADAMMA', Last_Name:'BEKE', Address:'11 EZIOKWU WAY', Phone_No:7772534956, Activity_Preference:'FITNESS GYM'});
CREATE (:Customer {Customer_ID:'BAC05', First_Name:'KATE', Last_Name:'GRAHAM', Address:'7001 EGAN CLOSE', Phone_No:7779545950, Activity_Preference:'YOGA'});
CREATE (:Customer {Customer_ID:'BAC06', First_Name:'ASAKE', Last_Name:'RANTI', Address:'2 LUNGU DRIVE', Phone_No:7778492459, Activity_Preference:'FITNESS GYM'});
CREATE (:Customer {Customer_ID:'BAC07', First_Name:'JOLENE', Last_Name:'MARGARET', Address:'21 OUTLAW DRIVE', Phone_No:7775956666, Activity_Preference:'YOGA'});

// =============================
// CREATE STAFF NODES
// =============================
CREATE (:Staff {Staff_ID:'BAS01', First_Name:'JAMES', Last_Name:'BARNSLEY', Role:'SENIOR MANAGER', Qualification:'MASTERS DEGREE', Salary:70000});
CREATE (:Staff {Staff_ID:'BAS02', First_Name:'DAVE', Last_Name:'MATER', Role:'SENIOR ADMINISTRATIVE ANALYST', Qualification:'MASTERS DEGREE', Salary:45000});
CREATE (:Staff {Staff_ID:'BAS03', First_Name:'ELIZABETH', Last_Name:'YAYO', Role:'STOCKER', Qualification:'A LEVEL', Salary:20000});
CREATE (:Staff {Staff_ID:'BAS04', First_Name:'DAVID', Last_Name:'REED', Role:'OFFICE ADMINISTRATOR', Qualification:'BACHELORS DEGREE', Salary:20000});
CREATE (:Staff {Staff_ID:'BAS05', First_Name:'ANITA', Last_Name:'BAKER', Role:'DEPUTY MANAGER', Qualification:'MASTERS DEGREE', Salary:60000});
CREATE (:Staff {Staff_ID:'BAS06', First_Name:'JUSTIN', Last_Name:'SAXE', Role:'MANAGER', Qualification:'BACHELORS DEGREE', Salary:50000});
CREATE (:Staff {Staff_ID:'BAS07', First_Name:'WILLY', Last_Name:'WONKA', Role:'PERSONAL TRAINER', Qualification:'BACHELORS DEGREE', Salary:20000});
CREATE (:Staff {Staff_ID:'BAS08', First_Name:'TAYLOR', Last_Name:'SMITH', Role:'DESIGN ENGINEER', Qualification:'BACHELORS DEGREE', Salary:45000});
CREATE (:Staff {Staff_ID:'BAS09', First_Name:'RUTH', Last_Name:'THIERRY', Role:'PRODUCTION ANALYST', Qualification:'MASTERS DEGREE', Salary:45000});
CREATE (:Staff {Staff_ID:'BAS10', First_Name:'DIANE', Last_Name:'PATRICK', Role:'OFFICE ASSISTANT', Qualification:'A LEVEL', Salary:20000});

// =============================
// CREATE BRANCH NODES
// =============================
CREATE (:Branch {Branch_ID:'BSTM001', Branch_Name:'HEIS CENTRE', Branch_Location:'LONDON', Postcode:'W2 1BT'});
CREATE (:Branch {Branch_ID:'BSTM150', Branch_Name:'NPNG COMPLEX', Branch_Location:'OXFORD', Postcode:'OX1 1LT'});
CREATE (:Branch {Branch_ID:'BSTM120', Branch_Name:'MOORGAINS', Branch_Location:'DERBY', Postcode:'DE24 9HY'});
CREATE (:Branch {Branch_ID:'BSTM100', Branch_Name:'LUNGU CLUB', Branch_Location:'COVENTRY', Postcode:'CV13 OLP'});
CREATE (:Branch {Branch_ID:'BSTM052', Branch_Name:'FITNFINE', Branch_Location:'LEICESTER', Postcode:'LE1 3AP'});

// =============================
// CREATE VENDOR NODES
// =============================
CREATE (:Vendor {Vendor_ID:'BAV01', Service_Rendered:'SECURITY AND PROTECTION', Contract_Length:'5 YEARS', Payment_Period:'TERMLY'});
CREATE (:Vendor {Vendor_ID:'BAV02', Service_Rendered:'AUDIT & ASSURANCE', Contract_Length:'8 YEARS', Payment_Period:'YEARLY'});
CREATE (:Vendor {Vendor_ID:'BAV03', Service_Rendered:'CATERING', Contract_Length:'2 YEARS', Payment_Period:'MONTHLY'});
CREATE (:Vendor {Vendor_ID:'BAV04', Service_Rendered:'CLEANING & SANITATION', Contract_Length:'3 YEARS', Payment_Period:'MONTHLY'});
CREATE (:Vendor {Vendor_ID:'BAV05', Service_Rendered:'INSURANCE', Contract_Length:'3 YEARS', Payment_Period:'YEARLY'});

// =============================
// CREATE MANAGER NODES + RELATIONSHIPS TO STAFF
// =============================
CREATE (m1:Manager {Manager_ID:'MG01', Full_Name:'JAMES BARNSLEY', Department:'RESEARCH AND DEVELOPMENT', Branch_Location:'LONDON'})-[:MANAGES]->(:Staff {Staff_ID:'BAS01'});
CREATE (m2:Manager {Manager_ID:'MG02', Full_Name:'ANITA BAKER', Department:'FINANCE', Branch_Location:'OXFORD'})-[:MANAGES]->(:Staff {Staff_ID:'BAS06'});
CREATE (m3:Manager {Manager_ID:'MG03', Full_Name:'JUSTIN SAXE', Department:'HUMAN RESOURCES', Branch_Location:'COVENTRY'})-[:MANAGES]->(:Staff {Staff_ID:'BAS07'});

// =============================
// CREATE MEMBERSHIP NODES + RELATIONSHIPS TO CUSTOMERS
// =============================
CREATE (m:Membership {MembershipCard_ID:1106, Membership_Type:'SILVER', Subscription_Length:'3 MONTHS'})-[:OWNED_BY]->(:Customer {Customer_ID:'BAC04'});
CREATE (m:Membership {MembershipCard_ID:1101, Membership_Type:'PLATINUM', Subscription_Length:'12 MONTHS'})-[:OWNED_BY]->(:Customer {Customer_ID:'BAC03'});
CREATE (m:Membership {MembershipCard_ID:1103, Membership_Type:'BRONZE', Subscription_Length:'1 MONTH'})-[:OWNED_BY]->(:Customer {Customer_ID:'BAC02'});
CREATE (m:Membership {MembershipCard_ID:1107, Membership_Type:'GOLD', Subscription_Length:'6 MONTHS'})-[:OWNED_BY]->(:Customer {Customer_ID:'BAC06'});
CREATE (m:Membership {MembershipCard_ID:1104, Membership_Type:'SILVER', Subscription_Length:'3 MONTHS'})-[:OWNED_BY]->(:Customer {Customer_ID:'BAC07'});

// =============================
// CREATE PAYMENT NODES + RELATIONSHIPS TO CUSTOMERS
// =============================
CREATE (p:Payment {Transaction_ID:'PT01', Payment_Method:'VISA', Amount_Paid:100.00, Payment_Date:date('2024-12-01')})-[:PAID_BY]->(:Customer {Customer_ID:'BAC04'});
CREATE (p:Payment {Transaction_ID:'PT22', Payment_Method:'MASTERCARD', Amount_Paid:200.00, Payment_Date:date('2024-07-10')})-[:PAID_BY]->(:Customer {Customer_ID:'BAC03'});
CREATE (p:Payment {Transaction_ID:'PT56', Payment_Method:'CASH', Amount_Paid:50.00, Payment_Date:date('2024-09-20')})-[:PAID_BY]->(:Customer {Customer_ID:'BAC02'});
CREATE (p:Payment {Transaction_ID:'PT07', Payment_Method:'CHEQUE', Amount_Paid:150.00, Payment_Date:date('2024-08-08')})-[:PAID_BY]->(:Customer {Customer_ID:'BAC06'});
CREATE (p:Payment {Transaction_ID:'PT50', Payment_Method:'CASH', Amount_Paid:100.00, Payment_Date:date('2024-12-13')})-[:PAID_BY]->(:Customer {Customer_ID:'BAC07'});

// =============================
// CREATE FACILITY NODES
// =============================
CREATE (:Facility {Facility_ID:'FC01', Facility_Type:'FITNESS GYM', Capacity:40, Maintenance_Schedule:'MONTHLY'});
CREATE (:Facility {Facility_ID:'FC02', Facility_Type:'YOGA STUDIO', Capacity:30, Maintenance_Schedule:'BIANUALLY'});
CREATE (:Facility {Facility_ID:'FC03', Facility_Type:'SWIMMING POOL', Capacity:100, Maintenance_Schedule:'WEEKLY'});
CREATE (:Facility {Facility_ID:'FC04', Facility_Type:'SOFT PLAY', Capacity:20, Maintenance_Schedule:'MONTHLY'});
CREATE (:Facility {Facility_ID:'FC05', Facility_Type:'SAUNA', Capacity:5, Maintenance_Schedule:'WEEKLY'});
