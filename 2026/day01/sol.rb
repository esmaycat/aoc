(a=$<.map &:to_i).sort_by!{a.count _1}
[-3,0].map{p eval a.uniq[_1,3]*?*}