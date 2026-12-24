"""Runs every test, three at a time: python3 test.py"""
import os
import sys
import unittest
from multiprocessing import Pool

os.environ.setdefault('OPENBLAS_NUM_THREADS', '1')


def names(suite):
    for t in suite:
        if isinstance(t, unittest.TestSuite):
            yield from names(t)
        else:
            yield t.id()


def run(name):
    result = unittest.TestResult()
    unittest.defaultTestLoader.loadTestsFromName(name).run(result)
    bad = result.failures + result.errors
    return name, result.testsRun, bad[0][1] if bad else None


if __name__ == '__main__':
    tests = list(names(unittest.defaultTestLoader.discover('tests', top_level_dir='.')))
    failed = ran = 0
    with Pool(3) as pool:
        for name, count, problem in pool.imap_unordered(run, tests):
            ran += count
            failed += problem is not None
            print('FAIL' if problem else ' ok ', name.split('.', 2)[-1], '\n' + problem if problem else '', flush=True)
    print(f'{ran - failed}/{ran} passed')
    sys.exit(bool(failed) or ran != len(tests) or not ran)
