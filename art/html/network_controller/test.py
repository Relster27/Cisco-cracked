def reactSelectMouseDown(id):
    try:
        snippet = """
    function triggerMouseEvent (node, eventType) {
        let clickEvent = document.createEvent('MouseEvents');
        clickEvent.initEvent(eventType, true, true);
        node.dispatchEvent(clickEvent);
    }
"""
        snippet += "triggerMouseEvent(document.getElementsByClassName('" + id + "__indicator')[0], 'mousedown');"
        wv.evalJS(snippet)
    except:
        print("An exception occurred")

def reactSelectClickOption(id, index):
    try:
        snippet = "document.getElementsByClassName('" + id + "__option')[" + str(index) + "].click();"
        wv.evalJS(snippet)
    except:
        print("An exception occurred")


reactSelectMouseDown("discovery-add-type-select");
reactSelectClickOption("discovery-add-type-select", 1);