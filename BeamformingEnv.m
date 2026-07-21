classdef BeamformingEnv < rl.env.MATLABEnvironment
    properties
        Data % Feature matrix
        Labels % Target labels
        CurrentIndex = 1
        NumSamples
    end

    methods
        function obj = BeamformingEnv(features, labels)
            % Define observation and action spaces
            obsInfo = rlNumericSpec([24 1]);
            obsInfo.Name = 'Observation';

            actInfo = rlFiniteSetSpec(1:8); % 8 beams
            actInfo.Name = 'BeamIndex';

            obj = obj@rl.env.MATLABEnvironment(obsInfo, actInfo);

            obj.Data = features;
            obj.Labels = labels;
            obj.NumSamples = size(features, 1);
        end

        function [Observation, Reward, IsDone, LoggedSignals] = step(obj, Action)
            LoggedSignals = [];
            % Check if prediction is correct
            % Action is 1-8, Labels are 1-8
            if Action == obj.Labels(obj.CurrentIndex)
                Reward = 8;
            else
                Reward = -1;
            end

            % Move to next sample or wrap around
            obj.CurrentIndex = obj.CurrentIndex + 1;
            if obj.CurrentIndex > obj.NumSamples
                obj.CurrentIndex = 1;
            end

            % Classification is typically a 1-step episode
            IsDone = true;
            Observation = obj.Data(obj.CurrentIndex, :)';
        end

        function Observation = reset(obj)
            % Randomize start for training variety
            obj.CurrentIndex = randi(obj.NumSamples);
            Observation = obj.Data(obj.CurrentIndex, :)';
        end
    end
end