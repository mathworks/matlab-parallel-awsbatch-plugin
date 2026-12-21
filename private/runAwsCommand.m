function [status, result] = runAwsCommand(cmd, varargin)
%RUNAWSCOMMAND Run an aws command.

% Copyright 2026 The MathWorks, Inc.

cmd = ['aws --no-cli-pager --no-cli-auto-prompt --color off --output json ', ...
    sprintf(cmd, varargin{:})];
[status, result] = system(cmd);

% Remove common ANSI escape sequences
result = regexprep(result, '\x1B\[[0-9;]*[A-Za-z]', '');

end
