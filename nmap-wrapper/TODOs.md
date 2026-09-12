0
- [ ] I can add a parser thing for KeysAlias to allow list selection, but that probably requires more thought. I probably want to allow subparsers, e.g. KeysAlias(path_with_list_of_children, parse_as_list(ListElement)). That will take the path and parse of the children using the same subparser ListElement.
- [ ] I should type KeysAlias with overloads to get better types when the cast is None.
- [ ] I don't think any of the other stuff is really needed (like verification; it most likely doesn't change format across versions, and if it does, whatever), but I at least need a way to select a list of children with the same name. I can do it in KeysAlias
- [ ] Good enough. Ask about optional attributes, or see if it just takes an hour
