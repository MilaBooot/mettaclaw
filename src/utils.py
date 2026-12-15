import sys
from pathlib import Path


def ensureProjectRootOnPythonPath() -> bool:
    """Make Omega's package imports independent of PeTTa import side effects."""
    project_root = str(Path(__file__).resolve().parent.parent)
    if project_root not in sys.path:
        sys.path.insert(0, project_root)
    return True


ensureProjectRootOnPythonPath()


def listNew():
    return []

def listAppend(list, item):
    list.append(item)
    return list

def listSlice(list, start, stop=None):
    return list[start:stop]
