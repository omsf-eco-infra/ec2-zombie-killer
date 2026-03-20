from __future__ import annotations

import json
import os
from typing import Any

from lambdacron.lambda_task import CronLambdaTask

RESULT_TYPE = "EXAMPLE"
DEFAULT_MESSAGE = "Replace this message with your task output."
DEFAULT_DETAILS = "Update lambda_handler.py to emit the payload your templates expect."


def build_result(
    message: str | None = None,
    details: str | None = None,
) -> dict[str, dict[str, str]]:
    return {
        RESULT_TYPE: {
            "message": message or os.environ.get("EXAMPLE_MESSAGE", DEFAULT_MESSAGE),
            "details": details or DEFAULT_DETAILS,
        }
    }


class TemplateTask(CronLambdaTask):
    def _perform_task(self, event: Any, context: Any) -> dict[str, Any]:
        return build_result()


handler = TemplateTask().lambda_handler


if __name__ == "__main__":
    print(json.dumps(build_result(), indent=2))
