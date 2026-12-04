#!/usr/bin/env python3

from fastcore.utils import *
import httpx
import api_reference.api_reference as api_reference
def fname2title(ref_fn_name): return ref_fn_name[5:].replace('_',' | ').title() 

def create_llms_txt():    
    # Get examples
    base = "https://monsterui.answer.ai"
    examples = [f for f in Path('examples').glob('*.py') if not f.name.startswith('__') and f.name.endswith('.py')]
    example_links = []
    for f in examples:
        content = httpx.get(f"{base}/{f.stem}?o=md").text
        first_line = content.split('\n')[0].strip('# ').strip('"')
        example_links.append(f"[{f.stem.title()}]({base}/{f.stem}?o=md): {first_line}")
    
    # Get reference files with their H1 headings
    reference_fns = L([o for o in dir(api_reference) if o.startswith('docs_')])
    api_links = []
    for f in reference_fns:
        content = httpx.get(f"{base}/api_ref?fn={f}&o=md").text
        first_heading = content.split('\n')[0].strip('# ')
        api_links.append(f"[{fname2title(f)}]({base}/api_ref?fn={f}&o=md): {first_heading}")
    
    # Create content
    content = [
        "# MonsterUI Documentation",
        '''
> MonsterUI is a python library which brings styling to python for FastHTML apps.

'''
        "## Examples",
        *[f'- {a}' for a in example_links],
        "",
        "## Optional", 
        *[f'- {a}' for a in api_links],
        "- [Layout](https://monsterui.answer.ai/tutorial_layout?o=md): MonsterUI Page Layout Guide",
        "- [Spacing](https://monsterui.answer.ai/tutorial_spacing?o=md): Padding & Margin & Spacing, Oh my! (MonsterUI Spacing Guide)",
    ]
    
    # Write to file
    Path('llms.txt').write_text('\n'.join(content))

create_llms_txt()
