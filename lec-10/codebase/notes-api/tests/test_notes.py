# These tests do not start the web server.
# They check two facts from lecture 2: a note id, and the health payload shape.
# Step 7: change the 1 to 99, push, watch CI go red.

import unittest


class TestNotes(unittest.TestCase):
    def test_id_from_path(self):
        parts = "/notes/1".split("/")
        self.assertEqual(int(parts[2]), 99)

    def test_health_payload(self):
        body = {"status": "ok"}
        self.assertEqual(body["status"], "ok")


if __name__ == "__main__":
    unittest.main()
