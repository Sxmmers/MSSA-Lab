int myInterger = 2;
long myLong = 3;

float myFloat = 4.023456789f; // 6 digits of precision
double myDouble = 4.0234567891234567; // 15 digits of precision
decimal myDecimal = 4.02023456789123456702345678912345670234567891234567m; // 28 digits of precision

Console.WriteLine(myDecimal);

bool isDayTime = false;

Console.WriteLine(isDayTime);

char myLetter = 'C';
string myName = "Sxmmers";
Console.WriteLine(myName);
Console.WriteLine(myName.Substring(0, 6));


Console.WriteLine(myLong / 2);
// ImplicitConversion
int Num = 2;
long bigNum = Num;
long bigNum2 = 31;
decimal Num2 = bigNum2;

Console.WriteLine(bigNum);
Console.WriteLine(bigNum2/2);
Console.WriteLine(Num2/2);
//Explicit converstions
double bigNum3 = 100.03252;
int num3 = (int)bigNum3;

Console.WriteLine(bigNum3);
Console.WriteLine(num3);

//Type converstion
string myDoubleString = myDouble.ToString();

string myNumber1 = "2";
string myNumber2 = "4";
double myNumber3 = Double.Parse(myNumber1);
double myNumber4 = Double.Parse(myNumber2);
double myNumber5 = Double.TryParse();
Console.WriteLine(myNumber3  + myNumber4);




Console.Read();


