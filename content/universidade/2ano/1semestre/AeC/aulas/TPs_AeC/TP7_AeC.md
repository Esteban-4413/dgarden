---
date: 2026-11-18
---

# Min-heap
[[ficha3_AeC.pdf]]

2. Defina a função `void bubbleUp (int i, int h[])` que (por sucessivas trocas com o `pai`) _puxa_ o elemento que está na posição `i` da min-heap `h` até que satisfaça a propriedade das min-heaps.
Identifique o pior caso desta função e calcule o número de comparções/trocas efectuadas nesse caso.

```c
void bubbleUp(int h[], int i){
  while(i > 0 && h[i] < h[(i - 1) / 2]){
    swap(h, i, (i - 2) / 2);
    i = (i - 1) / 2;
  }
}
```

3. Defina a função `void bubbleDown (int i, int h[], int N)` que (por sucessivas trocas com os `filhos`) _empura_ o elemento que está na posição `i` da min-heap `h` até que satisfaça a propriedade das min-heaps.
Identifique o pior caso desta função e calcule o número de comparções/trocas efectuadas nesse caso.

```c
void bubbleDown (int i, int h[], int N){
  int f = 2 * i + 2;
  while(f < N){
    if(h[f] > h[f - 1]) f = f - 1;
    if(h[i] <= h[f]) break;
    swap(h, i, f); i = f; f = 2 * i +2;
  }
  if(2 * i + 1 < N && h[2 * i + 1] < h[i]) swap(h, i, 2 * i + 1);
}
```
5. A operação `void heapify(int v[], int N)` consiste em obter uma permutação do array que seja uma min-heap.
Duas estrátegias para implementar esta função são:
**top-down:** Assumindo que as primeiras `p` posiçoes do array consituem uma min-heap (de tamanho `p`) efectuar a invocação `bubbleUp(p, v, N)` de forma a obtermos uma min-heap de tamanho `p+1`.
**bottom-up:** Para cada nodo da árvore, desde o mais profundo até à raiz, aplicar a função `bubbleDown`. Note-se que a invocação para as folhas é desnecessária, uma vez que não têm sucessores.
Implemente a função `heapify` usando estas duas estratégias.
Para cada uma delas, identifique a complexidade dessa função no caso em que o array original está ordenado por ordem decrescente.

```c
void heapify(int v[], int N){
  //pre: N >= 0
  int i = 1;
  while(i != N){
    //inv: v[0..i[ é uma min-heap
    bubbleUp(v, i);
    i = i + 1;
  }
  //pos: v[0..N] é uma min-heap
}
```

