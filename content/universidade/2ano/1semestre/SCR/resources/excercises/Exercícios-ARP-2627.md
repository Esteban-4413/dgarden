![[Exercício-ARP-Caso1-2627.pdf]]

GET:
...

Pedido ARP:
...

ARP request:

| **Ethernet**    |                      |
| --------------- | -------------------- |
| `DestEthAddr`   | `ff:ff:ff:ff:ff:ff`  |
| `SrcEthAddr`    | `00:..:a1` (n4)      |
| `TypeField`     | 0x806                |
| **ARP**         |                      |
| `Req/Reply`     | `1`                  |
| `TargetEthAddr` | `00:00:00:00:00:00`  |
| `TargetIPAddr`  | `10.0.0.21` (n5)     |
| `SrcEthAddr`    | `00:...:a1` (MAC n4) |
| `SrcIPAddr`     | `10.0.0.20` (IP n4)  |

ARP reply:

| **Ethernet**    |                      |
| --------------- | -------------------- |
| `DestEthAddr`   | `00:...:a1`          |
| `SrcEthAddr`    | `00:..:b2` (n4)      |
| `TypeField`     | 0x806                |
| **ARP**         |                      |
| `Req/Reply`     | `2`                  |
| `TargetEthAddr` | `00:...:a1` (MAC n4) |
| `TargetIPAddr`  | `10.0.0.20` (n5)     |
| `SrcEthAddr`    | `00:...:b2` (MAC n5) |
| `SrcIPAddr`     | `10.0.0.21` (IP n5)  |


![[Exercício-ARP-Caso2-para-resolver-2627.pdf]]


