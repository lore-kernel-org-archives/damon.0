Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311943;
	b=GLKdFo3mSh1soCq3DeMsO1Z+ZWt5mMBvlIGyLaY7O4sghhH3DqAq/D1NjyphzBDDPctB
	 9n8Cj8IzXD7rs0uoXLEeEvacyonElKztmgJtHS/nbiSnv+NDmO4qmEoZjw4kKXU7RUsIP
	 zttKw2umQBWtklaqo3KzDiBCfyLo0bveRkIS7bqXeuAl75Ppizhq2xPvTtPV3qI+KbXkY
	 qCKWMWiT+gS9fKfh+6pdcIRDwY7h8fL/DgUr+7r0ampid5QpKyY+GFGylsO8WjiVND2Ng
	 IFtweNbfeWxS9jOQFD2G7R+zvDbeCaNwgEiEFMa+ci/F62yJDNG7BO9snu1hVnjEeVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311943;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2A+b4UIgOuBXrBqAdSi2H33BGSMxCqbSCkNWA0NmqeU=;
	b=OgJ3Hzlq4OhjL6tvSLsSgQRwT8BT5ueKyelR3k/+V5zU0Bg+J4RqtZOHP4rgdF1hDc2j
	 ryH7WajcNowCNZgGQnAr+Q1TW22IOGAYDg1ahy3rbisKWFpl8HNKTZmW8XtPoGiAvD6g4
	 Z0ED/avHILIxBHCjTCSKzNCcAJzdI6uCitu7vkS9qqiRe3z8XCDumJu+FQdgLQGgI1X5W
	 NeskX6HNMpI2JhdtRAIQkRsh/ml8h903CaJKs8YXruq7sHWOp3g3CsJddRPh+h8ERzTzb
	 4Ehscw/RJToocyejFVNf/x+xayR8SlGgr9tmr+EhlhTDUPxxZdA0xCqImk6X5WwRvUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOjkqf7K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C01606A322;
	Thu,  3 Dec 2026 15:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOjkqf7K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B59D71F00893;
	Thu,  3 Dec 2026 15:32:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311942;
	bh=2A+b4UIgOuBXrBqAdSi2H33BGSMxCqbSCkNWA0NmqeU=;
	h=From:To:Cc:Subject:Date;
	b=LOjkqf7KyTgx+QCMoNjsku4Rqv6IvLxoHof8z06W8xCMhoMg8wyCY674Dc9EnK2JP
	 lszEPzpx7UXl2pKn+IzRC7FrJ0EYZDuWsgFLlP9YASW6qX9/4wPrCHvlIPasWvk9HO
	 GfSlI/eXLOYiE/z5MRNJdqFY9r7Vx0ObUOcpkXEJ18s9OPYg5KDntaNfoQtYAyMGDs
	 07kdyqvtux+hiKo+aDealTZN3lQ2ovmp2bYAaRgP0lWWN31vc/sJAAHi5w1v1r+YzL
	 SZExw7PPzL37gFpq0R9XUJJbtsbUhCWUThwMLRuOTpl0h7DnA5/2PCuIcSPzjuJ3Fz
	 GDQDEDeAldP3w==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	damon@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 0/2] mm/damon: cleanup memcg_path_leak selftest and fix DAMON_RECLAIM age_ms
Date: Thu,  3 Dec 2026 07:32:12 -0800
Message-ID: <20261203153215.733163-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Cleanup sysfs_memcg_path_leak to consistently use check_dependencies()
helper, via patch 1.  Fixup DAMON_RECLAIM age_ms parameter to use age_ms
DAMOS filter to properly work in the intervals auto-tuning mode.

This is a batched reposting of separately posted and reviewed patches
for being merged into the mm.git.  Refer to changelog on each patch for
changes that were made before this reposting.

Arijit Desai (1):
  mm/damon/reclaim: use age_ms filter for min_age

Enze Li (1):
  selftests/damon/sysfs_memcg_path_leak: use common check_dependencies()

 mm/damon/reclaim.c                             | 18 ++++++++++++++----
 .../selftests/damon/sysfs_memcg_path_leak.sh   |  8 +++-----
 2 files changed, 17 insertions(+), 9 deletions(-)


base-commit: 1a7610248a3802e38124ce66b07eef12277be9a0
-- 
2.47.3
