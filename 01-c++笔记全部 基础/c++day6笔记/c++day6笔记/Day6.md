# 一、析构器

## 析构函数

~构造函数



## 1.概念

```c
特殊成员函数 用于清理对象在其生命周期内所分配的资源 完成善后处理
```



## 2.声明析构

```c++
(1)析构必须与类同名
(2)析构没有返回值
(3)前边+ ~   ~Test()
(4)析构函数没有形参  ---不可以重载  ~Test()
(5)析构函数调用机制 对象的生命周期结束时，析构函数会被自动调用  C++编译器自动调用
(6)类中一定有析构函数
```

### 示例：

​    ![image-20250916100306482](assets/image-20250916100306482.png) 







## 3、默认析构函数

```c++
默认析构函数：没有参数 没有逻辑
~Test()
{

}
```

 



## 4、析构函数的应用

### 示例：

![image-20250916102250672](assets/image-20250916102250672.png)   

  

  

### 练习

```c++
设计一个Book类  包含图书的书名，作者成员 其中：书名和作者用字符型指针 
        char* name;
        char* author;
​
1.构造函数为作者及书名指针开辟空间并将传入的 书名和作者拷贝到数组中
        Book(const char* name1,const char* author1)
        没有空间， 分配字符数组空间，strcpy();
​
        len = strlen(name1)
        name=new char[len]
        strcpy(name,name1)
​
        author同理
​
2.一个析构函数，删除书名和作者数组delete[] name delete []author;
3.成员函数print()输出数据 书名和作者 
​
main:
	Book b("西游记","吴承恩");
	b.print()
    
	strcpy strlen  包含头文件 cstring / string.h
```





```c++
#include <iostream>
#include<cstring>
using namespace std;

class Book
{
public:
    Book(const char *name1,const char *author1)
    {
        //获取字符串长度
        int len = strlen(name1)+1;
        
        //申请堆空间
        name = new char[len];
        
        //拷贝数据
        strcpy(name,name1);

        len = strlen(author1)+1;
        author = new char[len];
        strcpy(author,author1);
    }

    ~Book()
    {
        delete[]name;
        delete []author;
        name = NULL;
        author = NULL;
    }
    void print()
    {
        cout<<"书名:"<<name<<endl;
        cout<<"作者："<<author<<endl;
    }

  private:
    char *name;
    char *author;
};

int main()
{
    Book b("c语言","xxx");//const char*
    b.print();
    return 0;
}
```







# 二、匿名对象

无名对象

## 1.匿名对象理解

### 语法：

```c++
类型(构造函数的参数列表)
//注意：匿名对象的生命周期非常的短(临时的值)
匿名对象不是一个必要的语法，它能让我们的代码变的更加简洁。
```

### 示例：

###### 匿名对象生命周期 

行构造析构 

![image-20250916105919538](assets/image-20250916105919538.png) 



![image-20250916110450254](assets/image-20250916110450254.png)    



 



## 2.匿名对象应用

```c++
在赋值、初始化、传递参数时可以让代码变得更加简洁
```

 匿名对象初始化同类对象（少调用一次构造函数）

### 示例

​     

效率提高？调用几次构造？？

```c++
Person p1("ZHAO",1);//1次构造
Person p2("qian",2)//1次构造
Person p3("sun",3)//1次构造
Person arr[3] ={p1,p2,p3};//3次构造 |Person |Person |Person |

arr[0] = p1
arr[1] = p2
arr[2] = p3

总共：调用6次构造



Person arr[3]={Person("ZHAO",1),Person("qian",2),Person("sun",3)}

arr[0]=Person("ZHAO",1);
arr[1] = Person("qian",2);
arr[2] = Person("sun",3);

总结：调用3次构造
    效率高 代码简洁
```





### 思考题目

调用拷贝构造？？

```c
void farsight(Person p)//
{
    p.show();
	cout<<"farsight call"<<endl;
}

int main()
{
	farsight(Person(19));
	return 0;
}
```



### 练习

定义Person类数组  用匿名对象初始化

找出数组中年龄最大值者 并输出其信息
Person arr[]={Person(“小明”,19),Person(“小红”,12),Person(“小丽”,13)};



![image-20240918102455874](Day6.assets/image-20240918102455874.png)  



```c++
虽然匿名对象的使用能简化代码，但过度地使用匿名对象可能会导致代码可读性降低，因为没有命名的对象难以理解其用途。
因此，在使用匿名对象时，需要权衡简洁性和可读性之间的平衡
```





# 三、友元

```c++
友元 friend 机制允许一个类授权其他的函数访问它的非公有成员
使用friend关键字声明函数 函数定义位置就不可以加了 除非声明即是定义 可以加friend
注意：
    //但友元破坏类的封装特性，慎用！
    //一个友元可以是一个名字空间函数 可以是前面定义的类的一个成员函数 也可能是一个完整的类
```

## 1.友元函数

### 1.1 全局函数做友元函数

访问级别没有影响

#### 示例：

 show显示学生显示信息 

![image-20250916140718248](assets/image-20250916140718248.png) 

![image-20250916140836806](assets/image-20250916140836806.png) 

​    

 

####  

#### 练习

```c++
1.有个学生类Student
包括：
私有成员：姓名 成绩
公有成员函数:
构造函数 给成员变量赋值
    
void show();//显示学生基本信息  name score

2.在main中:
    Student数组5个元素并赋值 Student s[5]  
        
3.设计一个全局友元函数 比较两个学生的成绩的高低
int compare(Student& a, Student& b);
a.score>b.score return 1; a.score<b.score return -1; 相等 0

4. 找出出最高分和最低分的学生 并显示出该学生基本信息    
    
提示：
int maxIndex=0;//记录最高分学生的下标
int minIndex=0;//记录最低分学生下标
class Student
{
public:
	void Student(string name,int socre);//初始化对象
	void show();//显示
    
    //声明友元函数
    int compare(Student& a, Student& b);//返回值 1 0 -1
	
	private:
	string name;
	int socre;
};
//友元函数
int compare(Student& a, Student& b)//b是分数最高  strcmp
{

		if(a.score>b.score)
		{
			
			return 1;
		}
		else if(a.score<b.score)
		{
			return -1;
		}
		
		return 0;//a.score==b.score		
}
int main()
{
	Student s[5]={};
	int maxIndex = 0;//记录最高分学生的下标 假设第一个学生成绩最高
	int minIndex = 0;
	for(int i=1;i<5;i++)
	{
		//友元函数实现两个学生成绩比较
		if(compare(s[i],s[maxIndex])==1)
		{
			maxIndex = i;//记录当前最高分学生下标
		}
        else if(compare(s[i],s[minIndex])==-1)
        {
            minIndex = i;
        }
	}
}
```





```c++
#include <iostream>

using namespace std;


class Student
{
public:

    Student(string name,int score):name(name),score(score)
    {
    }

    void show()
    {
        cout<<"姓名:"<<name<<endl;
        cout<<"成绩:"<<score<<endl;
    }

private:
    string name;
    int score;
    friend int compare(Student &a, Student &b);

};

//友元函数
int compare(Student& a, Student& b)//b是分数最高  strcmp
{

        if(a.score>b.score)
        {

            return 1;
        }
        else if(a.score<b.score)
        {
            return -1;
        }

        return 0;//a.score==b.score

}
int main()
{
    Student s[5]={Student("小明",10),Student("小丽",90),Student("小灰灰",70),Student("懒洋洋",60),Student("美洋洋",99)};

    int maxIndex = 0;//记录最高分学生的下标 假设第一个学生成绩最高
    int minIndex = 0;//记录最低分学生的下标  假设第一个学生成绩最低

    for(int i=1;i<5;i++)
    {
        //友元函数实现两个学生成绩比较
        if(compare(s[i],s[maxIndex])==1)
        {
            maxIndex = i;
        }
        else if(compare(s[i],s[minIndex])==-1)
        {
            minIndex = i;
        }
    }

    cout<<"最高分:";
    s[maxIndex].show();

    cout<<"最低分:";
    s[minIndex].show();
}

```



友元函数可类内实现（不是类成员函数）--了解

```c++
class A
{
    int num;
public:
    //不是类中的成员函数，到底是不是看 有没有 friend
    friend void fun(A a)
    {
        cout<<a.num<<endl;
    }
};

//void fun(A a)
//{
//    cout<<a.num<<endl;
//}

int main()
{
    A ad;   
}
```



### 1.2 成员函数做友元函数(略)



## 2.友元类

friend + 类声明

```c++
含义：将一个类pB 声明为类pA的友元类 则pB类中所有成员函数都是pA类的友元函数

#include <iostream>
using namespace std;

class A
{
public:
    A(int y):a(y)
    {
        
    }
    friend class B;//声明B类为本类的友元类 B类的所有成员函数都是本类的友元函数
private:
    int a;
};

class B
{
public:
    B()  //
    {
        A *p =new A(100);
        cout<<"B::"<<p->a<<endl;//可以访问？？？可以
    }
    void show()
    {
        
    }
};
int main()
{
    B b;
}
```


## 3.总结：==重点==

```c++
1.友元关系能否继承？   不能继承
2.友元关系是单向？ 是单向，不具有交互性	   
3.友元关系能传递？  不能传递
```





### 练习

阅读程序，写出运行结果。

```c++
#include <iostream>

using namespace std;
class A
{
public :
    A() { a = 5; }
    void printa() { cout << "A:a =" << a << endl; }
private :
    int a;
    friend  class B;
};
class B
{
public:
    void  display1( A t )//值传递
    {  t.a++;//没有改变实参的值

        cout << "display1:a = "<< t.a << endl;
    }
    void  display2( A t )
    {  t.a--;
        cout << "display2:a = " << t.a<< endl;
    }
};
int main()
{
    A obj1;
    B  obj2;
    obj1.printa();
    obj2.display1(obj1 );//值传递 
    obj2.display2(obj1 );
    obj1.printa();
}//5645 
```







# 四、运算符重载(操作符重载)



一物多用  :

函数重载  一个函数名多用

运算符重载: 一个运算符多用



<<  按位左移

<< 流插入运算符



为什么要有运算符重载？

```c++
运算符重载是一种C++语言的特性，它允许用户重新定义操作符（如+、-、*等）的行为，以便适应特定的数据类型或类。
运算符重载的主要目的是提高代码的可读性、简洁性和灵活性
```



## 1.重载的含义：

```c++
• 所谓重载，就是重新赋予新的含义。函数重载就是对一个已有的函数赋予新的含义，使之实现新功能，
因此，一个函数名就可以用来代表不同功能的函数，也就是”一名多用”。
• 运算符也可以重载。
```








## 2.运算符重载(operator overloading)

```c++
运算符重载是一种C++语言的特性，它允许用户重新定义操作符（如+、-、*等）的行为，以便适应特定的数据类型或类。
1)将运算符赋予新功能 运算符重载后 原来的功能保留
2)重载方法：定义一个重载运算符的函数 在需要执行被重载的运算符时 系统会自动调用该函数

格式:返回值 operator运算符(形参列表);//
void operator==(Person &,Person &);

3)重载函数是对运算符做出新的解释 原来的语义不变
a、不改变运算符优先级
b、不改变运算符的结合性
c、不改变运算符所需要的操作数
d、不能创建新的运算符
```



## 3.运算符重载函数

```c++
运算符重载的本质是一个函数运算符重载  参数个数由运算符本身决定，但是类型可以自定义
```

### 3.1全局函数(普通类外函数)作为重载函数

#### 示例

重载 + 成绩求和

1)编译器会根据操作数类型 自动找到运算符重载函数进行调用 

2)+ 原有功能保留

  ![image-20250916153931809](assets/image-20250916153931809.png)   



   

#### 练习



```c
声明学生类 
	成员变量:
	姓名 年龄
成员函数：	
	构造函数 有参
	友元函数--运算符重载函数
	功能:判断两个人年龄是否相等  需要重载 ==运算符 该函数返回值为bool类型
```

![image-20250916155200939](assets/image-20250916155200939.png) 













#### 练习

设计一个学生类

成员变量： 姓名和三科成绩

成员函数：获取语文成绩 获取英语成绩 获取数学成绩

求所有学生各科成绩的平均分

提示：

利用友元函数重载"+" 实现：将所有学生各科成绩之和放到一个对象里 返回对象  main中 再对这个对象求各门成绩平均分



Student & operator+(Student &x,Student &y)

{

​	  Student tmp;

​     tmp.math =  x.math+y.math;

​    tmp.chinese = x.chinese+y.chinese;

​    tmp.english = x.english+y.english

​    return tmp;//返回是变量

}





Student arr[3]={}

arr[0]+arr[1]  +arr[2]



```c++
提示：
class Stu
{
	public:
      int getChinese(){return chinese;}
       。。。
	private:
        string name;
        int chinese;
        int math;
        int english;
}

Stu  operator+(const Stu & x,Stu & y)
{
	static Stu tmp;
	tmp.chinese = x.chinese+y.chinese;
	tmp.math = x.math+y.math;
	tmp.english = x.english+y.english;
	return tmp;
}
int main()
{
	Stu arr[3]={};
	Stu t = arr[0]+arr[1]    +  arr[2]  // 运算符重载函数调用两次
	//t.getChinese/3  t.getEnglish/3  t.Math/3

}


```

#### 连加出现问题

 



##### 方法1

返回值为引用

```c++
class Stu
{
	public:
      int getChinese(){return chinese;}
       。。。
	private:
        string name;
        int chinese;
        int math;
        int english;
}

Stu &  operator+(Stu & x,Stu & y)
{
	static Stu tmp;
	tmp.chinese = x.chinese+y.chinese;
	tmp.math = x.math+y.math;
	tmp.english = x.english+y.english;
	return tmp;
}
int main()
{
	Stu arr[3]={};
	Stu t = arr[0]+arr[1]+  arr[2]  // 运算符重载函数调用两次
	//t.chinese/3  t.english/3  t.math/3
}
```



![image-20250916164046412](assets/image-20250916164046412.png) 

 

 



##### 方法2

返回值为常量 

```c++
class Stu
{
	public:
      int getChinese(){return chinese;}
       。。。
	private:
        string name;
        int chinese;
        int math;
        int english;
}

Stu  operator+(const Stu & x,Stu & y)
{
	static Stu tmp;
	tmp.chinese = x.chinese+y.chinese;
	tmp.math = x.math+y.math;
	tmp.english = x.english+y.english;
	return tmp;
}
int main()
{
	Stu arr[3]={};
	Stu t = arr[0]+arr[1]    +  arr[2]  // 运算符重载函数调用两次
	//t.chinese/3  t.english/3  t.math/3

}
```

![image-20250916164306368](assets/image-20250916164306368.png) 

 

 



### 3.2 成员函数作为重载函数

#### 示例：重载 +

![image-20250916155743041](assets/image-20250916155743041.png)     







#### 练习：

设计一个三角形类 Triangle 

私有数据成员：三角形的三条边 int a,b,c;

重载"+" 实现：求两个三角形周长之和

要求：成员函数作为重载函数



 ![image-20240522114708645](Day6.assets/image-20240522114708645-17425177462301.png) 



