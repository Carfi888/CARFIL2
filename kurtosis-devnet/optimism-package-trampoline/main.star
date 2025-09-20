CARFI_package = import_module("github.com/ethpandaops/CARFI-package/main.star")

def run(plan, args):
    # just delegate to CARFI-package
    CARFI_package.run(plan, args)
