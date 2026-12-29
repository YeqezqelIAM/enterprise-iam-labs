import json
from pathlib import Path
import unittest
from lab import run

HERE=Path(__file__).parent
class TestLab(unittest.TestCase):
    def setUp(self):
        self.data=json.loads((HERE/"sample.json").read_text())
        self.expected=json.loads((HERE/"expected.json").read_text())
    def test_expected(self):
        self.assertEqual(run(self.data),self.expected)
    def test_cases(self):
        for actual,expected in zip(run(self.data),self.expected):
            with self.subTest(id=expected["id"]): self.assertEqual(actual,expected)
    def test_empty(self):
        self.assertEqual(run([]),[])
    def test_duplicate(self):
        with self.assertRaises(ValueError): run([self.data[0],self.data[0]])
    def test_missing_id(self):
        with self.assertRaises(ValueError): run([{}])
if __name__=="__main__":
    unittest.main()
