# 一、类的内存空间



```c++
1)
#include<iostream>
using namespace std;

class c1
{
    
};
int main()
{
    cout<<sizeof(c1)<<endl;//1字节  c++规定 空类预留1个字节
}


2)
#include<iostream>
using namespace std;

class c1
{
public:
    int i;
    int j;
    int k;
};
int main()
{
    cout<<sizeof(c1)<<endl;//12  c++遵循内存对齐
}


3)
#include<iostream>
using namespace std;

class c1
{
public:
    int i;
    int j;
    int k;
    static int m;
};
int main()
{
    cout<<sizeof(c1)<<endl;//12  静态成员变量不占用对象内存空间  注意：c中结构体不能封装静态成员变量
}

4)
#include<iostream>
using namespace std;

class Circle
{
public:
    int i;
    int j;
    int k;
    int getI()
    {
        return i;
    }
};
int main()
{
    cout<<sizeof(Circle)<<endl;//12  成员函数不占用对象内存空间
}
```



### 注意：c中结构体不允许含有静态数据成员

### 总结：

```c++
1.空类，所占空间大小为 1（预留空间）
2.C++类对象中的成员变量和成员函数是分开存储的 C语言中的内存四区模型仍然有效
成员变量：
    普通成员变量：存储于对象中，与struct变量有相同的内存布局和字节对齐方式
    静态成员变量：存储于数据区中
成员函数：存储于代码段中。 
```

####  示例

#### ![image-20240521143919486](assets/image-20240521143919486.png) 





![image-20240521131515317](assets/image-20240521131515317.png)  

```c++
这样做会大大节约存储空间。C++编译系统正是这样做的，因此每个对象所占用的存储空间只是该对象的数据部分所占用的存储空间，而不包括函数代码所占用的存储空间
一个对象所占的空间大小只取决于该对象中数据成员所占的空间，而与成员函数无关
```

 

# 二、==this指针==







![image-20250306144809561](assets/image-20250306144809561.png)  















## 1.概念

什么是this指针?

```c++
每个对象的成员函数都有this指针 用来接收当前对象的地址(静态成员函数没有this指针 后边讲)
1)是一个指针,指向对象本身;
2)this只能在类的内部使用
```

## 2.应用示例

### 2.1 基本使用理解

#### 示例

this 指当前对象 

  ![image-20250915102758881](assets/image-20250915102758881.png) 

![image-20250915103130178](assets/image-20250915103130178.png) 



   

### 2.2 this可以省略

#### 示例：

 

### 2.3 this 不能省略

成员变量与初始值同名

![image-20250915103932953](assets/image-20250915103932953.png) 

  

 



## 3.this面试问题

```C++
(1)this指针
    this指针本质上就是函数的形参， this指针是一个隐藏的参数
    C++编译器给每个“非静态的成员函数“增加了一个隐藏的指针参数，让该指针指向当前对象(函数运行时调用该函数的对象)，编译器调用时自动传递，不需要用户传递

(2)this指针可以为空吗??
    可以
```

```C
//请问下面程序有问题吗？如果有请改正
#include <iostream>
#include <string>
using namespace std;
class Person
{
private:
    string name;
    int age;
public:
    Person(string n, int a):name(n),age(a)
    {
    }
    void show(Person *this)  //this = p
    {
        //类成员变量占用类对象空间 访问成员变量需要类对象合法 NULL是地址为0 不可以访问
        cout << "name:" << this->name << " age:" << this->age << endl;//this->name 等价p->name-->NULL->name
      
    }
    void fun()
    {
        cout << "fun()!!!!!" << endl;
    }
};
int main(int argc, const char *argv[])
{
    Person *p = NULL;//p指向NULL

    (*p).fun();//fun()!!!!!  fun()成员函数 在代码段  可以访问
    
    (*p).show(p);//段错误 函数中 对空对象访问成员错误
    return 0;
}

```



# 三、构造函数分类

### 思考：下面代码输出几次 “student”

```c++
class Student
{
public:
  	Student()
	{
		cout<<"student"<<endl;
	}
private:
	string m_name;
};
int main()
{
	Student stu1;//student
	Student stu2 = stu1;//调用拷贝构造
	Student stu3(stu1);//调用拷贝构造
}

```

总结

```c++
自定义构造:有参构造/无参构造/拷贝构造

默认构造  --自动生成
    默认无参构造  
    默认拷贝构造

```



​        

## 1.拷贝构造 (复制构造)



### 1.1声明拷贝构造    

```c++
 格式： 类名(const 类名 &对象名) 例如:Test(const Test &x)
  //形参是自身类型的常引用
 // 注意：   拷贝构造函数的形参是唯一的
```



### 1.2   ==调用时机==

同类型的对象之间可以整体赋值，这种赋值与对象的成员的访问权限无关

```c++
用已存在类的类型对象创建新对象（对象的拷贝）时由编译器自动调用
```



#### 1.2.1第一种时机:

```c++
构造一个类对象时 用同类对象去初始化 这时会调用拷贝构造
//c++变量初始化方式  int a(b)
//注意：赋值不会调用拷贝构造
```

#####   示例： 

#####       ![image-20250915111822510](assets/image-20250915111822510.png) 

 

  

##### 练习：

编写三角形类 有计算面积 显示面积功能 
要求：有参构造函数及拷贝构造函数

底*高/2
Triangle 

测试：main中实例化两个三角形对象  使用第一个对象初始化另一个对象 调用拷贝构造





![image-20250320103518892](Day5.assets/image-20250320103518892.png) 



 





#### 1.2.2 第二种时机：

```c++
函数调用传参时 实参与形参是同类对象 //调用拷贝构造函数
                                // 引用类型作为参数可以避免拷贝构造函数的调用
```

##### 示例 

形参为类对象 

![image-20250915112200863](assets/image-20250915112200863.png)    

 

##### 思考：形参是引用调用 是否调用拷贝构造？

![image-20250915112540697](assets/image-20250915112540697.png)    

 





#### 1.2.3 第三种时机：

```c++
返回类对象时 会创建一个新对象(临时对象) 触发拷贝 调拷贝构造 //当返回类型为类类型时，不会直接返回该类对象，创建一个副本类对象返回
如果对象生命周期大于函数，会创建一个新的对象，促发拷贝     //（static  new）
如果函数结束对象就被删除，不会创建新的临时对象，不会促发拷贝；
//C++ 的对象生命周期规则。函数内的对象会消亡，必须创建一个新对象返回给调用者。
```

##### 示例： 

返回静态对象

![image-20250915114803355](assets/image-20250915114803355.png) 

返回堆空间实例化对象

![image-20250915114753233](assets/image-20250915114753233.png) 

​    

  



###     1.3 默认构造

生成时机： 当类中没有定义构造函数时 编译器会默认提供一个无参构造 且函数体为空  



示例：

自定义拷贝构造 默认构造能否生成？

![image-20250915115330828](assets/image-20250915115330828.png) 

 

###    1.4  默认拷贝构造

生成时机：没有自定义拷贝构造 生成默认拷贝构造

```c
  1)在没有显式的定义拷贝构造函数时，系统会自动生成一个拷贝构造函数。
  2)如果显式的定义拷贝构造函数，那么默认拷贝构造函数和默认构造函数都没有了
  3)默认拷贝构造函数将对成员变量逐个进行拷贝。
  4）创建一个对象的时候，只会调用一个构造函数    
```

#####  示例

没有自定义拷贝构造 就会生成默认拷贝构造

  ![image-20250915141436118](assets/image-20250915141436118.png)   

##### 示例

自定义拷贝构造 默认拷贝构造不生成 默认构造不生成 

  ![image-20250915141651803](assets/image-20250915141651803.png)  



自定义有参构造 生成默认拷贝构造? 会生成 

#### 构造函数总结 

```c
  自定义： 
        无参构造（默认构造--没有参数）   实例化对象调用
        有参构造   实例化对象调用      
        拷贝构造   初始化同类对象调用
  默认生成:
        默认构造(没有参数 没有逻辑)--->没有自定义构造函数
        默认拷贝构造（简单成员赋值）---》没有自定义拷贝构造函数
```

​        





#### 练习-选择

```c++
1.有如下类的定义：
class MyClass
{
 	int value;
public:
	MyClass(int n):value(n){}
	int getValue() {return value;}
};

则类 MyClass的构造函数的个数是：（B）//有参构造 拷贝构造
A 1个       B 2个         C   3个       D    4个
```



 

 返回局部类对象 初始化主调函数的同类对象 是否会调用拷贝构造？？？ 

```c
//注意 编译器的返回值优化
//当函数返回时，编译器直接将返回值 放到接收变量 stu2 的位置，而不需要执行拷贝构造。这是一个优化技术，通常在返回局部变量时，编译器会自动进行。     
```

 

![image-20250915144542286](assets/image-20250915144542286.png) 

####  练习

构造函数 列表初始化  分文件

```c++
显示某一时间的下一秒
 16:39:45 -->16:39:46-->16:39:47....16:39:59->16:40:00 .....16:59:59
 -->17:00:00 

提示：
     
     
class Time1
{
    Time1(int hour,int minute,int second);//时间初始化
    void carry()//时间进位
    {
        if(++second>=60)
		{
       	 second = 0;
        if(++minute>=60)
        {
            minute = 0;
            if(++hour==24)
            {
                hour = 0;
            }
        }
	}
    }
    void show();//时间显示
  private:
    int hour,minute,second;
}

int main()
{
    Time t(xx,xx,xx);
    t.carry();
    t.show();
}

```









![image-20250625114308511](Day5.assets/image-20250625114308511.png) 





 



#### 思考问题1: 引用当做函数的参数否调用了拷贝构造？



#### 思考问题2: 引用当做函数的返回值是否调用了拷贝构造？

```C
#include <iostream>
using namespace  std;
class Student
{
public:
    //有参构造
    Student(string name):m_name(name)
    {
        cout<<"有参构造"<<endl;
    }
    //拷贝构造
    Student(const Student& other)
    {

        cout<<"拷贝构造函数"<<endl;
        this->m_name = other.m_name;
    }
    void show(){   cout<<m_name<<endl; }

     string m_name;
private:
    int age;
};

Student& fun()
{

    Student* p = new Student("xm");
    return  *p;//返回堆空间对象本身  返回变量本身
}

int main()
{

    fun();//不调用 拷贝构造

  // Student& temp = fun();//不调用拷贝构造  temp是别名 没创建新对象

  //  Student temp = fun();//调用拷贝构造   初始化同类对象
}
```





## 2.私有构造函数和私有拷贝构造函数-了解

### 2.1 私有构造函数

#### 示例

```
私有构造函数 不能在类的外部实例化对象
```

   

 

![image-20250915153419607](assets/image-20250915153419607.png) 

### 2.2 私有拷贝构造函数

#### 示例

```
私有拷贝构造函数  不能在类的外部复制对象
```

![image-20250915153641610](assets/image-20250915153641610.png)      

# 四、==深拷贝浅拷贝==

## 1.构造函数总结

```c++
1、构造函数是c++用于初始化对象的特殊函数
2、构造函数在对象创建时自动调用
3、构造函数与普通同样遵守重载规则
4、构造函数有时需要自定义
```

拷贝构造函数的作用，自动调用拷贝构造函数的几种情形

```c
三种情形下会调用拷贝构造函数，
(1)当用一个已有对象给另一个同类的对象进行初始化时 
(2)当一个函数的参数是一个类的对象时
(3)当一个函数的返回值是一个类的对象时
```



## 2.深拷贝浅拷贝 

### 2.1浅拷贝

```c++
含义：复制对象时 完成两个对象之间的简单赋值(值拷贝)
注意：如果类中没有显示声明一个拷贝构造 编译器会自动生成一个拷贝构造 这个拷贝构造就是浅拷贝
```

#### 示例  

 

### 2.2 深拷贝

```c++
深拷贝：拷贝时 分配资源（内存） 则需要自定义拷贝构造 此时是深拷贝  
深拷贝是指在复制一个对象时，指不仅复制对象的成员变量的值，还会为指针成员分配新的内存空间，并完整复制指针指向的实际内容。每个对象都拥有独立的内存空间。避免了资源共享和潜在的双重释放问题
```

##### 实例：

![image-20250915161604627](assets/image-20250915161604627.png) 

 



```c++
#include<iostream>
#include<cstring>
using namespace std;

class myString
{
	public:
		myString(const char* str)
		{
			//获取实参字符个数
			length = strlen(str)+1;

			//申请存储字符串堆空间
			ptr = new char[length];

			//存储字符串
			strcpy(ptr,str);
		}

		//自定义拷贝构造 不是简单值拷贝 
		//深拷贝
		myString(const myString &other)
		{
			//获取存储字符串空间个数
			this->length = other.length;

			//申请新堆空间
			this->ptr = new char[length];

			//拷贝字符串
			strcpy(ptr,other.ptr);

			cout<<"拷贝构造"<<endl;
		}

		void show()
		{
			cout<<ptr<<endl;
		}

		//释放堆空间
		void release()
		{
			delete []ptr;
		}
	private:
		char *ptr;//指向存储字符串的堆空间
		int length;//记录字符串长度 堆空间个数

};
int main()
{
	myString s1("are you ok?");
	s1.show();
 	myString s2 = s1;//调自定义拷贝构造
	s2.show();//are you ok?

	s1.release();
	s2.release();
}
```

  

​    

### 2.3 深拷贝与浅拷贝的区别

```c++
浅拷贝：只复制对象的基本数据成员，指针成员变量的值（即内存地址）被复制到新对象。结果是原对象和新对象共享指向同一内存区域的资源，可能导致资源冲突或双重释放问题。

深拷贝：不仅复制基本数据成员，每个对象都拥有自己的独立资源，从而避免了资源共享的问题。
```

#### 注意：

```c++
能用浅拷贝就不用深拷贝
系统默认的拷贝构造函数是: 浅拷贝
当类中有指针类型的成员时，才去考虑深拷贝和浅拷贝的问题。
```





 

# 五、构造函数调用顺序

## 1.先实例化 先构造 

   

  



 

## 2.有成员时  先成员后自己  

![image-20250915164107467](assets/image-20250915164107467.png)        





### 练习题

阅读程序，写出运行结果。

```c++
#include<iostream>
using namespace std; 

class A
        
{  public:
    A(int x=0):a(x){ }
    void getA(int A) { a = A; }
    void printA() {cout<<"a="<<a<<endl; }
private:
    int a;//
};

class B
        
{  public:
    B(int x=0, int y=0):aa(x) { b = y; }
    void getAB(int A, int outB) { aa.getA(A);  b=outB; }
    void printAB() 
    { 
        aa.printA();
        cout<<"b="<<b<<endl;  }
private:
    A aa;//
    int b;//
};

int main()
{  
    A objA;
    int m=5;
    objA.getA(m);
    cout<<"objA.a="<<m<<endl;
    cout<<"objB:\n";
    
    B objB;//
    objB.getAB(12,56);//
    objB.printAB();//
}
```



