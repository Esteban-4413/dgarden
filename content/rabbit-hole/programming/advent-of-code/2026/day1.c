#include <limits.h>
#include <stdio.h>
#include <stdlib.h>

#define MAX 1998

int parse_file(int numbers[], int N) {

	FILE *f = fopen("day1.txt", "r");
	int i = 0, x;

	if (f == NULL) {
		printf("unable to find the file");
		return i;
	}

	while (i < N && fscanf(f, "%d", &x) == 1)
		numbers[i++] = x;

	fclose(f);
	return i;
}

void swap(int v[], int ind1, int ind2) {
	int temp = v[ind1];
	v[ind1] = v[ind2];
	v[ind2] = temp;
}

int partition(int v[], int N) {
	int i, p;
	for (i = p = 0; i < N - 1; i++) {
		if (v[i] <= v[N - 1]) {
			swap(v, p, i);
			p++;
		}
	}
	swap(v, p, N - 1);
	return p;
}

void quickSort(int v[], int N) {
	int p;
	if (N > 1) {
		p = partition(v, N);
		quickSort(v, p);
		quickSort(v + p + 1, N - p - 1);
	}
}

int oc(int v[], int N) {
	int i, top1, top2, top3, count = 1;
	int num1 = 0, num2 = 0, num3 = 0;
	for (i = top1 = top2 = top3 = 0; i < N - 1; i++) {
		if (v[i] == v[i + 1])
			count++;
		else {
			if (count > top1) {
				int temp = top1, temp1 = top2;
				top1 = count;
				top2 = temp;
				top3 = temp1;
				num3 = num2;
				num2 = num1;
				num1 = v[i];
			} else if (count > top2) {
				int temp = top2;
				top2 = count;
				top3 = temp;
				num3 = num2;
				num2 = v[i];
			} else if (count > top3) {
				top3 = count;
				num3 = v[i];
			}

			count = 1;
		}
	}
	if (count > top1) {
		int temp = top1, temp1 = top2;
		top1 = count;
		top2 = temp;
		top3 = temp1;

		num3 = num2;
		num2 = num1;
		num1 = v[N - 1];
	} else if (count > top2) {
		int temp = top2;
		top2 = count;
		top3 = temp;

		num3 = num2;
		num2 = v[N - 1];
	} else if (count > top3) {
		top3 = count;
		num3 = v[N - 1];
	}
	printf("%d, %d, %d \n", num1, num2, num3);
	return num1 * num2 * num3;
}


int part2(int v[], int N) {
	int i, top1 = INT_MAX, top2 = INT_MAX, top3 = INT_MAX, count = 1;
	int num1 = 0, num2 = 0, num3 = 0;
	for (i = 0; i < N - 1; i++) {
		if (v[i] == v[i + 1])
			count++;
		else {
			if (count < top1) {
				int temp = top1, temp1 = top2;
				top1 = count;
				top2 = temp;
				top3 = temp1;
				num3 = num2;
				num2 = num1;
				num1 = v[i];
			} else if (count < top2) {
				int temp = top2;
				top2 = count;
				top3 = temp;
				num3 = num2;
				num2 = v[i];
			} else if (count < top3) {
				top3 = count;
				num3 = v[i];
			}

			count = 1;
		}
	}
	if (count < top1) {
		int temp = top1, temp1 = top2;
		top1 = count;
		top2 = temp;
		top3 = temp1;

		num3 = num2;
		num2 = num1;
		num1 = v[N - 1];
	} else if (count < top2) {
		int temp = top2;
		top2 = count;
		top3 = temp;

		num3 = num2;
		num2 = v[N - 1];
	} else if (count < top3) {
		top3 = count;
		num3 = v[N - 1];
	}
	printf("%d, %d, %d \n", num1, num2, num3);
	return num1 * num2 * num3;
}

int main() {
	int nums[MAX];
	int ids[] = {57, 57, 55, 57, 76, 78, 57, 45, 43, 78, 43, 76, 43, 78, 57, 45, 57, 76, 43, 43, 76};

	int n = parse_file(nums, MAX);

	printf("Original array:\n");
	for (int i = 0; i < n; i++) {
		printf("%d ", nums[i]);
		if ((i + 1) % 10 == 0)
			printf("\n");
	}
	printf("\n");

	quickSort(nums, n);

	printf("Sorted array: \n");
	for (int i = 0; i < n; i++) {
		printf("%d ", nums[i]);
		if ((i + 1) % 10 == 0)
			printf("\n");
	}
	printf("\n");

	printf("Top three ocurrences:\n");
	int result = oc(nums, n);

	printf("result of part 1: %d\n", result);

	int result2 = part2(nums, n);

	printf("result of part 2: %d\n", result2);

	return 0;
}
