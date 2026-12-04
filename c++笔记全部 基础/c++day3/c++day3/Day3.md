# 一、函数继续

## 3.内联函数（inline）

#### 3.1 带参宏示例

##### 示例：求最大值

```c++
#include<iostream>
using namespace std;

#define MAX(a,b) ((a)>(b)?(a):(b))
int main()
{
	cout<<MAX(4,8)<<endl;//机械替换
}


int max(int x,int y)
{
    return x>y?x:y;
}
int main()
{
    max(4,8);//跳转--跳回过程
}
```





#### 示例

```
int a=1,b=3;//++a,b
```

####   ![image-20250911101633780](assets/image-20250911101633780.png) 

 



C++提供了inline 关键字,实现了真正的内嵌

### 3.2 概念

```c++
(1)定义  以 inline 定义的函数叫做内联函数（被c++编译器内联编译的函数）
//注意：内联函数声明时inline关键字必须和函数定义结合在一起，否则编译器会直接忽略内联请求
inline int add(int a, int b)
{ 
    return a + b;
}
(2) c++编译器会在编译阶段直接将内联函数函数体插入到函数调用的位置 所以内联函数没有普通函数跳转的额外开销(压栈，跳转，返回)
    //内联函数可以提高程序的运行效率，尤其是对于那些小而频繁调用的函数
```

#### 示例

上边宏定义例子 改为内联函数实现

![image-20250911102431801](assets/image-20250911102431801.png)    



```c++
宏代码片段由预处理器处理，进行简单的文本替换，没有任何编译过程
内联函数编译器处理
    
//c 语言中有宏函数的概念。宏函数的特点是内嵌到调用代码中去,避免了函数调用 的开销。
//但是由于宏函数的处理发生在预处理阶段,缺失了语法检测和有可能带来的语意差错
```

 

### 3.4  ==内联函数特点==

```c++
特点：    
1）内联函数声明时inline关键字必须和函数定义结合在一起，否则编译器会直接忽略内联请求。
2）内联函数是一种以空间换时间的做法，C++编译器编译阶段直接将函数体插入在函数调用的地方，没有普通函数调用时的额外开销(压栈，跳转，返回)
    缺陷：可能会使目标文件变大，
	优势：少了调用开销，提高程序运行效率。  
4）内联函数是一种特殊的函数，具有普通函数的特征（参数检查，返回类型等）
5）现代C++编译器能够进行编译优化，因此一些函数即使没有inline声明，也可能被编译器内联编译--后边讲
5）内联的决定最终还是由编译器来做，即使你使用了inline关键字，编译器也可以选择忽略这个建议。编译器会基于各种因素（如函数的复杂性、调用频率等）来决定是否内联函数
6）一般建议：将函数规模较小(即函数不是很长)、不是递归、且频繁调用的函数采用 inline 修饰，否则编译器会忽略 inline 特性。
```







# 二、类和对象

## 1.类和对象的初步理解

​    

```c++
同频  beliefs=compatible(不冲突) 灵魂契合度
    同频才能相吸，同趣才能相乐，互相成长。
    只有灵魂相似的人，才能看出彼此之间潜藏的内在。懂你的人不用言语，不懂你的人百口莫辩。有人捏着你的过往不依不饶，也会有人跨过山河来守护你。
```



 

 ![image-20250911110251699](assets/image-20250911110251699.png) 

### 1.1.总结：类使用步骤

      1)声明类
        class 类名
        {
          public://以后解释
                成员变量（属性/数据）
                成员函数(行为/方法/操作)
        };
    2)创建对象/实例化对象（定义变量）
    
    3)调用类成员    



#### 命名规范

```c++
驼峰命名法：单词之间没有空格或下划线分隔，整体看起来像骆驼的驼峰，因此得名
大驼峰：每个单词的首字母都大写    用于给类型起名   StudentInfo
小驼峰：第一个单词的首字母小写，后续单词的首字母大写 用于函数和变量 firstName 
```



#### 示例

栈空间创建对象并调用成员函数

求圆的周长和面积 
    数据描述：	
		    半径，周长，面积均用实型数表示
    数据处理：
		    输入半径 r；
		    计算周长 = 2*π*r ；
		    计算面积 = π* r2 ；
		    输出半径，周长，面积；
		

```c++
    • c语言编写：
        #include<iostream.h>
        using name std;
        void main ()
        { 
	      double r, girth, area ; 		
            double PI = 3.1415 ;
           cout << "Please input radius:\n" ; //操作符重载
           cin >> r ;  //输入
           girth = 2 * PI * r ; 
           area = PI * r * r ;
           cout << "radius = " << r << endl ; 
           cout << "girth = " << girth << endl ;
           cout << "area = " << area << endl ;        
        }
//一步步求解 面向过程
```



#### 练习：

要求：声明类 并实现以上功能

```c++
//声明类
class Circle
{
	public:
		void getGirth()//计算周长
        {
            cout<<2*3.14*r<<endl;
        }
		void calS()//计算面积
        {
            
        }
		void init()//为半径r赋值
    	{
            cout<<"请输入半径"<<end;
        	cin>>r;
    	}
		double r;
};

main:
    //创建对象
    Circle c;

    //使用成员
    c.init();
    c.getGirth();
    c.calS();

    Circle C1;
    c1.init();
    c1.getGirth();
```





![image-20250623104634128](Day3.assets/image-20250623104634128.png) 



​    

 





### 1.2. 成员变量为数组

#### 示例

定义类stu  
成员变量：

成员变量:

​		string name;

​		int age;

​		int score[3];//存储三门成绩

​	成员函数:

​		void init（）//输入姓名年龄成绩

​		void show()//显示学生的姓名 年龄 各科成绩 



###### 不是包含了c++11特性模块的话，不可以直接对变量进行初始化

 对象内存 图解

  ![image-20250911113817996](assets/image-20250911113817996.png) 

![image-20250911114340930](assets/image-20250911114340930.png) 

##### 练习

定义一个类 Array，定义二维数组成员，
int arr\[4][4];

重载函数print()，分别实现常规打印数组元素和以一定格式打印数组

```c
数组数据初始化	  init();向二维数组中装入数据，数组的赋值，
    怎么赋值都行(arr[i][j] = i+j)

常规打印：

0 1 2 3       print();
1 2 3 4
2 3 4 5
3 4 5 6    

 
特殊格式打印:
0#1#2#3       print(char ch);//#  print('#');
1#2#3#4
2#3#4#5
3#4#5#6
    
分析：
class Array
{
  public:
    void init()//数组赋值
    {
        
    }
    void print()//打印数组 间隔是空格
    {
        //输出 元素+空格 
    }
    void print(char ch)//打印数组 间隔是ch
    {
        //元素+ch
    }
    int arr[4][4];
};

提示：    
 void print()//常规打印
{
			//循环打印： 元素+空格/换行
			for(int i=0;i<4;i++)
			{
				for(int j=0;j<4;j++)
				{
					//1.打印元素
					cout<<arr[i][j];

					//2.打印空格或回车
					if(j<3)//前3列 打印空格 
					{
						cout<<' ';
					}
					else //最后1列 打印回车
					{
						cout<<endl;
					}
				}
			}
}
    
void print(char ch)//特殊打印
{
			//循环打印： 元素+字符/换行
			for(int i=0;i<4;i++)
			{
				for(int j=0;j<4;j++)
				{
					//1.打印元素
					cout<<arr[i][j];

					//2.打印字符或回车
					if(j<3)//前3列 打印字符 
					{
						cout<<ch;
					}
					else //最后1列 打印回车
					{
						cout<<endl;
					}
				}
			}
}    
  





    
实现：
#include<iostream>  
using namespace std;

//声明类
class Array
{
	public:
		void init()//数组赋值
		{
			for(int i=0;i<4;i++)
			{
				for(int j=0;j<4;j++)
				{
					arr[i][j] = i+j;
				}
			}
		}

		void print()//常规打印
		{
			//循环打印： 元素+空格/换行
			for(int i=0;i<4;i++)
			{
				for(int j=0;j<4;j++)
				{
					//1.打印元素
					cout<<arr[i][j];

					//2.打印空格或回车
					if(j<3)//前3列 打印空格 
					{
						cout<<' ';
					}
					else //最后1列 打印回车
					{
						cout<<endl;
					}
				}
			}
			
		}

		void print(char ch)//特殊打印
		{
			//循环打印： 元素+字符/换行
			for(int i=0;i<4;i++)
			{
				for(int j=0;j<4;j++)
				{
					//1.打印元素
					cout<<arr[i][j];

					//2.打印字符或回车
					if(j<3)//前3列 打印字符 
					{
						cout<<ch;
					}
					else //最后1列 打印回车
					{
						cout<<endl;
					}
				}
			}
		}

		int arr[4][4];//定义数组
};
int main()
{
	Array a;
	a.init();
	a.print();
	a.print('^');
}

```



### 1.3.  成员变量为指针

#### 示例：

学生类:

void init();

void show();

void destroy();

string name;

int age;

int *pscore;

######     对象内存图解

![image-20250911141756832](assets/image-20250911141756832.png)  



 ![image-20250911143547675](assets/image-20250911143547675.png) 

![image-20250911143615912](assets/image-20250911143615912.png) 





#### 练习：

```c++
定义类 Array  向数组中输入整数 并求出数组元素中最大值 最小值 平均值 
    1)数组类成员变量:
        int *parr;//存储数组首地址   parr=new int[length];  //
        int lenth;//数组长度
    2)成员函数 
    void input();// 申请堆空间+输入数据          
		a  输入数组长度lenth 
        b 根据数组长度(length) 数组动态申请空间 parr = new int[lenth] 
        c cin方式 向数组中输入整型值
            
	int max();//获取最大值并返回值 
	int min();//获取最小值并返回 
	int avg();//获取平均值并返回 
	void release()//释放数组占用的堆空间  

 main中输出各个成员函数返回值        
```





```c++
#include<iostream>
using namespace std;

class Array
{
	public:
		void input()
		{
			cout<<"请输入数组长度"<<endl;
			cin>>lenth;

			//申请空间
			parr = new int[lenth];

			//输入数据
			cout<<"请输"<<lenth<<"个数据"<<endl;
			for(int i=0;i<lenth;i++)
			{
				cin>>parr[i];
			}
		}
		int max()
		{
			int max = parr[0];
			for(int i=1;i<lenth;i++)
			{
				if(max<parr[i])
				{
					max = parr[i];
				}
			}

			return max;
		}
		int min()
		{

			int min = parr[0];
			for(int i=1;i<lenth;i++)
			{
				if(min>parr[i])
				{
					min = parr[i];
				}
			}

			return min;
		
		}
		int avg()
		{
			
			int sum = parr[0];
			for(int i=1;i<lenth;i++)
			{
				sum += parr[i];
			}

			return sum/lenth;
		}
		void release()
		{
			delete []parr;
			parr = NULL;
		}
		int *parr;
		int lenth;
};
int main()
{
	Array a;
	a.input();
	cout<<a.max()<<endl;
	cout<<a.min()<<endl;
	cout<<a.avg()<<endl;
	a.release();
}
```



### 1.4.堆空间创建对象

有没有实例化对象？ 

```
Array *p1
Array *p2 = new Array;
Array p3 = &a;

```

![image-20250911151013795](assets/image-20250911151013795.png)     





### 1.5. 类作用域

```c++
类体的区域称为类作用域
类的成员函数与成员变量，其作用域都是属于类的作用域，仅在该类的范围内有效，故不能在主函数中直接通过函数名和成员名来调用函数
```

![image-20250911151234803](assets/image-20250911151234803.png)   



## 2.类的封装

**封装：函数封装 类封装**

什么时候封装函数？独立的小算法要封装成一个函数;当一个函数太大的时候，函数本身一定可以再拆分成若干个小函数
什么时候封装类？ 

```c++
一起完成相关功能变量和函数，封装成一个功能类；
当一个类太大的时候，要将他的相关功能的成员变量和成员函数拆分成若干个小类
```



### ==什么是类的封装?==

```c++
类的封装是C++面向对象编程的三大核心特性（封装、继承、多态）之一。
封装的核心思想是：将数据（成员变量）和操作这些数据的函数（成员函数）捆绑在一起，形成一个类（Class）。同时，通过对类成员的访问权限（public、private、protected）进行控制，将内部实现细节隐藏起来，只提供一个公开的、安全的接口与外部进行交互。
    
1）把属性与行为合成一个整体 封装成一个类  
2)数据的隐藏，把客观事物封装成抽象的类 将不对外公开的属性和行为使用private进行修饰，保证数据安全  
```



### 2.1 第一层含义：把属性和行为进行封装	

##### 示例

##### 圆实现 

![image-20250911153450425](assets/image-20250911153450425.png)   



### 	         

### 2.2  第二层含义：对属性和行为进行访问控制

在程序设计中不是每个属性都需要对外公开，而有一些类的属性是对外公开的;
因此在设计类时必须在类的表示法中定义属性和行为的级别，将不对外公开的属性使用private进行修饰。

```c++
类的访问控制关键字
	class 类名
	{
		public://修饰的成员变量和成员函数可以在类的内部及类外部 子类访问
			成员变量及成员函数;
		private://修饰的成员变量和成员函数只有类内可以访问
			成员变量及成员函数;	
		protected://修饰的成员变量和成员函数类内及其子类可以访问
			成员变量及成员函数;		
	};
说明：
//1）一旦使用了限制词，该限制词一直有效，直到下一个限制词开始为止
//2）如果未加说明，类中成员默认的访问权限是private，即私有的
//3）成员函数与成员变量的定义不分先后
//4）访问权限越小越好。
```



|           | 类的内部 | 派生类(子类) | 类外 |
| --------- | -------- | ------------ | ---- |
| public    | ✔        | ✔            | ✔    |
| protected | ✔        | ✔            | ✖    |
| private   | ✔        | ✖            | ✖    |



  

#### public:

修饰的成员变量和成员函数可以在类的内部及类外部 子类访问

 ![image-20250911155047015](assets/image-20250911155047015.png)     





 

#### private:

修饰的成员变量和成员函数只有类内可以访问

![image-20250911155435531](assets/image-20250911155435531.png)    





#### protected:

修饰的成员变量和成员函数类内及其子类可以访问

 ![image-20250911155829210](assets/image-20250911155829210.png)   

 

![image-20250911160310788](assets/image-20250911160310788.png) 

```c++
访问权限定义的越小越好。
私有数据可以通过接口函数获取 
```

#### 练习

求长方体体积 

私有成员变量：

​					长 宽 高
​       公有成员函数：
​						设置成员变量值  void set()
​						获取长方体体积函数 int getV();

​			

![image-20250911162720462](assets/image-20250911162720462.png)  





```c++
总结：
（1）全部记住各个类的调用方法也是一件困难的事情
（2）给每个方法和属性加上protected或private访问级别，就由编译器替你记住那些禁令并在你违反的时候发出警报
（3）使用访问级别只有好处没有坏处
（4）在编写你的类 应该从public：开始，然后是protected：，最后是private：
```

 



#### 练习

编写一个普通函数（全局函数/类外普通函数） 比较两个长方体是否相同(长宽高==长宽高)



```c++

void judge(Cube x,Cube y)//全局函数
{
    //类外
   if(x.longth==y.longth&&x.width==y.width) //？？？可以??
   {
       
           
   }
}
//私有数据 对外接口

int main()
{
    Cube c1,c2;
    c1.set();
    c2.set();
    
    judge(c1,c2);
}
```

​    

![image-20250911163817144](assets/image-20250911163817144.png) 



  


