//This file is the C++ that will be translated into MIPS
#include <iostream>; 
using namespace std;

int main(){
    //Prompts the user to put in a number
    int n = 0; 
    cout << "Type a number: "; 
    cin >> n; 

    //Checks to see if they put a number abover 25
    while(n < 25){
        cout << "Error: Please type a number greater than 25.\n "; 
        cout << "Type a number: "; 
        cin >> x; 
    }

    int num1 = 0; 
    int num2 = 1;
    int sum = 0; 

    cout << sum << '\n';
    //The Fibonnacci sequence
    for(int i = 0; i < x; i++)
    {
        sum = num1 + num2; 
        cout << sum << '\n';
        num1 = num2;
        num2 = sum; 

    }
}