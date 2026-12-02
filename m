Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178522;
	b=WFpfDOh4TKjB3pEf+CkaM6VQmfSmYcTc0fuOeAa8FQ+lDMZrI6XG4mCR/6hhiAm6AQK+
	 dSvtrmaCAukLhXKLws9CrpcvWfj29frPtiRBXrc66RGS69jL06PEi4eWK5IMDNMUOjfO2
	 sa2GBpNqcS3O6orXKKVWUSi7wPbHpU3teVMg+OhNf04F9aaN1CreUHMmVfT22CdVFCu86
	 teWcAeSE3h49boj/52H/p+8jJyiRyLSOrncE1ibPJqBABsIMLK8y+lZ7K5tp1+zWedkmR
	 wZxVGIWG9DrcDI2taGuqA9Hs4tmAd7ebPZ9Y/6HXaWXR+8kWnbPIga+2SCty5L3+2ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178522;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+rzBAV+nzFWvvtQcZ85/JGAuq/UiHFLxPLBgLSWW7M0=;
	b=w5iVlxrnnLnA5VSM9PgwzFH6bIwxR2muexkkAU4ly8GH2QMmAJonxrtksHLuh1xLPbHQ
	 m2Z+UkZQjsnb6ORA8busBw95ZjQbz/mUk2FcSjo3DZaakvU+N+hLeBKZzWiA5l4e3GQZG
	 5uyuCnEqHvh35Bv9kw/Yxn34cwRIGxDnDrh2MY8/giB96/viCIJomIg2rjK9vz14zEYZY
	 Zp2IQglsiMuas91QDWXq7GYgCvd9cYs8tWvjgU/QHxN+PjOZoagjULAJtacKbIVUaWm8w
	 hW3wu32mxBpLsehHFahsDkQ/+4uIP5k0Blm58gEY+vO1oWHhTo9U1oaksRKD9NPcJFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ox/eKoZV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9932606A6A6
	for <damon@lists.linux.dev>; Wed,  2 Dec 2026 02:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ox/eKoZV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E53D1F0089A;
	Wed,  2 Dec 2026 02:28:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796178521;
	bh=+rzBAV+nzFWvvtQcZ85/JGAuq/UiHFLxPLBgLSWW7M0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ox/eKoZV2Z0iFgdOPOV07gKcd+LhiLOdbl577ewYo7xo5ngw4vbvpTk3GVtLI7EqX
	 vDtZqiZ4Jz2fI2QeXZRSUDVAplxhe8wQqpZUsniIb3/6HpsNS7KDsOrG5oRlq+zMXO
	 WUvqOe8+MCYND56eB5ptHgSTyhZfxfqt0kZrhuNM+zVVPVbma9Oq3C0rvcDuGcFzdV
	 qVeUYyiFfm2qw7lhAk8V+0fHaeo/zbdpu9WpTUybsjNzGvdBZUy/BTRPf7xre3CKqT
	 4pUIESUu4VVZl+476fVDag/ileKu1hZe+MVVTfC51HpNxf39wf7m3MeFQy4gShqmw2
	 nEdQjMF/V+wyw==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH v3 2/2] mm/damon/ops-common: use probe hits weighted sum in damon_hot_score()
Date: Tue,  1 Dec 2026 18:28:31 -0800
Message-ID: <20261202022833.93546-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202022833.93546-1-sj@kernel.org>
References: <20261202022833.93546-1-sj@kernel.org>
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

DAMOS finds memory that is eligible to apply the action, using DAMOS
core filters and target access pattern.  If the total amount of the
eligible memory is larger than DAMOS quota, DAMOS selects memory to
apply the action based on their relative hotness and the action type.
For migrate_hot action, hotter regions are selected.  For migrate_cold
action, colder regions are selected.

The hotness is calculated using the age and the access frequency.  The
frequency is counted by the traditional access monitoring and saved in
damon_region->nr_accesses.  When DAMON is configured with data attribute
probes and probe weights, it runs in attributes-only monitoring mode. In
the mode, the traditional access monitoring is skipped and therefore the
access frequency counter is not updated.  If the mode is enabled at
runtime, the counter would have a stale value for the remaining
aggregation interval.  Though the counter will eventually be reset after
the aggregation interval.

Assuming the counter values are zero for the above mentioned reason, the
prioritization logic will show all regions as having zero access
frequency.  For actions that prefer hot regions such as migrate_hot,
regions of shorter age will be prioritized.  For actions that prefer
cold regions such as migrate_cold and pageout, regions of longer age
will be prioritized.  No real access frequency or the attributes
monitoring results are considered.  It is only chaotic and useless.  It
could be even more chaotic if the counters have stale values.

In the attribute-only mode, probe hits weighted sum plays the role that
is similar to that of the traditional access frequency.  The adaptive
region adjustment logic uses it in the attributes only mode.  Do the
same for the DAMOS quota region prioritization purpose hotness
calculation.  Replace the access frequency with the probe hits weighted
sum for the hotness calculation in the mode.

Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/ops-common.c | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
index 38720794c9fc..adbdba6dc6da 100644
--- a/mm/damon/ops-common.c
+++ b/mm/damon/ops-common.c
@@ -165,6 +165,25 @@ void damon_hugetlb_mkold(pte_t *pte, struct mm_struct *mm,
 #define DAMON_MAX_SUBSCORE	(100)
 #define DAMON_MAX_AGE_IN_LOG	(32)
 
+static int damon_freq_subscore(struct damon_ctx *c,
+		struct damon_region *r)
+{
+	unsigned int num, denom, samples_per_aggr;
+	struct damon_probe *p;
+
+	samples_per_aggr = damon_nr_samples_per_aggr(&c->attrs);
+	if (damon_has_probe_weights(c)) {
+		num = damon_probe_hits_wsum(r, false, true, c);
+		denom = 0;
+		damon_for_each_probe(p, c)
+			denom += samples_per_aggr * p->weight;
+	} else {
+		num = damon_nr_accesses_mvsum(r, c);
+		denom = samples_per_aggr;
+	}
+	return mult_frac(num, DAMON_MAX_SUBSCORE, denom);
+}
+
 int damon_hot_score(struct damon_ctx *c, struct damon_region *r,
 			struct damos *s)
 {
@@ -175,9 +194,7 @@ int damon_hot_score(struct damon_ctx *c, struct damon_region *r,
 	unsigned int age_weight = s->quota.weight_age;
 	int hotness;
 
-	freq_subscore = mult_frac(damon_nr_accesses_mvsum(r, c),
-			DAMON_MAX_SUBSCORE,
-			damon_nr_samples_per_aggr(&c->attrs));
+	freq_subscore = damon_freq_subscore(c, r);
 
 	age_in_sec = div_u64((u64)r->age * c->attrs.aggr_interval,
 			     USEC_PER_SEC);
-- 
2.47.3
