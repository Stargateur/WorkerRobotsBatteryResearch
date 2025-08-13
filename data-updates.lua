local i = 1
while true do
  local technology = data.raw.technology["worker-robots-speed-" .. i]

  if not technology then
    break
  end

  local prerequisites = {}
  for j, prereq in ipairs(technology.prerequisites) do
    prerequisites[j] = string.gsub(prereq, "speed", "battery")
  end

  data:extend({
    {
      type = "technology",
      name = "worker-robots-battery-" .. i,
      icon_size = 128,
      icon = "__WorkerRobotsBatteryResearch__/graphics/worker-robots-battery.png",
      effects = {
        {
          type = "worker-robot-battery",
          modifier = settings.startup["worker-robots-battery-research-scale"].value * (1 + math.floor((i - 1) / 2)),
        }
      },
      prerequisites = prerequisites,
      unit = technology.unit,
      max_level = technology.max_level,
      upgrade = technology.upgrade,
    }
  })

  i = i + 1
end
