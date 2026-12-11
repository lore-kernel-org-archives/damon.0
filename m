Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958621;
	b=oe2tidAsyVJMXtb6Hj7z610Ck6y63ykMdqo02JSqkQHUVId2zMVr/xAyWuYBMJNX6uAQ
	 qEp8os28TnMgxQSB1HlIJWl/aCz/kLqISF5ZBaKcPz6ckLC7wXrBoejspDT3X/IpVcJbg
	 Xp3kiFw5VRtOeGgvq7OQKCVd0r06BOdOQhtE9CMUIG59epbiuWrv/QA8o0adnAiTKHSDe
	 +rfDuxshBoUuQ2JHgTwbceJOcWrhhLghqguHte9pJmBJ3tjE/1wVaDb+/QwXZNIf9OsUP
	 zpWx2U2NWQlaImMY+pkeTD0JisLYjcalzWRdllhlD3JzF0XtXWNa6GcQFMsNmd2koIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958621;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=0yBRxNABSY6HR//efjx10LFneLX+9DafeoREEfEYHBI=;
	b=XehM3mhaaNW92MXFjX3kB7Zpd4C3iB909cf1RYzEeHFM3MbTppZkHo4XZPGUkJIMhA4y
	 6jRx/L10C9UJMM8bUZ/0V1chRz1BgAnCPB1FBK1d6jpXzvcljBerTWgfYvd1rriFmd2/9
	 SecrHTIOWCs4veX9zSt+l/C8gk5/c/OhC1UGBMvWVXpMS4pCcfQWHypyX+/IzkhBHI970
	 EHadnabSFjtkfNbU6VgptK2WmiQZT62GgK6maEi5aSAX4hsolY8b8zHLai9bA/4qi5Lmv
	 Lb6iqaCJwHpmIKY7rasW66o9Ebvg8QDrS8dKGTb+ToHkFz2X5YgmAi1ACNGCLo87FUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oNOV8ATT;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C99C606A31A
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 03:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C99C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oNOV8ATT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=0y
	BRxNABSY6HR//efjx10LFneLX+9DafeoREEfEYHBI=; b=oNOV8ATT7YoUe91sN8
	5qG5V6zESxuMRmGTB8a6kj+N+EJObOiVoZx/yVs0GIUuTJljMK6lK/4JIdCikRyW
	OjEtqGJmYScSNpZFAxzGZVBSkV5pM1OqvHkEAFwEGMs8zl567l/LGhY77uSMRgR4
	FbPt1sDwRrOKDuj3S+yk+4dPk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD339ddaRtr4znhOw--.27094S4;
	Fri, 11 Dec 2026 11:09:33 +0800 (CST)
From: liujinlong176@163.com
To: SeongJae Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v3 2/5] mm/damon/core: fix 32-bit overflow in intervals score
Date: Fri, 11 Dec 2026 11:09:11 +0800
Message-Id: <20261211030914.2026084-3-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211030914.2026084-1-liujinlong176@163.com>
References: <20261211030914.2026084-1-liujinlong176@163.com>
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
X-CM-TRANSID:_____wD339ddaRtr4znhOw--.27094S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFW8tF48Zw4xtryxAr15twb_yoW8tryfpF
	4fGr1Ykr4Iv343Za1Fva4xX3W5Cry8WanxCas3twn7Za1Y93WF9FW8Jw1YyFs8Ar97X3WY
	g39Fyry2yayqqaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jvtCwUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5w4XKmsbaW7mpQAA3g

From: liujinlong <liujinlong@kylinos.cn>

damon_get_intervals_score() accumulates the access events of the regions
by multiplying each region size by the number of aggregation samples, in
unsigned long.  The product exceeds 2^32 once a region is larger than
about 200 MB, with the default 20 samples per aggregation interval.

The wrapped counts make the score wrong, so the auto-tuning selects the
next monitoring interval from values that do not match the access
pattern.

Accumulate in u64, and use div_u64() and div64_u64() for the divisions.
mul_u64_u64_div_u64() is not used because it can raise a #DE on x86_64.

Fixes: f04b0fedbe71 ("mm/damon/core: implement intervals auto-tuning")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index dad66a02d9cd..101d2ccef462 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2479,20 +2479,21 @@ static unsigned long damon_get_intervals_score(struct damon_ctx *c)
 {
 	struct damon_target *t;
 	struct damon_region *r;
-	unsigned long sz_region, max_access_events = 0, access_events = 0;
-	unsigned long target_access_events;
+	unsigned long sz_region;
+	u64 max_access_events = 0, access_events = 0;
+	u64 target_access_events;
 	unsigned long goal_bp = c->attrs.intervals_goal.access_bp;
 
 	damon_for_each_target(t, c) {
 		damon_for_each_region(r, t) {
 			sz_region = damon_sz_region(r);
-			max_access_events += sz_region * c->attrs.aggr_samples;
-			access_events += sz_region * r->nr_accesses;
+			max_access_events += (u64)sz_region * c->attrs.aggr_samples;
+			access_events += (u64)sz_region * r->nr_accesses;
 		}
 	}
-	target_access_events = max_access_events * goal_bp / 10000;
+	target_access_events = div_u64(max_access_events * goal_bp, 10000);
 	target_access_events = target_access_events ? : 1;
-	return mult_frac(access_events, 10000, target_access_events);
+	return div64_u64(access_events * 10000, target_access_events);
 }
 
 static unsigned long damon_feed_loop_next_input(unsigned long last_input,
-- 
2.25.1

