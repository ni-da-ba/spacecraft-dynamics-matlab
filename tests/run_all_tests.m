function run_all_tests()
%RUN_ALL_TESTS Execute the complete deterministic validation suite.
    repository_root = fileparts(fileparts(mfilename('fullpath')));
    addpath(genpath(repository_root));

    fprintf('Running two-body tests...\n');
    test_two_body();
    fprintf('Running ground-track tests...\n');
    test_ground_track();
    fprintf('All spacecraft-dynamics tests passed.\n');
end
