Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136792;
	b=E1NIIqFp2rbOLJPAE+FO/AHBDNq5s1QRFPjUgk/eBfPdb+eft5/qTuiJnzfHGhyIsL6R
	 Z/rOkEdq1WHTMMGw3SlWrtw0NtBxLJrCMhUlxV8ZNaRNqcfnEGo2d360IqhFIAcu4nhuW
	 oGbL0XWKhzlM8vpZP1BJ0vV6CJGtv/0EPi9zFohwjy9kBSdSWOoGf1xhdw8P8Ut+dU1Wl
	 mW6v72izRFLO7GDOiRw/Xp2IOHrpww1ScHcTK9kxaxloHsm7Sq81LdYBnYUe4J74Hpkru
	 GHHIjSJ7YsNVMlVg7wW+8gEpzEFrimM/2aLEFz7hpnTdiPlCYo8wUmFsTXdbkLe+Yrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136792;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VWDJO4XEYr0A8bEu+4CfGEqGvMdquPeaYe6wD/R27YY=;
	b=NQY/Ziq9DtQ5raTM2iPE6YHaq857YnNZ/QuvNzWc9dIj6044xyo3PsZEOfdiQGPmp2o9
	 iUihA9R4GUtcJxgu7f/4VQbA8tJi0UlxvOHIAXjtOuAvUms2Lp0Gdt/DTTC/QyVSoOyvG
	 1P69LuXg3vImUjRjZZtMfoRc+xQcz93qXa3ypMPOVvmXqPNc7HFIKrPIZ0x3fG5qSKOI/
	 OYkrmIP8EnJ7rYhz7rFS/p9Pc7n1yKo2iVaz343M2tixIKqdo9nI9YP+8sOYW7pb5iVEN
	 4xLmoDMtXX9Wev9nvpeu5/zXWzTFdzTnGOX9GxGlTH9DlgKlk65jp12p1bqSaEaZh/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YxnnnX5c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6B8606A320
	for <damon@lists.linux.dev>; Tue,  1 Dec 2026 14:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YxnnnX5c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9DDB1F00931;
	Tue,  1 Dec 2026 14:53:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796136791;
	bh=VWDJO4XEYr0A8bEu+4CfGEqGvMdquPeaYe6wD/R27YY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YxnnnX5cn2KETVYRofDBGYpGMnxAMVkM7hykpWeoTFvf5lMUuD25ZtZausndERzGx
	 6o48kyENYtFHVSq1w/EPSBq8N6dvcv0A4MtQJh63o/H+hLbQtlsRN/wcpmNj9K5HfY
	 Ehxp7CN+IlI7CUo1vW1g3Cz2LDHAcHmtq15O0I+uLTaRBS1Z9uqQwWSi9tNNZ/wRmp
	 8Rgdjh3x7vgzTV3YN6vPeQd/AilgQjgOPNw73p8bVtOIi+I/jpYgkZwiZYgSs16EnU
	 7CzvuyaVDVNoti8/rTWL8kViPI4JBqTUH+mxKbskdLUaPRrhNr1oQngpdK3sp8lqn4
	 iFn/VJ/VxA0dw==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 2/3] mm/damon/core: apply damos core filter in __damos_valid_target()
Date: Tue,  1 Dec 2026 06:53:00 -0800
Message-ID: <20261201145302.91868-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201145302.91868-1-sj@kernel.org>
References: <20261201145302.91868-1-sj@kernel.org>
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
