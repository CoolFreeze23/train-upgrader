function init_tu()
  if (remote.interfaces["PickerDollies"] and
      remote.interfaces["PickerDollies"]["add_blacklist_name"]) then
    remote.call("PickerDollies", "add_blacklist_name", "tu-supplier")
    remote.call("PickerDollies", "add_blacklist_name", "tu-receiver")
  end
end

-- UPDATE NOTE: remote.call is forbidden inside on_load, so the PickerDollies
-- blacklist is registered from on_init and on_configuration_changed only (the
-- latter also covers the dollies mod being added to an existing save).
script.on_init(init_tu)
script.on_configuration_changed(init_tu)
