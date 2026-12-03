Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310510;
	b=H+tLQQh/muxA2AJLgsdxcAcE65UDHhG9rIJt9uYPplNeY5lnNnG3rV7kVKTKkfZgPlgs
	 8SGeR+vE1SpGToqlUe5WwYBejHaJz4HNwYxSkqrmGkhEUgmoZp4o3jHhHd5VEfbpNNwHb
	 wDn4Ic4PGohvxYzNBzh3ijKa3SmiBt6ZB735x7AT0ML2hwt8mYATb1XwhVUL9BhZ28dzP
	 w9CbdMoPf1FPzBDXFImNqD0fZWfnHY/ARcN/cem6/5w8S7wKDJwDef0yKMTep7DHj/AET
	 ZaPNJ0gBWMhHfpFVNHjs9pGChb5dF7E8GR5LfGVd6zGduPVea1LYShnARymP8mBywhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310510;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1vxT0VRPkxgDlpNauR/ptBq7q/zirl3Mg6GCIje+XIk=;
	b=zGCzDhmuVZyOv99eLP1el38dKDqCG48GkPgmscXGcqwR3Ps1k+4njqHogU/exILJ7rZz
	 pQ6LP8dWtKDVbTxsC9zcLLGEyGogx6Rp/NQ9VrTEf3EhDoJdGBOin/Nb6X65rPVq28EYu
	 GDP0zhC98gx5pGH7jUMJclH+420ME+1HiiRHeUEf2/+ITZXVm+6rg3zmt9+gg1VTrNcyw
	 WOn1WYt8C23jsBE2mnPDv7qaXxnQG48Gdwq50kxzyIxOvhH8NZpL24plzzYdO7HA1gZN0
	 8LMRQjZdGmhoiO57FGWBuFPKtnjK7LEhYgLcvGx2ue38TPcpJ8W9wBq8Dze6CSpZNyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpSNx0wO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213A7606A332
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 15:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpSNx0wO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D35B51F0089A;
	Thu,  3 Dec 2026 15:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310510;
	bh=1vxT0VRPkxgDlpNauR/ptBq7q/zirl3Mg6GCIje+XIk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DpSNx0wOvneibS4qwCCDrW5rje2yT/x2BQ/GHVZJpQxeZs62lUcjayZhumc1gdgA6
	 NpUt6XiRRzq8zAobXCo/wEPEyYN6QSI0gumQ5AlvKmewF4obGZ5ue6mieWXHDWGNiy
	 fQ2uj5Bg4hSSUSeDJiWuR9pmJXEKSZew7pX2MxTWS7QYjiWQDKg7oRqs/H10JoH/n2
	 3JvlwmxjNBS4nLxBIZQNa1zyx24w65R/u6eQiK6CAg6GF3+ZLcAbACgnfsViOZLRsR
	 5WoKmJpH54UbEDyBeWQAEbhW6cCJ7RgWIwQf6j20tx29Q+JhrWglSjdsPGAnF/4SO/
	 2ICboMJmSIlsg==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v2 2/3] mm/damon/core: apply damos core filter in __damos_valid_target()
Date: Thu,  3 Dec 2026 07:08:18 -0800
Message-ID: <20261203150821.730276-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203150821.730276-1-sj@kernel.org>
References: <20261203150821.730276-1-sj@kernel.org>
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

DAMOS uses damos_access_pattern as the primary target region selection
method.  Meanwhile, DAMOS core filters are used as a secondary method.
The filters are applied when needed, in addition to damos access pattern
check.

There is no real reason to keep filters as secondary class.  DAMOS core
filters are effectively applied on every place that damos_acces_pattern
is applied.  The node_eligible_mem_bp DAMOS quota goal type handling is
the only one exception.  Having DAMOS core filters handling in multiple
places only makes it easy to add mistakes.  Also, probe_hits_wsum DAMOS
core filter type is the only method to specify DAMOS target regions with
probe_hits.  For this reason, core filters become the primary target
region selection method in the attributes only monitoring mode.

Treat DAMOS core filter as the primary method.  Handle core filters and
damos_access_pattern together in the central region selection function,
__damos_valid_target().  Update __damos_valid_target() to receive
damon_ctx, to allow it access to core filters.

The node_eligible_mem_bp DAMOS quota goal type intentionally ignores
core filters.  Keep the behavior by splitting damos_access_pattern check
logic out of __damos_valid_target(), and call it from the quota goal
handling.

Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/core.c | 31 ++++++++++++++++++++-----------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 2766ebec0150..b0e9325e032b 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2535,8 +2535,12 @@ static noinline_for_stack void kdamond_tune_intervals(struct damon_ctx *c)
 	damon_set_attrs(c, &new_attrs);
 }
 
-static bool __damos_valid_target(struct damon_region *r, struct damos *s,
-		struct damon_ctx *c)
+static bool damos_core_filter_out(struct damon_ctx *ctx,
+		struct damon_target *t, struct damon_region *r,
+		struct damos *s);
+
+static bool damos_access_pattern_eligible(struct damon_region *r,
+		struct damos *s, struct damon_ctx *c)
 {
 	unsigned long sz;
 	unsigned int nr_accesses = damon_nr_accesses_mvsum(r, c);
@@ -2550,6 +2554,15 @@ static bool __damos_valid_target(struct damon_region *r, struct damos *s,
 		r->age <= s->pattern.max_age_region;
 }
 
+static bool __damos_valid_target(struct damon_region *r, struct damos *s,
+		struct damon_ctx *c, struct damon_target *t)
+{
+	if (damos_core_filter_out(c, t, r, s))
+		return false;
+
+	return damos_access_pattern_eligible(r, s, c);
+}
+
 /*
  * damos_quota_is_set() - Return if the given quota is actually set.
  * @quota:	The quota to check.
@@ -2563,9 +2576,9 @@ static bool damos_quota_is_set(struct damos_quota *quota)
 }
 
 static bool damos_valid_target(struct damon_ctx *c, struct damon_region *r,
-		struct damos *s)
+		struct damos *s, struct damon_target *t)
 {
-	bool ret = __damos_valid_target(r, s, c);
+	bool ret = __damos_valid_target(r, s, c, t);
 
 	if (!ret || !damos_quota_is_set(&s->quota) || !c->ops.get_scheme_score)
 		return ret;
@@ -2896,8 +2909,6 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 	}
 
 	if (c->ops.apply_scheme) {
-		if (damos_core_filter_out(c, t, r, s))
-			return;
 		sz = damon_sz_region(r);
 		if (damos_quota_is_set(quota) &&
 				quota->charged_sz + sz > quota->esz) {
@@ -2957,7 +2968,7 @@ static void damon_do_apply_schemes(struct damon_ctx *c,
 				s->max_nr_snapshots <= s->stat.nr_snapshots)
 			continue;
 
-		if (damos_valid_target(c, r, s))
+		if (damos_valid_target(c, r, s, t))
 			damos_apply_scheme(c, t, r, s);
 
 		if (damon_is_last_region(r, t))
@@ -3218,7 +3229,7 @@ static phys_addr_t damos_calc_eligible_bytes(struct damon_ctx *c,
 		damon_for_each_region(r, t) {
 			phys_addr_t addr, end_addr;
 
-			if (!__damos_valid_target(r, s, c))
+			if (!damos_access_pattern_eligible(r, s, c))
 				continue;
 
 			/* Convert from core address units to physical bytes */
@@ -3565,9 +3576,7 @@ static void damos_adjust_quota(struct damon_ctx *c, struct damos *s)
 			(DAMOS_MAX_SCORE + 1));
 	damon_for_each_target(t, c) {
 		damon_for_each_region(r, t) {
-			if (!__damos_valid_target(r, s, c))
-				continue;
-			if (damos_core_filter_out(c, t, r, s))
+			if (!__damos_valid_target(r, s, c, t))
 				continue;
 			score = c->ops.get_scheme_score(c, r, s);
 			c->regions_score_histogram[score] +=
-- 
2.47.3
