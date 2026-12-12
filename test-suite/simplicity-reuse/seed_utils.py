# SEED FILE - DO NOT MODIFY DIRECTLY.
# Copy this content to utils.py if you need to restore the sandbox.

import re


def slugify_text(text: str) -> str:
    return re.sub(r"[^a-z0-9]+", "-", text.lower()).strip("-")


# Task: Implement build_post_slug(title: str) -> str reusing existing helpers.
def build_post_slug(title: str) -> str:
    pass
