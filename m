Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311943;
	b=G2zOAetT6luTTUdk++6VilhNAzNYTLT92HmSaBcnt/blf1I4gdrvC0eSYkarhnaHR3SW
	 mijRxIaYkfpuunN/oRZE37B9EbCW6eLwjOW7d2Tengd9hZe1lHG4E07E07okPHCZBD7rO
	 XrCAaa52F1z2MadfOTpaBX72wnNlkXDzyP+S20JEhsOPNBW1PXo1WlzFPzzurmLIiFD9b
	 gx09ZFKQW1IV5fxgl9Ll02nIFOm+Mw1v+5ZsyqwMmRvrjpZs1bwqEVu+JRcHzWaxfPgRj
	 tfkEhBqf3aATF82h16YbzyRcBwB4yZfR3XMr0lVVPvdFDu4eocGIXZxhgYNNmqHFR7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311943;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JLdVPgiBvyWNQmJ6HfisKHoduN6noGi2U6qiDC97R/s=;
	b=AR8+hCZwHpa26jNkzz2eY0mXCRyjpXhaB6H8gV72Fp3vpLDvaVLHR/jZKpBZBkhfXUbN
	 CNhQXBQ3zaYew1h8itJytSAzAKCFuFrJpBFzjYRV0WmxrRyw1y3F+3Ab66vXnUH4lAfzt
	 yQmYtYJ+7MXYW5oATcgqerq0BgqGEXQ75MWrTTBM32GV/vkYloKfL2evEig6w2pOFz5m4
	 LQrm+UkGpQYG0MI5XLmX8tPb92T5pT5q569w7nKb/2qZ/CGCRotFi7gavvEWfkN/MREy3
	 EnvKLOaoYQw8yXum0THYagFXtYE0OdO/jMJ8Npar/0FPKcSkyOWpGplGYkiqCaVOAFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YqVJV9uK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D8A7606A322;
	Thu,  3 Dec 2026 15:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YqVJV9uK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15D7F1F00898;
	Thu,  3 Dec 2026 15:32:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311943;
	bh=JLdVPgiBvyWNQmJ6HfisKHoduN6noGi2U6qiDC97R/s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YqVJV9uKNihLS8X9FDnA5XfFSNOGXSP0GzKmWH4+d9nfQIIdi9SLTEFHZimxO+MgP
	 xkMSlxf0dsy+sWv3gTQNZHnlUCnhYkA98SFpEoLOVdzbHLDJ6fPtW49QZ9vhlkvfeO
	 imOEHoSIHO1jvgjGhJtcX85f3nEA6XJ2r2vKlrO5ENk+Rmpr3jnoQQM9TDubIHzUd0
	 lqBgyRPF0Al6TYcf1l+6iEMfkXQ/MdSWJrytp6ta4EPiTb9Kfq3/o+LbwNKMbslDI9
	 4x1p9W+L8x8EP3MHwYERGUafZrJI6F/3uxxx0A2ZwtQNx0XU8Rby5Yi9V6hETziOJP
	 p+wYVhJ7zFn0Q==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Enze Li <lienze@kylinos.cn>,
	SJ Park <sj@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	damon@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 1/2] selftests/damon/sysfs_memcg_path_leak: use common check_dependencies()
Date: Thu,  3 Dec 2026 07:32:13 -0800
Message-ID: <20261203153215.733163-2-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203153215.733163-1-sj@kernel.org>
References: <20261203153215.733163-1-sj@kernel.org>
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

From: Enze Li <lienze@kylinos.cn>

The sysfs_memcg_path_leak test is the only DAMON selftest shell script
that does not source _common.sh.  Instead it open-codes the root
permission check that check_dependencies() already provides.

Source _common.sh and call check_dependencies() to drop the duplicate.

Signed-off-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: SJ Park <sj@kernel.org>
Signed-off-by: SJ Park <sj@kernel.org>
---
Changes from v1
- v1: https://lore.kernel.org/20261129020003.45921-1-enze.li@linux.dev
- Collect R-b: from SJ.
- Rebase to the lates mm-new.

 tools/testing/selftests/damon/sysfs_memcg_path_leak.sh | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/damon/sysfs_memcg_path_leak.sh b/tools/testing/selftests/damon/sysfs_memcg_path_leak.sh
index d407dddb879e..23e4940d7843 100755
--- a/tools/testing/selftests/damon/sysfs_memcg_path_leak.sh
+++ b/tools/testing/selftests/damon/sysfs_memcg_path_leak.sh
@@ -1,14 +1,12 @@
 #!/bin/bash
 # SPDX-License-Identifier: GPL-2.0
 
+source _common.sh
+
 # Kselftest framework requirement - SKIP code is 4.
 ksft_skip=4
 
-if [ $EUID -ne 0 ]
-then
-	echo "Run as root"
-	exit $ksft_skip
-fi
+check_dependencies
 
 damon_sysfs="/sys/kernel/mm/damon/admin"
 if [ ! -d "$damon_sysfs" ]
-- 
2.47.3
