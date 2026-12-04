Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428005;
	b=DfNB4pQb7KMiOXSf9AhTG5s/nLE7PVYVf5sNZ1UX4xjXYxVcaEbrnawyJG4TIj8hU8Y0
	 1u3BP7idZp0xpAGsHT83zxUTTN9+jO5d0CNJB61HKhXPivFqvmGXkpK/6zD29FYBjxpD2
	 qD39OSWztK5USWo8T1NHdyMOetrV5+JwbvLugrs5lwgHWpXHpcVwWX5V1DZOjfbUU0sqc
	 o0tEBXCpZYcqyHSI627d3KzABtpxP8YxgPwmORmblvaQCovJAJ/B6Z9qdB3f06YBZkRNB
	 IO0E5l53ncqhicIrPAOSdzIhXMXbaG7O5NKIeHHNTvXIUej+h7dyavYcdLuUeeYdWbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428005;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3D/FC1VA2afAwa5IoUdCxb6OYSVUQH5syZIVNb9ENtI=;
	b=YDT3lhH4hpy6K0cE5O/mhjVrHYds1E6sDQdsU/eIjOfT9O27tOctpcWTlMeDz8H+vXc0
	 1eYrWZBoRca6ocujN6bYtSHbiHBwS4mECiZsqLYC4J9tPGxxaaVHV1mZp3TlxE8pGtOK3
	 0UyoXM2SesR3V+krT3UIL07m3gBYUURg659n/8VmHjwM7HJ2ZQb9c37hHfxQPSw31vhb5
	 DogZphe2+kxfJ3nlm84n4euj0lAE2iCA6qH8pMKdi9bNND+aYMQvOeoANFavdWgge4Hy8
	 PRQcRc/Y3HP8sAzmpRIxnPM1c6PWs3OyfLQWbfRATNMKzB5uk2e6JCwws9dJUKXazkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QS7hs5su;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF06F606A332
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 23:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QS7hs5su
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 672071F00A06;
	Fri,  4 Dec 2026 23:46:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796428005;
	bh=3D/FC1VA2afAwa5IoUdCxb6OYSVUQH5syZIVNb9ENtI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QS7hs5sut4pcGDqJIWtpdnidINCE5USJzYgsKERNXCDqOGbe37g79jkacPD7AySbO
	 Dn2M1YxELosQxeOw9A3JWuu/0vdzOzjIXIK5xL2E218hiv9QqJtMwIS19XEWBfG1E0
	 /zJmd+3IuxBtIWUK8hcir0JsyGSC4/WQEEXNqchQp4OZ9VxjizA4RFLJ43mCpym+8R
	 eHRTGph3mzfwhzoKmlwirkbI64C/S6e4hDgoHgvNFFV+BGpAsbkAX9Ts/INA1aOLyI
	 YCXaJNXGETfCNOMOSqbqK89ydq0cpxSqhnQLtOOluFupxhw+PBIN37V8uBazzGMDLt
	 SyR6rIOvLPE+g==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v3 2/3] mm/damon/core: apply damos core filter in __damos_valid_target()
Date: Fri,  4 Dec 2026 15:46:34 -0800
Message-ID: <20261204234637.93274-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204234637.93274-1-sj@kernel.org>
References: <20261204234637.93274-1-sj@kernel.org>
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
damon_target, to be able to apply core filters.

The node_eligible_mem_bp DAMOS quota goal type intentionally ignores
core filters.  Keep the behavior by splitting damos_access_pattern check
logic out of __damos_valid_target(), and call it from the quota goal
handling.

Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/core.c | 31 +++++++++++++++++++------------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 47295ac44408..6dfa31cd2207 100644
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
@@ -2550,6 +2554,14 @@ static bool __damos_valid_target(struct damon_region *r, struct damos *s,
 		r->age <= s->pattern.max_age_region;
 }
 
+static bool __damos_valid_target(struct damon_region *r, struct damos *s,
+		struct damon_ctx *c, struct damon_target *t)
+{
+	if (!damos_access_pattern_eligible(r, s, c))
+		return false;
+	return !damos_core_filter_out(c, t, r, s);
+}
+
 /*
  * damos_quota_is_set() - Return if the given quota is actually set.
  * @quota:	The quota to check.
@@ -2563,9 +2575,9 @@ static bool damos_quota_is_set(struct damos_quota *quota)
 }
 
 static bool damos_valid_target(struct damon_ctx *c, struct damon_region *r,
-		struct damos *s)
+		struct damos *s, struct damon_target *t)
 {
-	bool ret = __damos_valid_target(r, s, c);
+	bool ret = __damos_valid_target(r, s, c, t);
 
 	if (!ret || !damos_quota_is_set(&s->quota) || !c->ops.get_scheme_score)
 		return ret;
@@ -2896,9 +2908,6 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 	}
 
 	if (c->ops.apply_scheme) {
-		if (damos_core_filter_out(c, t, r, s))
-			return;
-		sz = damon_sz_region(r);
 		if (damos_quota_is_set(quota) &&
 				quota->charged_sz + sz > quota->esz) {
 			sz = ALIGN_DOWN(quota->esz - quota->charged_sz,
@@ -2957,7 +2966,7 @@ static void damon_do_apply_schemes(struct damon_ctx *c,
 				s->max_nr_snapshots <= s->stat.nr_snapshots)
 			continue;
 
-		if (damos_valid_target(c, r, s))
+		if (damos_valid_target(c, r, s, t))
 			damos_apply_scheme(c, t, r, s);
 
 		if (damon_is_last_region(r, t))
@@ -3218,7 +3227,7 @@ static phys_addr_t damos_calc_eligible_bytes(struct damon_ctx *c,
 		damon_for_each_region(r, t) {
 			phys_addr_t addr, end_addr;
 
-			if (!__damos_valid_target(r, s, c))
+			if (!damos_access_pattern_eligible(r, s, c))
 				continue;
 
 			/* Convert from core address units to physical bytes */
@@ -3565,9 +3574,7 @@ static void damos_adjust_quota(struct damon_ctx *c, struct damos *s)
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
