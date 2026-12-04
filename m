Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428005;
	b=PPd6BJnURa8kCc/s5TWWgd8WDJ7U+tRaEB2E5zZMuQ3zXxns3SJdA6rTmhlERucs4DUz
	 Bs+qaeu4PBKjQKf2/kWjGSuK8XQtVRmUyaixnOQV/2pBLGAFfo8gzN/j2C7bwgzvPk5ts
	 57sP+Q9ULc1HfyVSKVOKNYMuTCONoN2R9XV5g0kJye/WnhQhCHvrGuW3dCf4abiYQj7pA
	 UB0vLxP/rPTwULHRQqjVmE4JHEEZ5ZxBRbgy/migG1Pc11hkQt6cj1AjAbvkIQ3GNJIGb
	 xM+st7o7cTNkZwF7AaGPEFK490RNF1Awry0e8yLhErzBxt8FMhdyvt4qk8VlhusVf5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428005;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=p8mC3iVE0L7Pq6W3wkZBouRz3rzuWHGN3texZdMyHeQ=;
	b=SZ2aDGXrIIvAAv448M1x3RhELA+tWW+1bNx6acxnzjAEgXBdQLyAgD/BTT0jlzdNQgDc
	 WKhCIgL4U1FjvK38ylRpFIbTYJW+taGViVtaGiq+TVYJI4ZkoAiJ/C9QMe+c0nRAEsWfy
	 NzPpNjJwtqwN6fsfMVJpCdw8aoirkGaQxoP6KN0J8qjL0rYXFSPSRYUFOHa+KgOmeS0NN
	 BBWhRgcIU/hVoKvlnp0Gb+MdW0HbSaUa/ec9qzqVV/m5/TyS5uF3Bl8IuUWLzA4k6+WF4
	 zfbfMsuP6hNs/R3Bs77+MGeVjv7srn6isn5WXzUjjNmKCSYklUcHBcCBcnEEa9Xji0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jKwRpxjh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66FEC606A332;
	Fri,  4 Dec 2026 23:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jKwRpxjh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECE031F00A11;
	Fri,  4 Dec 2026 23:46:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796428005;
	bh=p8mC3iVE0L7Pq6W3wkZBouRz3rzuWHGN3texZdMyHeQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jKwRpxjhUPEBeAhEWUUecEqg5pMofXdELDO6Re55kzNy4FG2BfLBiYlfYm4qthG7u
	 L8hRQaCTL7iW9nVPF6byaMnnHsh42aFFYamsaU4Q6KK71dl8HBq3z5WnDcWZ9E/HOv
	 +ZbxGPC31e3iwO8U4GiKvUNFDI9h4mfw8g7yhbS+ZsMlxO9mSyhhzBaSyK4Y09ZMww
	 zqZwwIhaAzuXXsrtE5KKctKQHdjx4p2aFnVklKJtn+x/UyCEMwOWRyd8rPZ3tNb0x+
	 9dk+ZKrxDuseUTRBkqks0ZdQ6Pe7QbwiXFFUI+VU2Y3Unx7KXc2qveuWamI/TsxPV/
	 WLwhfpbuI4dOw==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <davidgow@davidgow.net>,
	damon@lists.linux.dev,
	kunit-dev@googlegroups.com,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH v3 1/3] mm/damon/tests/core-kunit: drop apply_scheme()-internal filter tests
Date: Fri,  4 Dec 2026 15:46:33 -0800
Message-ID: <20261204234637.93274-2-sj@kernel.org>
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

Two kunit tests that were introduced by commit 1c3352282063
("mm/damon/tests/core-kunit: test the size charged for a filter-trimmed
region"), damos_test_apply_scheme_filter{ed_sz,_sz_unchanged}(), are
arguably doing duplicated tests.  Those are testing core filter
functionality in damos_apply_scheme(), only because the filters are
applied in damos_apply_scheme().  But the core filter functionality is
already tested by damos_test_filter_out().  Remove the duplicated tests.

Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/tests/core-kunit.h | 210 ------------------------------------
 1 file changed, 210 deletions(-)

diff --git a/mm/damon/tests/core-kunit.h b/mm/damon/tests/core-kunit.h
index 73c3bd6a9612..e7cef4792923 100644
--- a/mm/damon/tests/core-kunit.h
+++ b/mm/damon/tests/core-kunit.h
@@ -2007,214 +2007,6 @@ static unsigned long damos_test_apply_scheme_stub(struct damon_ctx *c,
 	return 0;
 }
 
-static void damos_test_apply_scheme_filtered_sz(struct kunit *test)
-{
-	struct damos_access_pattern pattern = {
-		.min_sz_region = 0,
-		.max_sz_region = ULONG_MAX,
-		.min_nr_accesses = 0,
-		.max_nr_accesses = UINT_MAX,
-		.min_age_region = 0,
-		.max_age_region = UINT_MAX,
-	};
-	unsigned long min_sz = DAMON_MIN_REGION_SZ;
-	struct damos_watermarks wmarks = {};
-	struct damos_quota quota = {};
-	struct damon_ctx *c;
-	struct damon_target *t;
-	struct damon_region *r;
-	struct damos_filter *f;
-	struct damos *s;
-
-	c = damon_new_ctx();
-	if (!c)
-		kunit_skip(test, "ctx alloc fail");
-	c->ops.apply_scheme = damos_test_apply_scheme_stub;
-
-	s = damon_new_scheme(&pattern, DAMOS_STAT, 0, &quota, &wmarks,
-			NUMA_NO_NODE);
-	if (!s) {
-		damon_destroy_ctx(c);
-		kunit_skip(test, "scheme alloc fail");
-	}
-	damon_add_scheme(c, s);
-
-	t = damon_new_target();
-	if (!t) {
-		damon_destroy_ctx(c);
-		kunit_skip(test, "target alloc fail");
-	}
-	damon_add_target(c, t);
-
-	f = damos_new_filter(DAMOS_FILTER_TYPE_ADDR, true, false);
-	if (!f) {
-		damon_destroy_ctx(c);
-		kunit_skip(test, "filter alloc fail");
-	}
-	f->addr_range = (struct damon_addr_range){
-		.start = 2 * min_sz,
-		.end = 8 * min_sz
-	};
-	damos_add_filter(s, f);
-	damos_set_filters_default_reject(s);
-
-	/* reject filter, region starting before the range */
-	r = damon_new_region(0, 4 * min_sz);
-	if (!r) {
-		damon_destroy_ctx(c);
-		kunit_skip(test, "region alloc fail");
-	}
-	damon_add_region(r, t);
-
-	damos_apply_scheme(c, t, r, s);
-	KUNIT_EXPECT_EQ(test, damon_nr_regions(t), 2);
-	KUNIT_EXPECT_EQ(test, r->ar.end, 2 * min_sz);
-	KUNIT_EXPECT_EQ(test, s->stat.sz_tried, 2 * min_sz);
-
-	if (damon_nr_regions(t) != 2)
-		goto out;
-	damon_destroy_region(damon_next_region(r), t);
-	damon_destroy_region(r, t);
-	s->stat = (struct damos_stat){};
-
-	/* allow filter, region starting inside the range */
-	f->allow = true;
-	damos_set_filters_default_reject(s);
-	r = damon_new_region(2 * min_sz, 10 * min_sz);
-	if (!r) {
-		damon_destroy_ctx(c);
-		kunit_skip(test, "region alloc fail");
-	}
-	damon_add_region(r, t);
-
-	damos_apply_scheme(c, t, r, s);
-	KUNIT_EXPECT_EQ(test, damon_nr_regions(t), 2);
-	KUNIT_EXPECT_EQ(test, r->ar.end, 8 * min_sz);
-	KUNIT_EXPECT_EQ(test, s->stat.sz_tried, 6 * min_sz);
-
-out:
-	damon_destroy_ctx(c);
-}
-
-static void damos_test_apply_scheme_filter_sz_unchanged(struct kunit *test)
-{
-	struct damos_access_pattern pattern = {
-		.min_sz_region = 0,
-		.max_sz_region = ULONG_MAX,
-		.min_nr_accesses = 0,
-		.max_nr_accesses = UINT_MAX,
-		.min_age_region = 0,
-		.max_age_region = UINT_MAX,
-	};
-	unsigned long min_sz = DAMON_MIN_REGION_SZ;
-	struct damos_watermarks wmarks = {};
-	struct damos_quota quota = {};
-	struct damos_filter *f, *f2;
-	struct damon_ctx *c;
-	struct damon_target *t;
-	struct damon_region *r;
-	struct damos *s;
-
-	c = damon_new_ctx();
-	if (!c)
-		kunit_skip(test, "ctx alloc fail");
-	c->ops.apply_scheme = damos_test_apply_scheme_stub;
-
-	s = damon_new_scheme(&pattern, DAMOS_STAT, 0, &quota, &wmarks,
-			NUMA_NO_NODE);
-	if (!s) {
-		damon_destroy_ctx(c);
-		kunit_skip(test, "scheme alloc fail");
-	}
-	damon_add_scheme(c, s);
-
-	t = damon_new_target();
-	if (!t) {
-		damon_destroy_ctx(c);
-		kunit_skip(test, "target alloc fail");
-	}
-	damon_add_target(c, t);
-
-	f = damos_new_filter(DAMOS_FILTER_TYPE_ADDR, true, false);
-	if (!f) {
-		damon_destroy_ctx(c);
-		kunit_skip(test, "filter alloc fail");
-	}
-	f->addr_range = (struct damon_addr_range){
-		.start = 2 * min_sz, .end = 8 * min_sz};
-	damos_add_filter(s, f);
-	damos_set_filters_default_reject(s);
-
-	/* wholly inside a reject range: not counted at all */
-	r = damon_new_region(4 * min_sz, 6 * min_sz);
-	if (!r) {
-		damon_destroy_ctx(c);
-		kunit_skip(test, "region alloc fail");
-	}
-	damon_add_region(r, t);
-
-	damos_apply_scheme(c, t, r, s);
-	KUNIT_EXPECT_EQ(test, s->stat.nr_tried, 0);
-	KUNIT_EXPECT_EQ(test, s->stat.sz_tried, 0);
-	KUNIT_EXPECT_EQ(test, damon_nr_regions(t), 1);
-
-	/* wholly inside an allow range: counted whole, not split */
-	f->allow = true;
-	damos_set_filters_default_reject(s);
-
-	damos_apply_scheme(c, t, r, s);
-	KUNIT_EXPECT_EQ(test, s->stat.sz_tried, 2 * min_sz);
-	KUNIT_EXPECT_EQ(test, damon_nr_regions(t), 1);
-
-	/* two filters, each trimming: the size left after both is counted */
-	damon_destroy_region(r, t);
-	s->stat = (struct damos_stat){};
-	f->allow = false;
-	f->addr_range = (struct damon_addr_range){
-		.start = 4 * min_sz, .end = 12 * min_sz};
-	f2 = damos_new_filter(DAMOS_FILTER_TYPE_ADDR, true, false);
-	if (!f2) {
-		damon_destroy_ctx(c);
-		kunit_skip(test, "filter alloc fail");
-	}
-	f2->addr_range = (struct damon_addr_range){
-		.start = 2 * min_sz, .end = 3 * min_sz};
-	damos_add_filter(s, f2);
-	damos_set_filters_default_reject(s);
-
-	r = damon_new_region(0, 8 * min_sz);
-	if (!r) {
-		damon_destroy_ctx(c);
-		kunit_skip(test, "region alloc fail");
-	}
-	damon_add_region(r, t);
-
-	damos_apply_scheme(c, t, r, s);
-	KUNIT_EXPECT_EQ(test, damon_nr_regions(t), 3);
-	KUNIT_EXPECT_EQ(test, r->ar.end, 2 * min_sz);
-	KUNIT_EXPECT_EQ(test, s->stat.sz_tried, 2 * min_sz);
-
-	/* a core filter that never splits: counted whole */
-	damos_destroy_filter(f2);
-	damos_destroy_filter(f);
-	f = damos_new_filter(DAMOS_FILTER_TYPE_TARGET, true, true);
-	if (!f) {
-		damon_destroy_ctx(c);
-		kunit_skip(test, "filter alloc fail");
-	}
-	f->target_idx = 0;
-	damos_add_filter(s, f);
-	damos_set_filters_default_reject(s);
-	s->stat = (struct damos_stat){};
-
-	damos_apply_scheme(c, t, r, s);
-	KUNIT_EXPECT_EQ(test, damon_nr_regions(t), 3);
-	KUNIT_EXPECT_EQ(test, r->ar.end, 2 * min_sz);
-	KUNIT_EXPECT_EQ(test, s->stat.sz_tried, 2 * min_sz);
-
-	damon_destroy_ctx(c);
-}
-
 static void damos_test_apply_scheme_quota_sz(struct kunit *test)
 {
 	struct damos_access_pattern pattern = {
@@ -2780,8 +2572,6 @@ static struct kunit_case damon_test_cases[] = {
 	KUNIT_CASE(damos_test_age_ms_filter_is_core),
 	KUNIT_CASE(damos_test_age_ms_filter_interval_changes),
 	KUNIT_CASE(damos_test_filter_out),
-	KUNIT_CASE(damos_test_apply_scheme_filtered_sz),
-	KUNIT_CASE(damos_test_apply_scheme_filter_sz_unchanged),
 	KUNIT_CASE(damos_test_apply_scheme_quota_sz),
 	KUNIT_CASE(damon_test_feed_loop_next_input),
 	KUNIT_CASE(damon_test_set_filters_default_reject),
-- 
2.47.3
