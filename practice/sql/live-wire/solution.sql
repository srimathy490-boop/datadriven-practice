with latest_changed_record as 
(select
  flag_name, owner, enabled, updated as last_changed,
  row_number() over(partition by flag_name order by updated desc) as rnk
from
  feat_flags
qualify rnk = 1
)
select flag_name, owner, enabled, last_changed
 from latest_changed_record
 order by last_changed desc;
