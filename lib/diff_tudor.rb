class DiffTudor
  def my_diff(new_hash)
    old_hash = self
    
    added_keys = new_hash.keys - old_hash.keys
    deleted_keys = old_hash.keys - new_hash.keys
    common_keys = old_hash.keys & new_hash.keys

    added_changes = new_hash.slice(*added_keys)
    removed_changes = old_hash.slice(*deleted_keys)


    modifications = common_keys
                      .select {|key| old_hash[key] != new_hash[key]}
                      .to_h {|key| [key, { old: old_hash[key], new: new_hash[key] }]}
    {
      added: added_changes,
      removed: removed_changes,
      modifications: modifications
    }
  end
end