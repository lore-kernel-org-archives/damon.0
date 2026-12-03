Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311944;
	b=XE8LPVAUnC+NbbDqusLQwzGhulx1BQ2/VOTQof/+lCEza1Ydg72lmdeyW/AZVcEJak6r
	 EC+RmZpNL+9tGsoWJt9Iq3gER2yNzc2p6S7Bzy9ORoE5gQ++uCe2F9Xh63O7WRUW12tuB
	 ji8TP0ejFXxvLaGTefTTr4JCEPKu5ROVH5fHZcOAItNUkG6900KOukoOJWwl4DkO9JLzQ
	 1AKlA2899wiYeJi0FwMq/f0ay4btPnjNhvzqzKWjCi96snnFTsCHJ4XIgmO2t+FyZZ0nl
	 8uBtd5Vwg+wHqqPA36HQhOlTYoerSaY/PPTd+wbJVXva9an0ryA/5T/1iP5QZUQYwgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311944;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=shZeQ+5SGxPcdoJ3Ig5FB37CU//UDdeDFUUPd8ML+wg=;
	b=p0fHLUyEGFpQJ8fXIK71f+JAFwme8Xald1FIlhhiNKKMHPibBGlk90kyRJKaHd61fA/a
	 oHjk9w5U2wvBj+yvwufXa/6OMiFu5K4fq573bUoeEd08djIWPewMw8VNMnas4Icea7OOu
	 Pqc9uZaGlt4jlNtWhgMEXrW50y+tWjdOMxha+c8p/8FkQ70xr48hVv21VrCg5hqS27ouj
	 5YU20n3YyU7LdTyRZ+D4tlpQQg6DlXmgICfFgVa0OVVTNS9wVF6UzxZ4K9Q0Q5awLp/s/
	 GWoQ0i1HhpvFTyevpOTAfngvyX/VQO1/mgkUVm76BV9r3PR7eTeMzN417upPUZ0xPWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NxfOoYj4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05627606A322
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 15:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NxfOoYj4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7054B1F00893;
	Thu,  3 Dec 2026 15:32:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311943;
	bh=shZeQ+5SGxPcdoJ3Ig5FB37CU//UDdeDFUUPd8ML+wg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NxfOoYj4lRTp1IGrGR8FfapyI/szdU/jL+N0icUeVD4WZMtHnl0ZuRVM4f3COHFWO
	 Z+u3BG6QdqtyqBBzs1txa7/84l3k56fwZjRaTPnH0nGqMLGRJL2YhoJI3P4KQQnS66
	 rCfqyPkpdgr6inTCpFQqxRfomWwnFFHGBNwHiBs6x/zy4hl7VaeMFbHcfo8Zqp8hzf
	 vVOdeLqK5cxG52h1p/cgqnymLkiYaeAA+YYqyQmLQFEbqOPEhWAArGSp/cGu00M1Z3
	 NAmME3D3iZFjdP50ziQgBSa57Y7bdZlpP2IblfXGwfaUM2jS0OoQsYVjyBvQ78WcLH
	 Qm5nKxgkV4Qog==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Arijit Desai <arijit.desai@crusoe.ai>,
	SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH 2/2] mm/damon/reclaim: use age_ms filter for min_age
Date: Thu,  3 Dec 2026 07:32:14 -0800
Message-ID: <20261203153215.733163-3-sj@kernel.org>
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
DAMON_RECLAIM reclaims almost nothing [1] in that setup.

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

[1] https://lore.kernel.org/20261121015324.83753-1-sj@kernel.org

Signed-off-by: Arijit Desai <arijit.desai@crusoe.ai>
Reviewed-by: SJ Park <sj@kernel.org>
Signed-off-by: SJ Park <sj@kernel.org>
---
Changes from v1
- v1: https://lore.kernel.org/20261130-damon-reclaim-age-ms-v1-1-595659163211@crusoe.ai
- Add a context to the initial issue sharing link.
- Drop verbose comment.
- Collect R-b: from SJ.
- Rebase to the latet mm-new.

 mm/damon/reclaim.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/mm/damon/reclaim.c b/mm/damon/reclaim.c
index a84cea070ec7..cb259391cd49 100644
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
@@ -249,6 +249,16 @@ static int damon_reclaim_apply_parameters(void)
 		damos_add_quota_goal(&scheme->quota, goal);
 	}
 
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
-- 
2.47.3
