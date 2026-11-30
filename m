Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796075655;
	b=Qt+D/ZNQXOiPC/YPmb4SFDeOImAypInECzs8t3F1it/0vog/QVcAZYlOq4ufqbI+8mZV
	 /uQHueXT5LiyZ/emBw4fi6ex1K5obiop+YQACwXU0ufjO5g+2QSYQ3A+TSU592hWqFWuo
	 OKdcuz6EOd0ruzmteca1G9kHPybq1TvNHdA17nm+9tM5uyXNGgeUQ8+CPiBIaltXxa0iF
	 YGT++j5q0QuPfX6A5YT7iwPnXLmBSJnYcMF9LPU+W0YZnikaNZ8+3r/UtBlQtntogd7g3
	 HKLIB985a3lRHajr2hxX5/jguE7/VbpPOuehYpyRwjKN9PP0rggsl4K2+g/d5in7TGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075655;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ylhqx+eLMYmSFKojX+LMWuoVeOpicGCnsLUVEp7kLXE=;
	b=wAmvfQm6HiDwK+zDpOJSZ7fkp6rM5VOU0wWH/cRVlYAT46biStgbk9MJjeHZ62JI7A3H
	 ywhYJunPN3GHBma/8TE7ax9kw5L1CwLWGTVoNzoLJbGl4VDu9RwzmLYRk9TCCoC4qaYHa
	 SSaakj3dEDwXFmr9ICHnhy8iEnS4sD0Z9JD86PhgkcXvxCuGaxgdpFXth/nfbew+IBnL9
	 RgPjsXpwOsjOzQMW2ALTuG6NJ1WWiv2HtDKoOe/Sp0oJx/OV9PlX9+gU9soIpWudu1XVE
	 YnQFx7U/Ph1PtKDkn5DijJxlpYKiXQMqC8m5CKowveuog8kzEB2AoT3747BOtxWC8MQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQUvgc32;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27BB606A320
	for <damon@lists.linux.dev>; Mon, 30 Nov 2026 21:54:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQUvgc32
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796075654;
	b=nXFoBOiZMCA3EMxT0XAvdIAFDkiwEMfTN+Nctm+U+hlOIWIJRhdgjuKMqpEePtt3gsIU
	 4a7Zh4SOJHjWlph6y2W7oFKdDIKNPeHVDfrez6Kq7MrgU5wYgIPjkfEhLw3a9VEt7IWuF
	 Zz/HryqYia+ObB9bxY8EVj5+gItLdSiyEQfVVhRgS5UmMCSj/04db+IZZNWqScD4MV0gu
	 XiPTD3Y+CR3Saoa73JUpFZYFDIK6rHtGbQ4jPAdaJN41wlCjq0thDgV8+958Kma5guB49
	 LbgOd6VLiq9WDj1/TWWqWAS7RZ6eCYutZgeOnmXGrB6HyJWkUrMpBgtiedIOB5XqHIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796075654;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ylhqx+eLMYmSFKojX+LMWuoVeOpicGCnsLUVEp7kLXE=;
	b=KPVPuQ9hEX0Cg+khjxsAg+2RPl0vTKrZlRcRt37VZt+ONN9H5rhLJY9Ekl8Rc0MG/mHH
	 1KpTMc0ilCn3PABs/qRWHQnXMzO9bFT7EOYyE3mjeDsYdFbOlxvs1h1PexmoD+DYCy0Q0
	 FZzqo4dUk2t0thTEMZG8ShQeA92lavvlJNZ3JpwMBtTwr3nXn/p+413LFn/EGH8etoIKA
	 cevSN/eLhblB9RHeb6fQNlTHZAFJCmZ5WhCfHpTpxRdsN37YW0N0A28DF/LSU6LKDryhS
	 vturSjWrrC/A1GyOGslsFQ068/fMqvdKLPa17LP5JaLK+VFJ8gllfEXZZJGbj2h6iBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3F7A01F000C1;
	Mon, 30 Nov 2026 21:54:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075654;
	bh=ylhqx+eLMYmSFKojX+LMWuoVeOpicGCnsLUVEp7kLXE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=KQUvgc32vt9jDW94pcpA3tJbtpeoQtXRUDtCvDZbsdf2SQbTDwjt4GHc13p51QJtL
	 EfMjNfjJe+AUcFAiKME82M3CeutT4mZnbAlFv+4RBLKIxMURv7LM8a/dIHgDYTJZ5U
	 FU6CE3/MaWICzWFb0pJSvJd6rboB05LiOuo6RZY6DKsS6G7Akti1cWkKTRAUEbvbQS
	 qe7PxxHKp6EbIJTOPsA2o3DYTX0NGstyQWykiffz2s5gCOnOLsFZACVtKuKZRit3mJ
	 nq0u9YYRK9adUkZMAZb9FUSZ0KZ5EfaoDeaWdpC5QWwhvsHRHHwkWyP1j0crIRtCy4
	 B0T0U+lldL+nw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C4BDC4E9FE;
	Mon, 30 Nov 2026 21:54:09 +0000 (UTC)
From: Arijit Desai via B4 Relay <devnull+arijit.desai.crusoe.ai@kernel.org>
Date: Mon, 30 Nov 2026 21:53:45 +0000
Subject: [PATCH] mm/damon/reclaim: use age_ms filter for min_age
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-damon-reclaim-age-ms-v1-1-595659163211@crusoe.ai>
X-B4-Tracking: v=1; b=H4sIAGjwDWsC/yXMywqDQAyF4VeRrBvIWKzYVyldzCVqxBnLpC2C+
 O6O7fKDc/4NlLOwwr3aIPNXVJZUYC4V+NGmgVFCMdRU34y5EgYbl4SZ/Wwloi2DqEjUdn3jHVM
 wUK6vzL2sv+zj+bd+3MT+fbZg3w9H9zgxeAAAAA==
X-Change-ID: 20261130-damon-reclaim-age-ms-0079f5cbe0d1
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org, 
 Arijit Desai <arijit.desai@crusoe.ai>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796075649; l=5093;
 i=arijit.desai@crusoe.ai; s=20261130; h=from:subject:message-id;
 bh=LdF+QuirIhJzIn3yy0UgtjQsetGFQ6EAujPWgFqD3GY=;
 b=LHhd6xA1kS4LmVCRmqnqABInyQJalxWWuiJPWOY4dBFAQubnW6yWX44zvW3Q53iaD9Yk7WuRD
 O8/6X8KlEVKBSQN73b8OS3Fe1XKb37zWuutxVzllkENuq6psh9FyAsq
X-Developer-Key: i=arijit.desai@crusoe.ai; a=ed25519;
 pk=fhZ7RksdC2CoJKc9JE6T3wo7VKQBq4PybPWqWa0K248=
X-Endpoint-Received: by B4 Relay for arijit.desai@crusoe.ai/20261130 with
 auth_id=1704
X-Original-From: Arijit Desai <arijit.desai@crusoe.ai>
Reply-To: arijit.desai@crusoe.ai
Content-Transfer-Encoding: 7bit

From: Arijit Desai <arijit.desai@crusoe.ai>

DAMON_RECLAIM converts its min_age parameter (in microseconds) into
DAMOS min_age_region, which is in aggregation intervals, once when the
parameters are applied.  When autotune_monitoring_intervals is enabled,
the conversion uses the initial 100 ms aggregation interval, but the
auto-tuning soon grows the interval.  The region age threshold therefore
stays at the same number of aggregation intervals while each interval
becomes much longer.  For the default min_age of 120 seconds, the
threshold becomes 1,200 aggregation intervals, which is about 2.5 hours
once the aggregation interval grows to about 7.5 seconds.  As a result,
DAMON_RECLAIM reclaims almost nothing in that setup.

Use a DAMOS_FILTER_TYPE_AGE_MS filter that rejects regions younger than
min_age instead, and set min_age_region to zero.  The filter compares
the region age converted with the current aggregation interval, so it
stays correct while the intervals change.  For fixed intervals, the
behavior is unchanged.  Regions rejected by the filter are not charged
to the quota and do not count as tried regions.

Keep accepting any min_age, as before.  If min_age is smaller than a
millisecond, add no filter, so every region is old enough.

Tested on a 16 vCPU / 62 GiB VM with a cold anonymous buffer plus 1 GiB
of hot anonymous memory, autotune_monitoring_intervals=Y, min_age=120 s
and watermarks forced active:

  kernel     cold buffer  10 min result
  unpatched  8 GiB        no region tried, nothing paged out
  unpatched  48 GiB       no region tried, nothing paged out
  patched    48 GiB       nothing paged out before 181 s, then
                          steady pageout (~1 GiB swapped out by
                          600 s, limited by the time quota)

The same age_ms filter based min_age was also tested with a DAMOS
pageout scheme set up via the DAMON sysfs interface, on a vLLM CPU
inference workload (3B model, 32 concurrent users, intervals
auto-tuning, min_age 120 s, 4 runs per setup).  Compared to no DAMON,
it reduced the vLLM worker's resident memory by about 1.8 GiB (of
18.4 GiB), at a cost of 0.2% output throughput and 0.3% inter-token
latency.  With the classic LRU instead of MGLRU, it reduced 1.55 GiB at
0.1% throughput and 0.1% latency cost.  The same scheme with min_age
converted to aggregation intervals once, as DAMON_RECLAIM does now,
reduced only 0.06 GiB.

The DAMON kunit tests pass.

An AI coding assistant (Claude Code) helped write this patch and the
changelog, and ran the tests above.  I reviewed the change and the
test results.

Link: https://lore.kernel.org/20261121015324.83753-1-sj@kernel.org
Signed-off-by: Arijit Desai <arijit.desai@crusoe.ai>
---
 mm/damon/reclaim.c | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/mm/damon/reclaim.c b/mm/damon/reclaim.c
index a84cea070..f46822656 100644
--- a/mm/damon/reclaim.c
+++ b/mm/damon/reclaim.c
@@ -164,7 +164,7 @@ DEFINE_DAMON_MODULES_DAMOS_STATS_PARAMS(damon_reclaim_stat,
 static struct damon_ctx *ctx;
 static struct damon_target *target;
 
-static struct damos *damon_reclaim_new_scheme(unsigned long aggr_interval)
+static struct damos *damon_reclaim_new_scheme(void)
 {
 	struct damos_access_pattern pattern = {
 		/* Find regions having PAGE_SIZE or larger size */
@@ -173,8 +173,8 @@ static struct damos *damon_reclaim_new_scheme(unsigned long aggr_interval)
 		/* and not accessed at all */
 		.min_nr_accesses = 0,
 		.max_nr_accesses = 0,
-		/* for min_age or more micro-seconds */
-		.min_age_region = min_age / aggr_interval,
+		/* min_age is applied via a DAMOS_FILTER_TYPE_AGE_MS filter */
+		.min_age_region = 0,
 		.max_age_region = UINT_MAX,
 	};
 
@@ -227,7 +227,7 @@ static int damon_reclaim_apply_parameters(void)
 		goto out;
 
 	err = -ENOMEM;
-	scheme = damon_reclaim_new_scheme(attrs.aggr_interval);
+	scheme = damon_reclaim_new_scheme();
 	if (!scheme)
 		goto out;
 	damon_set_schemes(param_ctx, &scheme, 1);
@@ -249,6 +249,23 @@ static int damon_reclaim_apply_parameters(void)
 		damos_add_quota_goal(&scheme->quota, goal);
 	}
 
+	/*
+	 * Reject regions younger than min_age.  Use an age_ms filter rather
+	 * than min_age_region, because the latter is in aggregation intervals
+	 * and becomes wrong once intervals auto-tuning changes the aggregation
+	 * interval.  Keep the old behavior of accepting any min_age; values
+	 * smaller than a millisecond make every region old enough.
+	 */
+	if (min_age >= USEC_PER_MSEC) {
+		filter = damos_new_filter(DAMOS_FILTER_TYPE_AGE_MS, true,
+				false);
+		if (!filter)
+			goto out;
+		filter->range_min = 0;
+		filter->range_max = min_age / USEC_PER_MSEC - 1;
+		damos_add_filter(scheme, filter);
+	}
+
 	if (skip_anon) {
 		filter = damos_new_filter(DAMOS_FILTER_TYPE_ANON, true, false);
 		if (!filter)

---
base-commit: 7d1a16abe4cc5dccd21e3d6262e44433a5885d27
change-id: 20261130-damon-reclaim-age-ms-0079f5cbe0d1

Best regards,
--  
Arijit Desai <arijit.desai@crusoe.ai>


