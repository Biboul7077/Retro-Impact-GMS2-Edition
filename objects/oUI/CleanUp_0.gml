var _arrayLen = array_length(menuPages);

for (var i = 0; i < _arrayLen; ++i) {
    ds_grid_destroy(menuPages[i]);
}