

# 一、运算符重载

#### 注意：运算符可以重载多次

例如：1）+ 重载年龄求和  2）年龄+10

![image-20250917105713899](assets/image-20250917105713899.png) 

## 4.=赋值运算符重载 

```c++
C++会对每个类默认重载赋值运算符，默认的逻辑是成员变量逐个赋值  对象赋值的时候自动调用
```

#### 示例

默认重载赋值运算符（浅拷贝）

```c++
Stu & operator=(const Stu &y)
//if (this == &other) return *this; // 自我赋值检测 避免在对象自身赋值时进行不必要的操作
//返回 *this：允许链式赋值（例如 a = b = c）
```

![image-20250917104415536](assets/image-20250917104415536.png) 

  ![image-20250917104812480](assets/image-20250917104812480.png) 

 

 

#### 示例

自定义赋值运算符重载函数 默认的赋值运算符重载函数也可以使用

![image-20250917105529507](assets/image-20250917105529507.png) 



​     



## 5.总结

```c++
1）自己重载了 系统的赋值运算符重载是否还在？ 在
系统的还在 因为我们重载的赋值运算符的参数和c++默认生成的不一样，所以不会覆盖掉默认赋值运算符的重载
2）要求会写在写出来一个系统默认的例子，写个和系统一样的
Person& operator = (const Person& other )
{
    if (this == &other) 
        return *this;
	this->age = other.age; 
	return *this;//返回当前对象本身  
}
3）默认赋值运算符是算浅拷贝  没有特殊需求 是不用覆盖系统默认的
```



## 6.==笔试题考点==

写出类 Empty中，默认存在的函数，要函数的声明？

答：

class Empty

{

};

```c++
class Empty
{
	//默认构造函数
	Empty();

    	//默认拷贝构造
	Empty(const Empty& o);

    //默认析构函数
	~Empty();
    
	//= 默认赋值运算符重载函数
    Empty& operator= (const Empty& o);
    
	//&取地址运算符重载
	Empty* operator& ();
};
```

```c
C++类中默认存在的函数
1）默认构造函数（无参）
2）默认拷贝构造函数
3）析构函数
4）默认=重载 
5）默认&重载 //  有争议 这是一个有争议的运算符重载。说它存在因为每个对象都能取地址；说它不存在没人会去重载取地址运算符。面试的时候就说它&是默认存在，知道就比不知道好
```

### 参考：实例：&运算符--了解  看看

```c++
#include <iostream>
using namespace std;
class Person
{
public:
int _age;
};
Person(int age):_age(age)
{
}
int* operator & ()
{
return &this->_age;
}

int main()
{
Person per1(14);
int *p = &per1;
cout << p << endl;
return 0;
}
```



2)有如下程序：

```c++
#include<iostream>
using namespace std;
class MyClass
{
public:
    MyClass(int i=0)//有参构造
    {
        cout<<1;
    }//
    MyClass(const MyClass&x)//拷贝构造
    {
        cout<<2;
    }//

    MyClass * operator=(const MyClass&x)
    {
        cout<<3;
        return this;
    }

    ~MyClass()
    {
        cout<<4;
    }
};

int main()
{
    MyClass objl(1),obj2(2),obj3(objl);
    return 0;
}

//执行这个程序的输出结果是(A)。
A)112444
B)11114444
C)121444
D)11314444
```

3）下面程序的输出结果为：

```c++
#include<iostream>
using namespace std;
class Person
{
public:
    Person(int i = 0)//有参构造
    {
        cout<<i;//1 2
    }
    Person(const Person& x)//拷贝构造
    {
        cout<<2;
    }
    Person &operator =(const Person& x)//赋值运算符重载
    {
        cout<<3; //
        return *this;
    }
    ~Person()//
    {
        cout<<4;
    }
};
int main(int argc ,char* argv[])
{
    Person obj1(1),obj2(2);//12
    Person obj3 = obj1;//2
    obj1 = obj2;//3
}//  1223444(8)   
```





两个操作数运算--二元运算符

## 7.一元运算符重载（一个操作数）

```c++
(1)运算符++ --
(2)++a(前置)      a++(后置)   
(3)
前置格式：返回值 operator++(类型 &)  //例如：友元函数:Test & operator++(Test &other);
    
后置格式：返回值 operator++(类型 &,int)//int整型起到占位作用  例如： 成员函数:Test operator++(int n);
```



### 7.1 重载前置++ 

##### 示例

###### 友元函数重载

```c
   int x=10;
   int y=++x;
    cout<<"x:"<<x<<endl;//11
    cout<<"y:"<<y<<endl;//11

    ++(++x);
    cout<<"x:"<<x<<endl;//12
```

```c
Test t(10,20);
Test tmp=++t;
t.show();//11 21
tmp.show();//11 21

Test t(10,20);
++++t
t.show();//12 22     
```





```C++
friend Test & operator++(Test &y)
```

![image-20250917115151232](assets/image-20250917115151232.png)  

   



#####  成员函数重载

![image-20250917115341271](assets/image-20250917115341271.png)     

 

 



#### 练习：

有一个Time1类 

成员变量 ：hour minute second
构造函数:

   有参构造: 初始化 对象 

显示函数:

​	显示时间

main：

创建Time 对象   显示时间下一秒

Time1 t(13,19,23);

Time1 tmp = ++t;//

tmp.show();//13:19:24



```c++
#include <iostream>
#include<iomanip>//注意 需要添加头文件 setfill  setw
using namespace std;

class Time
{
public:
    Time(int h,int m,int s):hour(h),minute(m),second(s){}
    void show()
    {
        cout<<setfill('0')<<setw(2)<<hour<<":";
        cout<<setfill('0')<<setw(2)<<minute<<":";
        cout<<setfill('0')<<setw(2)<<second<<endl;
    }
   friend Time & operator++(Time &other);
private:
    int hour,minute,second;
};

Time & operator++(Time &other)
{
    if(++other.second>=60)
    {
        other.second = 0;
        if(++other.minute>=60)
        {
            other.minute = 0;
            if(++other.hour>=24)
            {
                other.hour = 0;
            }
        }
    }

    return other;
}

int main()
{
    Time t(23,57,59);
    Time tmp = ++t;
    tmp.show();
    t.show();
    return 0;
}
```

 



### 7.2 重载后置++

```c
Test T(10,20);
Test tmp=t++;
t.show();
tmp.show();
```







####   示例

```c++
friend Test operator++(Test &y,int n)
```

![image-20250917143759860](assets/image-20250917143759860.png)   

#### 练习：

使用成员函数重载后置++ 运算符



 ![image-20250917144717535](assets/image-20250917144717535.png)  

  



### 提神笔试题

### 笔试题



1)
下列关于运算符重载的描述中，正确的是(A)。

```c++
A)运算符重载为成员函数时，若参数表中无参数，重载的是一元运算符 
B)一元运算符只能作为成员函数重载 
C)二元运算符重载为非成员函数时，参数表中有一个参数
D)c++中可以重载所有的运算符 
```





5)下面代码执行后输出结果为（     ）(美团)

```c++
#include <iostream>
using namespace std;
class Model
{
private:
    int val;
public:
    Model(int n = 0):val(n) 
    {}
    Model(const Model &obj)
    { val =  2*obj.val; } 

    Model &operator=(const Model &obj)
    {  val =  4*obj.val;//
        return *this;
    }
    void print()
    {
        cout << val << endl;
    }
};
int main( )
{  
   //obj1.val:10  obj2.val:20  obj3.val:0
    Model obj1(10), obj2 = obj1, obj3;
    obj3 = obj1;//obj3.val:40
    obj2.print();
    obj3.print();
    return 0;
}
A)40  20    B) 10  20     C) 20   10     D)  20    40  //D
     
```

忠告：不要为了重载运算符而重载运算符，重载运算符只是为了代码看起来更加简洁



#### 练习

C语言在处理前置和后置时的方式不同

```c++
int a=10;
printf("%d%d%d",a,a++,++a)//从右向左编译 从左向右运行  编译:从右向左入栈  运行:逐个出栈打印
    
//前置++ 入变量本身    将变量本身入栈  变量++ 
//后置++ 入变量的值    将变量++前的值入栈  变量++  
//变量   将变量本身入栈    
```

![image-20250208140000481](Day7.assets/image-20250208140000481.png) 



   





## 8.输入输出运算符重载<< >> --了解



```c++
(1)注意：只能用于友元函数重载
(2)istream ostream 是c++ 的类 cin是istream类对象 cout是ostream类对象  cin>>a
(3)
运算符<<由ostream重载为插入操作 用于输出基本数据类型
运算符>>由istream重载为提取操作 用于输入基本数据类型
```



```c++
<< >>不能用成员函数重载原因：
如果自定义成员函数（operator<<()）作为运算符重载函数：
例如:cout<<a    
//调用运算符重载函数形式：cout.operator<<()  
//自定义的运算符重载函数operator<<()应该是cout的成员函数 所以应该在cout的所属类内定义运算符重载函数
//而cout的类型是ostream 是c++定义的类 我们不能修改这个类 因此就不能定义该类的成员函数operator<<(Stu &)   
```

###  示例：   

```c++
#include<iostream>
using namespace std;
class Time
{
    public:
        friend istream &  operator>>(istream &in, Time &y);
        void show();
    private:
        int hour,minute,second;      
};

void Time::show()
{
    cout<<hour<<":"<<minute<<":"<<second<<endl;
}

//istream 是已经声明好的  istream cin 
istream & operator>>(istream &x, Time &y)//
{
    x>>y.hour>>y.minute>>y.second;
    return x;
}
int main()
{
    Time a,b;
    cin>>a>>b;//cin.operator(a)
    a.show();

}// 
```

### 练习：友元函数重载>>实现学生信息输入 

```c++
#include<iostream>
#include<string>
using namespace std;

class Stu 
{
	public:
		void show();
		friend istream & operator>>(istream &in,Stu &y);
private:
	string name;
	int age;
	bool gender;
	int ID;
	};
};
```

 



### 示例： <<重载 

```c++
 #include<iostream>
using namespace std;
class Time
{
public:
     //声明友元函数
    friend istream &  operator>>(istream &in, Time &y);
    friend ostream &operator<<(ostream &out, Time &y);
private:
    int hour,minute,second;           
};

//istream 是已经声明好的  istream cin 
istream & operator>>(istream &in, Time &y)
{
    in>>y.hour>>y.minute>>y.second;
    return in;
}

//重载运算符 <<
//ostream 声明好的   ostream cout
ostream & operator<<(ostream &out, Time &y)
{
    out<<y.hour<<":"<<y.minute<<":"<<y.second;
    return out;
}
int main()
{
    Time a,b,c,d;
    cin>>a;
    cout<<a;
}
```



## 总结

### 1.全局函数、类成员函数方法实现运算符重载步骤

```c++
1）要承认操作符重载是一个函数，写出函数名称  operator运算符
2）根据操作数，写出函数参数
3）根据功能，完善函数返回值(看函数是返回引用 还是指针 元素)
```

### 2.友元函数和成员函数选择方法--了解

```c++
(1) 当无法修改左操作数的类时，使用全局函数进行重载  cin>>   cout<<  cin.operator()
	//（istream ostream）用友元函数 重载 << >>操作符
(2)  只能通过成员函数进行重载--了解
    = 赋值运算符
    [] 下标运算符
    () 函数调用运算符
    -> 访问成员
```

数组对[]的重载---课后了解

```c++
#include <iostream>
using namespace std;

class Person
{
public:
    int length;
    int *p;
public:
    Person(int length):length(length){
        p = new int[length];
        for(int i = 0 ; i < length ;i++)
            p[i] = i;
    }
    int operator[](int index)
    {
        if(index == 0)
        {
            cout<<"error"<<endl;
            return -1;
        }
        return p[index];
    }
    ~Person()
    {
        if(NULL != p)
            delete[] p;
    }
};
int main()
{
    Person p(5);
    cout<<p.operator [](2)<<endl;//
    cout<<p[2]<<endl;    
}
```

### 9.==不能重载的运算符==---==重点

```c++
. 成员访问运算符
.* 成员指针访问运算符    
::作用域运算符
sizeof() 长度运算符
?:  条件运算符
```



## 10.成员指针运算符--了解

成员指针指向一类成员

指针指向成员变量

```c++
成员变量指针的定义和初始化类型 类名::*指针变量名 = &类名::成员变量
成员变量指针的使用
	对象.*成员指针变量名;  //
	对象指针->*成员变量;  //注:->*间接成员指针操作符
```



```c++
#include <iostream>
using namespace std;

class Person
{
public:
    int age;
    int id;
    int num;
public:
    Person(int age,int id):age(age),id(id){}
    void show()
    {
        cout<<"age:"<<age<<endl;
        cout<<"id:"<<id<<endl;
    }
};

int main()
{  
    //int  a,b
    //int *  p;
    //p=&a
    //p=&b
      //1.指针指向变量
    int Person::*   p = &Person::    age;//p指向Person类的成员age   p = &Person::id;//p指向Person类成员id 改变指针
  
    
    Person obj(10,1002);

    //2.对变量进行赋值
    obj.age=20;//直接访问
    obj.*p = 20;//间接访问   .*成员指针访问运算符 
    obj.show();//
    
    p=&Person::id;//p指向Person的id（id  age类型相同）
    obj.*p=1008;//间接访问  *p 得到是id
    obj.show();//
   }

//这种用法允许你在运行时动态地选择要访问或修改的成员变量，这在某些情况下非常有用，例如在设计状态机或者根据条件来访问不同的成员变量时。
```

### 应用举例--课后了解

```c++
#include <iostream>
using namespace std;
class Person {
public:
    int age;
    int id;
    Person(int age, int id) : age(age), id(id) {}
    
    void show() {
        cout << "age: " << age << ", id: " << id << endl;
    }
};

// 更新成员变量的通用函数
void updateMember(Person& p, int Person::*memberPtr, int value)
{
    p.*memberPtr = value;
}

int main()
{
    Person obj(25, 1001);
    
    // 使用同一个指针指向不同成员
    int Person::*memberPtr;
    // 更新年龄
    memberPtr = &Person::age;
    
    updateMember(obj, memberPtr, 30);
    
    obj.show();

    // 更新ID
    memberPtr = &Person::id;
    updateMember(obj, memberPtr, 2002);
    obj.show();

    return 0;
}

解析：
updateMember 函数接受一个成员变量指针作为参数，允许你在调用时决定要更新哪个成员,无需修改函数逻辑：
无论你是想更新 age 还是 id，都可以使用同一个 updateMember 函数，保持代码的通用性和可维护性。
这种方式让你可以在不改动 updateMember 函数内部逻辑的情况下，灵活地操作不同的成员变量。
```



### 笔试题：

```c++
下列运算符中，在c++语言中不能重载的是(C)。

A)*

B)>=

C)：：

D)/
```









# 二、==静态成员变量及静态成员函数==重点

```c++
c中static 
    局部变量:静态局部变量 存储全局区  生命周期同全局变量(程序结束 消亡) 作用域没变 只初始化一次
    全局变量:静态全局变量 变量本文件生效 其他文件extern声明也用不了
    函数:同静态全局变量 本文件生效
      static在C语言中的用法在C++中依然成立   
c++中 拓展       
        static 修饰成员变量：静态成员变量
        static 修饰成员函数：静态成员函数
```



## 1、概念：

```c++
1.static可以声明一个类的成员变量 这个成员变量叫静态成员变量
   
    1）必须类外初始化
    2）静态成员变量属于整个类 为所有对象共享
    3）存储在全局数据区(静态区)
    4）如果分文件 静态成员变量的初始化必须放到源文件中
```

#### 示例：类外初始化

```c++
格式：
变量类型 类名::变量名=值  //注意：不需要加static
```

 

```c++
class Test
{
	public:
	void setA(int x)  { a = x};
	void printA(){}
	private:
	 static int a;
	 int b;
};//t t1 t2
```

​    

#### 示例

![image-20250917155227062](assets/image-20250917155227062.png) 

 

 属于整个类

 图解

![image-20250917155553107](assets/image-20250917155553107.png) 

 ![image-20250627145052753](Day7.assets/image-20250627145052753.png) 

  

### 总结：

```c++
 1.静态成员变量必须初始化 而且只能在类外全局处进行初始化（如果分文件 则放到源文件中初始化 否则引发错误 ）
 2.静态成员变量属于整个类 所有类对象共用  而不属于某个类对象
```





## 2、静态成员变量访问

### （1）普通成员函数可以访问   类对象.静态成员变量也可以访问

![image-20250917160204404](assets/image-20250917160204404.png) 

### （2）类名::访问(注意：静态数据成员受访问权限影响)

##### 	示例：  

![image-20250917160417519](assets/image-20250917160417519.png)  

​    



### （3）通过静态成员函数访问

```c++
static 声明的成员函数是静态成员函数（定义的时候 不需要加） 例如：static void display()
```

```c++
a、静态成员函数属于整个类
```

#### 静态成员函数有两种调用方法

###### 1)对象.静态成员函数

###### 2）类名::静态成员函数 

![image-20250917160944796](assets/image-20250917160944796.png)     

####  静态成员函数特点

```c++
没有this指针 所以静态成员函数只能访问静态成员变量
```

##### 示例

   访问非静态成员？ 

  ![image-20250917162728841](assets/image-20250917162728841.png) 

 



## 3、应用

#### 练习

统计当前存在多少Student对象

提示:

```
class Stu 
{
	Stu()
	{
		//计数
		num++;
	}
	
	static getNum(){return num;}
	private:
		static int num;
};

//类外初始化num

int main()
{
	Stu s1;
	Stu s2;
	Stu s3;
}
```



![image-20250208154034000](Day7.assets/image-20250208154034000.png) 



### 总结：

```c++
• 静态成员函数数冠以关键字static
• 静态成员函数，没有this指针
• 在类外调用静态成员函数用 “类名 :: ”作限定词，或通过对象调用
```



## 4.笔试题

1)

```c++
面对静态数据成员的描述中，正确的是 
A.静态数据成员可以在类体内进行初始化 //必须类外初始化 
B 静态数据成员不可以被类的对象调用 //可以
C 静态数据成员不受private控制符的作用 //受空 
D 静态数据成员可以直接用类名调用      
    
正确：D
```

2)

```c++
int fl();//没有
static int f2();//没有
class MA
{
public：
	int f3();//有
	static int f4();//没有
在所描述的函数中，具有隐含的this指针的是(C)。
A)fl
B)f2
C)f3
D)f4     
    
```



