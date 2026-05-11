local pegasus = require 'pegasus'

local server = pegasus:new({port='9090'})

server:start(function (request, response)
  local query = request.querystring
  if query then
    local target_url = query and query.url
    if target_url then
      os.execute("pkill -9 -f yt-dlp_linux || true")
      os.execute("pkill -9 -f ffmpeg || true")

      local cmd = string.format(
        "( ./yt-dlp_linux -f bestaudio -o - '%s' | ffmpeg -re -i pipe:0 -acodec libmp3lame -b:a 128k -f mp3 icecast://source:hackme@localhost:8000/live ) &",
        target_url
      )
      -- 実行！
      os.execute(cmd)
      response:statusCode( 302, "ok")
    end
  end
end)