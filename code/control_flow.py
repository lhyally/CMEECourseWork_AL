#!/usr/bin/env python3

"""Demonstrate Python control flow using functions,
conditional statements and loops.
"""


def even_or_odd(x):
    """Return a description of whether integer x is even or odd.

    >>> even_or_odd(10)
    '10 is Even!'
    >>> even_or_odd(5)
    '5 is Odd!'
    >>> even_or_odd(-2)
    '-2 is Even!'
    """
    if not isinstance(x, int):
        raise TypeError("x must be an integer")

    if x % 2 == 0:
        return f"{x} is Even!"

    return f"{x} is Odd!"


def largest_divisor_five(x):
    """Return the largest divisor of x between 2 and 5, or None."""
    for divisor in range(5, 1, -1):
        if x % divisor == 0:
            return divisor

    return None


def is_prime(x):
    """Return True if x is a prime number, otherwise False."""
    if x < 2:
        return False

    for divisor in range(2, x):
        if x % divisor == 0:
            return False

    return True


def find_all_primes(x):
    """Return a list of prime numbers up to and including x."""
    primes = []

    for number in range(2, x + 1):
        if is_prime(number):
            primes.append(number)

    return primes


def count_above(values, threshold):
    """Return the number of values strictly above the threshold."""
    count = 0

    for value in values:
        if value > threshold:
            count += 1

    return count


if __name__ == "__main__":
    print(even_or_odd(10))
    print(largest_divisor_five(120))
    print(is_prime(7))
    print(find_all_primes(10))
    print(count_above([8, 12, 10, 15], 10))