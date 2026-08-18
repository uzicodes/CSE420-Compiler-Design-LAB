#include<bits/stdc++.h>
using namespace std;

class symbol_info
{
private:
    string name;
    string type;


    string symbol_category;   // store what type of symbol it is (variable/array/function)

    string data_type;        // store the data type / return type (int/float/void/...)

    int array_size;         // store the array size if symbol=array
 
    vector<pair<string, string>> param_list;   // store parameters of a function (std::pair) <data type,parameter>

    bool has_conflict = false;  // set when a later declaration attempt for this name in the
                                 // same scope was rejected as a duplicate


public:
    symbol_info(string name, string type)
    {
        this->name = name;
        this->type = type;
        this->array_size = 0; 
    }
    string get_name()
    {
        return name;
    }
    string get_type()
    {
        return type;
    }
    void set_name(string name)
    {
        this->name = name;
    }
    void set_type(string type)
    {
        this->type = type;
    }

    void set_has_conflict(bool c)
    {
        this->has_conflict = c;
    }

    bool get_has_conflict()
    {
        return has_conflict;
    }

    string getname()
    {
        return get_name();
    }
    string gettype()
    {
        return get_type();
    }

//
    void set_symbol_category(string category)
    {
        this->symbol_category = category;
    }

    string get_symbol_category()
    {
        return symbol_category;
    }
void set_data_type(string dtype)
    {
        this->data_type = dtype;
    }
    
    string get_data_type()
    {
        return data_type;
    }

    void set_array_size(int size)
    {
        this->array_size = size;
    }
    
    int get_array_size()
    {
        return array_size;
    }

    void add_parameter(string param_type, string param_name)
    {
        this->param_list.push_back({param_type, param_name});
    }
    
    vector<pair<string, string>> get_param_list()
    {
        return param_list;
    }



    ~symbol_info()
    {
        param_list.clear();  
    }
};
