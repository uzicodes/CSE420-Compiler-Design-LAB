#include "symbol_info.h"

class scope_table
{
private:
    int bucket_count;
    int unique_id;
    scope_table *parent_scope = NULL;
    vector<list<symbol_info *>> table;

    int hash_function(string name)
    {
        int sum = 0;
        for (char c : name)
            sum += (int)c;
        return sum % bucket_count;
    }

public:
    scope_table()
    {
        this->bucket_count = 10;
        this->unique_id = 0;
        this->parent_scope = NULL;
        table.resize(bucket_count);
    }

    scope_table(int bucket_count, int unique_id, scope_table *parent_scope)
    {
        this->bucket_count = bucket_count;
        this->unique_id = unique_id;
        this->parent_scope = parent_scope;
        table.resize(bucket_count);
    }

    scope_table *get_parent_scope()
    {
        return parent_scope;
    }

    int get_unique_id()
    {
        return unique_id;
    }

    symbol_info *lookup_in_scope(symbol_info* symbol)
    {
        int idx = hash_function(symbol->get_name());
        for (symbol_info *s : table[idx])
        {
            if (s->get_name() == symbol->get_name())
                return s;
        }
        return NULL;
    }

    bool insert_in_scope(symbol_info* symbol)
    {
        int idx = hash_function(symbol->get_name());
        for (symbol_info *s : table[idx])
        {
            if (s->get_name() == symbol->get_name())
                return false; // already declared in this scope
        }
        table[idx].push_back(symbol);
        return true;
    }

    bool delete_from_scope(symbol_info* symbol)
    {
        int idx = hash_function(symbol->get_name());
        for (auto it = table[idx].begin(); it != table[idx].end(); ++it)
        {
            if ((*it)->get_name() == symbol->get_name())
            {
                table[idx].erase(it);
                return true;
            }
        }
        return false;
    }

    void print_scope_table(ofstream& outlog)
    {
        outlog << "ScopeTable # "+ to_string(unique_id) << endl;

        for (int i = 0; i < bucket_count; i++)
        {
            if (table[i].empty())
                continue;

            outlog << i << " --> " << endl;

            for (symbol_info *s : table[i])
            {
                outlog << "< " << s->get_name() << " : ID >" << endl;
                outlog << s->get_symbol_category() << endl;

                if (s->get_symbol_category() == "Function Definition")
                {
                    outlog << "Return Type: " << s->get_data_type() << endl;
                    outlog << "Number of Parameters: " << s->get_param_list().size() << endl;
                    outlog << "Parameter Details: ";
                    auto params = s->get_param_list();
                    for (size_t p = 0; p < params.size(); p++)
                    {
                        outlog << params[p].first << " " << params[p].second;
                        if (p + 1 < params.size())
                            outlog << ", ";
                    }
                    outlog << endl;
                    // no trailing blank line after a function entry
                }
                else
                {
                    outlog << "Type: " << s->get_data_type() << endl;
                    if (s->get_symbol_category() == "Array")
                        outlog << "Size: " << s->get_array_size() << endl;
                    outlog << endl; // blank line after each variable/array entry
                }
            }
        }
        outlog << endl; // one unconditional blank line at the end of the whole table
    }

    ~scope_table()
    {
        for (auto &bucket : table)
        {
            for (symbol_info *s : bucket)
                delete s;
            bucket.clear();
        }
        table.clear();
    }

};
