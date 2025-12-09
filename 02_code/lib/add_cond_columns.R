add_cond_columns <- function(tib, conds, join_by = cond) {
  join_by <- enquo(join_by)
  join_by_str <- quo_name(join_by)
  
  
  lapply(conds, function(x){
    if (grepl("DP", x)) {
      return("DP")
    } else {
      return("SP")
    }
  }) %>% unlist -> types

  lapply(conds, function(x){
    str_extract(x, "(?<=Day)\\d+") %>% strtoi %>% return
  }) %>% unlist -> days
  
  lapply(conds, function(x){
    if(str_detect(x, "P_a")) {
      return("2")
    } else {
      return("1")
    }
  }) %>% unlist -> groups
  
  lapply(conds, function(x){
    as.integer(str_sub(x, -1, -1))
  }) %>% unlist -> samples
  
  conds_tbl <- tibble(!!join_by:=conds, day=days, type=types, group=groups, sample=samples)
  tib %>% left_join(conds_tbl, by= join_by_str ) %>% return
}