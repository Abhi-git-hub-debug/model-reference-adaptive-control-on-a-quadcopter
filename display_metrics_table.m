function display_metrics_table(metrics)
    % Display metrics in a formatted table
    
    fprintf('\n');
    fprintf('=============================================\n');
    fprintf('        PID CONTROLLER PERFORMANCE METRICS   \n');
    fprintf('=============================================\n\n');
    
    fprintf('TIMING METRICS:\n');
    fprintf('  Rise Time:           %8.3f s\n', metrics.rise_time);
    fprintf('  Settling Time:       %8.3f s\n', metrics.settling_time);
    fprintf('  Peak Time:           %8.3f s\n', metrics.peak_time);
    
    fprintf('\nERROR METRICS:\n');
    fprintf('  Overshoot:           %8.2f %%\n', metrics.overshoot);
    fprintf('  Steady-State Error:  %8.4f rad\n', metrics.steady_state_error);
    fprintf('  Max Error:           %8.4f rad\n', metrics.max_error);
    fprintf('  RMSE:                %8.4f rad\n', metrics.rmse);
    
    fprintf('\nINTEGRAL ERROR METRICS:\n');
    fprintf('  IAE:                 %8.4f\n', metrics.iae);
    fprintf('  ISE:                 %8.4f\n', metrics.ise);
    fprintf('  ITAE:                %8.4f\n', metrics.itae);
    
    fprintf('\nCONTROL EFFORT METRICS:\n');
    fprintf('  Max Torque:          %8.3f N·m\n', metrics.max_torque);
    fprintf('  Control Effort:      %8.3f\n', metrics.control_effort);
    fprintf('  Control Variation:   %8.3f\n', metrics.control_variation);
    
    fprintf('=============================================\n\n');
end