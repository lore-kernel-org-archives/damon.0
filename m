Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052171;
	b=w+TAAz49EJ18XIKXQvhL02YGZU//ngip0ZUIbgipy/Js+O1Ryw/GWtvX++9g8ycO6i5Z
	 Tapu7yfGDcGLbTRsV758MeRyE9RciuLqB1zIsKqlRhF3dJsX9VIJyGYUjPgi54FKE1QFs
	 0gWMb1vAvKYXdxekBIwG/UcfIJQa4VYIU/7faTcGYtb3Jg1vq6kk7+r8bZH1+y8QExR2u
	 1ACUJkkiNSM2ldjC8OlAgaAQVLAG3UcC7eluALc8MnUrigTWpErZzdcqcMQ8RvBwffRF8
	 8dyLjZmYK7idwLILZwIvFBhyYaoNtNprFFRbmkVgZdn3pKZLgRZplTvyCD6lpZCSeRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052171;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VWDJO4XEYr0A8bEu+4CfGEqGvMdquPeaYe6wD/R27YY=;
	b=s0G4pQzQnwonnyET3vAzpGawPgEwXgzUXAFBZiRb3hKPFQ8L3m+yM4t7b+ZbQHol2Dnu
	 U47l2zqUugamItZGBG1KmvgdYDirO1GBFFk7fcIV8PJWCdVeU2ZHS3cjqdXRJK5NEsVS0
	 KyOPQsLSI2muKJgSSbfvTnVj1Nvd9MqJAPVM9dwSFgDp+bxdBbwkdE00HEqBY/dovRkE7
	 s3iaW5R/yqEG9SCkEEGlHyB+8xf80aStePgV2bJRdQZDDsN3CY5ThX6HwagDu20XhDrwS
	 vmLmfQ4XDy15FxnN56eDA5QFwqtKVRmvDyS7qWpRCEXAKhd/moB6evENNDAoHL1YH8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mygDiwdL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B00606A32A
	for <damon@lists.linux.dev>; Mon, 30 Nov 2026 15:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mygDiwdL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 991A91F0089C;
	Mon, 30 Nov 2026 15:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052170;
	bh=VWDJO4XEYr0A8bEu+4CfGEqGvMdquPeaYe6wD/R27YY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mygDiwdLVjoyk1+a76g7P5mG7FaKg33Ak6eHbt2CBxL30QK4PaJxUnwTExgSTiG5+
	 xkIjepg+vEu1Fkrhnln8iU2rhV/1+o+aSLk9jvH+L9oqRPk6ikyftFdmLGN9PCKn5Y
	 QUFMAlBmrJl20Qqa5l+kYoYdPG3wk/AyVUlTSVOB1v7RNZ8Zyzf8PU7+qNJRp0iRGA
	 h0nwWAqi+lsMX0QjnoYDHXn5XxBcUl6z1Jperl88WVy4r+WY4E6kZyVb6j5QBUs0AI
	 opC+M+/DtFd85etcv/ELtx1LnkJggD7pKB+xKNXrBlx5e9Tc1Yn4QCtmzSzUbZRwNc
	 T8Dipe5HtXnMA==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH 2/3] mm/damon/core: apply damos core filter in __damos_valid_target()
Date: Mon, 30 Nov 2026 07:22:40 -0800
Message-ID: <20261130152242.90137-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130152242.90137-1-sj@kernel.org>
References: <20261130152242.90137-1-sj@kernel.org>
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

DAMOS access pattern is the primary target region selection method.  It
uses DAMOS core filters as only secondary filters.  Hence DAMOS core
filters are applied in damos_apply_scheme() and damos_adjust_quota().

There is no real reason to keep filters as secondary class.  The
multiple places for core filters application only make it duplicated and
easy to make mistakes.  Also, users can distinguish target regions based
on probe_hits using only core filters.  In the attributes only
monitoring mode, core filters become the primary target region selection
method for this reason.

Treat DAMOS core filter as the primary method.  Handle it in a single
place, __damos_valid_target(), which is handling the DAMOS access
pattern.  Update __damos_valid_target() to receive damon_ctx, to allow
it access to core filters.

One consequence of this change is that DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP
will be aware of the core filters.  It is a sort of behavioral change.
But it is hard to imagine users who really depend on the old behavior.
The new behavior is rather more intuitive in my opinion.

Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/core.c | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 2766ebec0150..6345cbc60bfb 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2535,12 +2535,20 @@ static noinline_for_stack void kdamond_tune_intervals(struct damon_ctx *c)
 	damon_set_attrs(c, &new_attrs);
 }
 
+static bool damos_core_filter_out(struct damon_ctx *ctx,
+		struct damon_target *t, struct damon_region *r,
+		struct damos *s);
+
 static bool __damos_valid_target(struct damon_region *r, struct damos *s,
-		struct damon_ctx *c)
+		struct damon_ctx *c, struct damon_target *t)
 {
 	unsigned long sz;
-	unsigned int nr_accesses = damon_nr_accesses_mvsum(r, c);
+	unsigned int nr_accesses;
+
+	if (damos_core_filter_out(c, t, r, s))
+		return false;
 
+	nr_accesses = damon_nr_accesses_mvsum(r, c);
 	sz = damon_sz_region(r);
 	return s->pattern.min_sz_region <= sz &&
 		sz <= s->pattern.max_sz_region &&
@@ -2563,9 +2571,9 @@ static bool damos_quota_is_set(struct damos_quota *quota)
 }
 
 static bool damos_valid_target(struct damon_ctx *c, struct damon_region *r,
-		struct damos *s)
+		struct damos *s, struct damon_target *t)
 {
-	bool ret = __damos_valid_target(r, s, c);
+	bool ret = __damos_valid_target(r, s, c, t);
 
 	if (!ret || !damos_quota_is_set(&s->quota) || !c->ops.get_scheme_score)
 		return ret;
@@ -2896,8 +2904,6 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 	}
 
 	if (c->ops.apply_scheme) {
-		if (damos_core_filter_out(c, t, r, s))
-			return;
 		sz = damon_sz_region(r);
 		if (damos_quota_is_set(quota) &&
 				quota->charged_sz + sz > quota->esz) {
@@ -2957,7 +2963,7 @@ static void damon_do_apply_schemes(struct damon_ctx *c,
 				s->max_nr_snapshots <= s->stat.nr_snapshots)
 			continue;
 
-		if (damos_valid_target(c, r, s))
+		if (damos_valid_target(c, r, s, t))
 			damos_apply_scheme(c, t, r, s);
 
 		if (damon_is_last_region(r, t))
@@ -3218,7 +3224,7 @@ static phys_addr_t damos_calc_eligible_bytes(struct damon_ctx *c,
 		damon_for_each_region(r, t) {
 			phys_addr_t addr, end_addr;
 
-			if (!__damos_valid_target(r, s, c))
+			if (!__damos_valid_target(r, s, c, t))
 				continue;
 
 			/* Convert from core address units to physical bytes */
@@ -3565,9 +3571,7 @@ static void damos_adjust_quota(struct damon_ctx *c, struct damos *s)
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
