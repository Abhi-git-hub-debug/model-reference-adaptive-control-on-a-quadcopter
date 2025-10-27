function simulink_performance()
    % Analyze Simulink PID Performance
    
    % Clear previous data
    clearvars -except time_data error_data torque_data phi_data ref_data
    close all;
    
    % Run simulation
    fprintf('Running simulation...\n');
    sim('PID_model');
    
    % Check if data exists - FIXED CONDITION
    if ~exist('time_data', 'var') || ~exist('error_data', 'var') || ...
       ~exist('torque_data', 'var') || ~exist('phi_data', 'var') || ...
       ~exist('ref_data', 'var')
        
        fprintf('ERROR: To Workspace data not found.\n');
        fprintf('Make sure To Workspace blocks are configured with these variable names:\n');
        fprintf('  - time_data\n');
        fprintf('  - error_data\n');
        fprintf('  - torque_data\n');
        fprintf('  - phi_data\n');
        fprintf('  - ref_data\n');
        return;
    end
    
    % Extract data from To Workspace blocks - FIXED EXTRACTION
    time = time_data.Time;  % Use .Time for Timeseries objects
    error_signal = error_data.Data;
    torque = torque_data.Data;
    phi = phi_data.Data;
    ref = ref_data.Data;
    
    % Calculate performance metrics
    metrics = calculate_performance_metrics(time, phi, ref, torque, error_signal);
    
    % Plot results with metrics
    plot_performance_with_metrics(time, phi, ref, torque, error_signal, metrics);
    
    % Display metrics in command window
    display_metrics_table(metrics);
end

simulink_performance;