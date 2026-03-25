%{
#include <stdio.h>
#include <stdlib.h>

typedef struct node {
    char op;
    int value;
    struct node *left, *right;
} node;

node* newNode(char op, int value, node* left, node* right) {
    node* temp = (node*)malloc(sizeof(node));
    temp->op = op;
    temp->value = value;
    temp->left = left;
    temp->right = right;
    return temp;
}

void printTree(node* root) {
    if (root == NULL) return;

    if (root->op == 'N')
        printf("%d ", root->value);
    else
        printf("%c ", root->op);

    printTree(root->left);
    printTree(root->right);
}

int yylex();
void yyerror(const char *s);
%}

%union {
    int num;
    struct node* ptr;
}

%token <num> NUMBER
%type <ptr> expr

%left '+' '-'
%left '*' '/'

%%

input:
      | input line
      ;

line:
      expr '\n'   { 
                        printf("AST (Preorder): ");
                        printTree($1);
                        printf("\n");
                    }
      ;

expr:
      expr '+' expr   { $$ = newNode('+', 0, $1, $3); }
    | expr '-' expr   { $$ = newNode('-', 0, $1, $3); }
    | expr '*' expr   { $$ = newNode('*', 0, $1, $3); }
    | expr '/' expr   { $$ = newNode('/', 0, $1, $3); }
    | '(' expr ')'    { $$ = $2; }
    | NUMBER          { $$ = newNode('N', $1, NULL, NULL); }
    ;

%%

void yyerror(const char *s) {
    printf("Error: %s\n", s);
}

int main() {
    printf("Enter expression:\n");
    yyparse();
    return 0;
}