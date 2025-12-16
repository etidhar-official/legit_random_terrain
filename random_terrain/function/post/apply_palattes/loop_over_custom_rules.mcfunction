execute unless data storage generation:info custom_rules_c[0] run return 1
function random_terrain:post/apply_palattes/apply_custom_rule with storage generation:info custom_rules_c[0]
data remove storage generation:info custom_rules_c[0]
function random_terrain:post/apply_palattes/loop_over_custom_rules