# hanssi-audio

Public audio for the Hanssi app (podcast episodes), served by GitHub Pages:

    https://hanescargot.github.io/hanssi-audio/podcasts/<file>.mp3

Add an episode:

    ./add.sh ~/Downloads/episode1.mp3        # copies, commits, pushes, prints the address

Then paste the address into the admin dashboard (앱 팟캐스트 → 회차 → 주소로 넣기).
Pages takes about a minute to publish a new file.

Limits: 100 MB per file (GitHub), about 1 GB for the whole site and
100 GB of downloads a month (GitHub Pages guidance).
