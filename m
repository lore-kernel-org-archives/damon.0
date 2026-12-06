Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580744;
	b=BNUXwm0fAY3EMMjPi9Lq38m0MSRmX4b7fTmtd6qVAo0CcxKXDd2idpBwkbC68bnS5u1M
	 14lmrNsNjO7fF8DnqK44TovkcYY3Y31aOa+/ZzDjde5+HiGmod/z4ARLzO6fkAS0lxEWX
	 MAwN8tZ/yBttihAvB4ncLY5I784fgkqVYyHT9zb2P7+GvLAMlgEzGCSalJicwD7P7Mq9b
	 bmnSPjqEQgJ4nZn2qMVfQ5E80hfliY28xZPAFxHbKC3pVDmofpgQsQJJ3qBdpNmyc5gCf
	 OuY+C8LzD0XtJRQbq54lHydivEv3mzopsz/507toYZZxRwMcJfn0Ht3iJo+lwgUGHOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580744;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=h+ZGh6UG013mb/pA05QHg6SmWJnyA770XYys9wZmwLQ=;
	b=kEjDAPPurzUWTu34h6rHKOWur9LCg4b9Mx0huewMl+pNNxnvPOjNcOwKoplvOAwv7RgY
	 X6axckYAZL7U0n9sE6EzzGjox7CuiCqP0W9U81GRG/Lkg9FpgTbFUxSvC306u6mMXjdEh
	 eAl3HoYaSl+m7BiYsWSo5MMBg/slpKJ4SfqvK3pCkXFH55niwxq2DAFkMC3/8oleBM0N5
	 kTHkp2Dft8/ihBEDViXD4RtSauRQJb5fm5F8ablE1y/NMiT5CgbL2aMBbwtDFzKhXmXwA
	 N5eqIKOJWVRlHCzh6NwzZMEtO7RKmke7yHZp/+KFOjkdeKyFfVNbeHm+x5up/cFZ3vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V01n1JhD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9DE3606A31F;
	Sun,  6 Dec 2026 18:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V01n1JhD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 322981F00A12;
	Sun,  6 Dec 2026 18:12:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796580744;
	bh=h+ZGh6UG013mb/pA05QHg6SmWJnyA770XYys9wZmwLQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V01n1JhDCw6myjmblgXmXUxMTNtqg9J7UWbP7yhxW0hWhtkC3B9K+y+tA//cmIfP7
	 P61tl5hzVcOCk2w4O0NnCSW2WKM/Cxm0YUw+SL7FvYmQUVGn13rOHSfO/x89W/VT2B
	 hDQ37YVxODx9ZPwEdj+rlCNCL9me+6aObKx2dMjD+cvFB+jrMqhsXjGv1HaOP6IboI
	 dSJSU0It98nrGX78BrmNmPmDki4VGlSjLSGecMHvjhTEzeBlbkQLPqdgvMWDN8XD90
	 vzqwTgP6v9cReevqiFNbzruR/LM9gVIq7Xau6RXRBySsPPB34JL9AJb5/aDr/2H+Yv
	 grrt8TylueX0A==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>,
	Aveline Noir <jm5905938@gmail.com>,
	Enze Li <lienze@kylinos.cn>,
	Lian Wang <lianux.mm@gmail.com>,
	SJ Park <sj@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	damon@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 2/3] selftests/damon/sysfs.sh: fix typos in test messages
Date: Sun,  6 Dec 2026 10:12:13 -0800
Message-ID: <20261206181216.85373-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206181216.85373-1-sj@kernel.org>
References: <20261206181216.85373-1-sj@kernel.org>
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

From: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>

Fix typos in the DAMON sysfs selftest failure messages:

  "invlid"   -> "invalid"
  "uinvalid" -> "invalid"

These strings are only printed when a test fails, but they are
user-visible, and the same function already uses "invalid input"
for the producer_state test.

No functional change.

Fixes: e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic tests for admin/reports/")
Signed-off-by: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: SJ Park <sj@kernel.org>
Signed-off-by: SJ Park <sj@kernel.org>
---
Changes from v1
- v1: https://lore.kernel.org/CADE88ABCCD135D3+20261204080240.374858-1-zhaozhengzhuo@uniontech.com
- Collect R-b: from SJ.
- Rebase to the latest mm-new.

 tools/testing/selftests/damon/sysfs.sh | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/damon/sysfs.sh b/tools/testing/selftests/damon/sysfs.sh
index 577953ee4e63..c8e88b6bef54 100755
--- a/tools/testing/selftests/damon/sysfs.sh
+++ b/tools/testing/selftests/damon/sysfs.sh
@@ -516,7 +516,7 @@ test_producer()
 	ensure_file "$producer_dir/report_type" "exist" "600"
 	ensure_write_succ "$producer_dir/report_type" "user_report" \
 		"valid input"
-	ensure_write_fail "$producer_dir/report_type" "foo" "invlid input"
+	ensure_write_fail "$producer_dir/report_type" "foo" "invalid input"
 
 	ensure_file "$producer_dir/producer_state" "exist" "600"
 	ensure_write_succ "$producer_dir/producer_state" "on" "valid input"
@@ -526,13 +526,13 @@ test_producer()
 
 	ensure_file "$producer_dir/addr_start" "exist" "600"
 	ensure_write_succ "$producer_dir/addr_start" 123 "valid input"
-	ensure_write_fail "$producer_dir/addr_start" foo "uinvalid input"
-	ensure_write_fail "$producer_dir/addr_start" "1.23" "uinvalid input"
+	ensure_write_fail "$producer_dir/addr_start" foo "invalid input"
+	ensure_write_fail "$producer_dir/addr_start" "1.23" "invalid input"
 
 	ensure_file "$producer_dir/addr_end" "exist" "600"
 	ensure_write_succ "$producer_dir/addr_end" 123 "valid input"
-	ensure_write_fail "$producer_dir/addr_end" foo "uinvalid input"
-	ensure_write_fail "$producer_dir/addr_end" "1.23" "uinvalid input"
+	ensure_write_fail "$producer_dir/addr_end" foo "invalid input"
+	ensure_write_fail "$producer_dir/addr_end" "1.23" "invalid input"
 }
 
 test_producers()
-- 
2.47.3
