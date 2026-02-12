module DiffTudor
  def self.diff(old, new)
    added_keys = new.keys - old.keys
    deleted_keys = old.keys - new.keys
    common_keys = old.keys & new.keys

    added_changes = new.slice(*added_keys)
    removed_changes = old.slice(*deleted_keys)


    modifications = common_keys
                      .select {|key| old[key] != new[key]}
                      .to_h {|key| [key, { old: old[key], new: new[key] }]}
    {
      added: added_changes,
      removed: removed_changes,
      modifications: modifications
    }
  end
end