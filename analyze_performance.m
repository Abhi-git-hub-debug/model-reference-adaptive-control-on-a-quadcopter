function analyze_performance_with_uncertainty(t, phi, phi_ref, torque)
    error = phi_ref - phi;
    
    % Standard metrics
    settling_time = calculate_settling_time(t, phi, phi_ref);
    overshoot = calculate_overshoot(phi, phi_ref);
    steady_state_error = mean(error(end-100:end));
    
    % Robustness metrics
    max_error = max(abs(error));
    rmse = sqrt(mean(error.^2));
    control_effort = sum(torque.^2) * (t(2)-t(1));
    
    % Disturbance rejection metrics (look at error during disturbances)
    disturbance_period1 = t >= 5 & t < 6;
    disturbance_period2 = t >= 8 & t < 9;
    disturbance_period3 = t >= 11;
    
    if any(disturbance_period1)
        error_dist1 = max(abs(error(disturbance_period1)));
    else
        error_dist1 = 0;
    end
        
    fprintf('\n');
    fprintf('=============================================\n');
    fprintf('PID Performance with Uncertainty\n');
    fprintf('=============================================\n');
    fprintf('Standard Metrics:\n');
    fprintf('  Settling Time (2%%): %.3f s\n', settling_time);
    fprintf('  Overshoot: %.2f%%\n', overshoot);
    fprintf('  Steady-state Error: %.4f rad\n', steady_state_error);
    fprintf('Robustness Metrics:\n');
    fprintf('  Max Tracking Error: %.4f rad\n', max_error);
    fprintf('  RMS Error: %.4f rad\n', rmse);
    fprintf('  Control Effort: %.3f\n', control_effort);
    fprintf('Disturbance Rejection:\n');
    fprintf('  Max error during disturbance 1: %.4f rad\n', error_dist1);
end



function settling_time = calculate_settling_time(t, phi, phi_ref)
    % Calculate 2% settling time
    error = phi_ref - phi;
    settling_threshold = 0.02 * max(abs(phi_ref));
    
    % Find when error enters and stays within threshold
    within_threshold = abs(error) <= settling_threshold;
    
    % Find the first index where it stays within threshold for at least 0.2s
    settle_index = [];
    for k = 1:length(t)-20  
        if all(within_threshold(k:k+20))
            settle_index = k;
            break;
        end
    end
    
    if isempty(settle_index)
        settling_time = NaN;
        fprintf('System did not settle within 2%% tolerance\n');
    else
        settling_time = t(settle_index);
    end
end

function overshoot = calculate_overshoot(phi, phi_ref)
    % Calculate percentage overshoot
    if max(phi_ref) > 0
        max_response = max(phi);
        steady_state = phi_ref(end);
        if max_response > steady_state
            overshoot = (max_response - steady_state) / abs(steady_state) * 100;
        else
            overshoot = 0;
        end
    else
        overshoot = 0;
    end
end