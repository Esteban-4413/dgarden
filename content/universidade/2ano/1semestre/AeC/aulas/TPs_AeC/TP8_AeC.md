---
date: 2026-11-25
---

# Tabelas de hash
[[ficha3_AeC.pdf]]

## 2.2 Open adressing

```c
#define FREE 0
#define USED 1
#define SIZE 1001

typedef struct bucket{
  int status;
  char *chave;
  int ocorr;
} Bucket;

typedef Bucket THASH[SIZE]

THASH t;
```

```c
void initTAB(THASH t){
  for(int i = 0; i < SIZE; i++){
    t->status = FREE;
    t->chave = NULL; /* irrelevante */
    t->ocorr = 0;    /* irrelevante */
  }
}
```

```c
unsigned hash(char *str){
  unsigned r = 5381;
  char c;
  while(c = *(str++)) r = r * 33 + c;
  return r
}
```

1. Comece por definir a função `int where (char *s, THash t)` que calcula o índice de `t` onde `s` está (ou devia estar) armazenada.

```c
int where(char *c, THash t){
  int i = hash(c) % SIZE, init = i;
  while(!(t[i].status == FREE) || t[i].status == USED && strcmp(t[i].chave.c) == 0) 
    i = (i + 1) % SIZE; 
  if (i == init) return (-1);
  return r;
}
```

```c
int quantasVezes(char *s, THASH t){
  int i = where(s, t);
  if(i >= 0 && t[i].status == USED) return (t[i].ocorr);
  return 0;
}
```

2. Defina as funções usuais sobre multi-conjuntos:
- (b) `void add(char *s, THash t)` que regista mais uma ocorrência de um elemento a um multi-conjunto

```c
int add (char *s, THash t){
  int i = where(s, t), conta = 0;
  if(i == -1) return 1;
  if(t[i].status == USED)
    t[i].ocorr++;
  else{
    t[i].status = USED;
    t[i].ocorr = 1;
    t[i].chave = strdup(s);
  }
  return 0;
}
```


```c
#define FREE 0
#define USED 1
#define DEL 2
#define SIZE 1001

typedef struct bucket{
  int status;   // Free | Used | Del
  char *chave;
  int ocorr;
} Bucket;

typedef Bucket THASH[SIZE]

THASH t;
```

```c
int where(char *c, THash t){
  int i = hash(c) % SIZE, init = 1, d = -1;
  while(!(t[i].status == FREE) || t[i].status == USED && strcmp(t[i].chave, c) == 0){
    if(t[i].status == DEL && d == -1) d = i;
    i = (i + 1) % SIZE; if (i == init) return (-1);
    if(t[i].status == FREE && d != 1) i = d;
  }
  return i;
}
```
