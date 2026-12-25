from fasthtml.common import to_xml
from monsterui.foundations import stringify
from monsterui.franken import Card, Container, H1, NavContainer

def test_stringify_none():
    assert stringify(None) == ""
    assert stringify((None,)) == ""
    assert stringify(("uk-card", None)) == "uk-card"
    assert stringify((None, "extra")) == "extra"
    assert stringify(()) == ""
    assert stringify("extra") == "extra"
    assert stringify(("a", "b")) == "a b"

def test_cls_none_renders_no_none_class():
    for html in [
        to_xml(Card("content", cls=None)),
        to_xml(Container("x", cls=None)),
        to_xml(H1("x", cls=None)),
        to_xml(NavContainer(cls=None)),
        to_xml(Card("content", cls="extra")),
    ]:
        assert "None" not in html, html
    assert 'class="uk-card extra"' in to_xml(Card("content", cls="extra"))
