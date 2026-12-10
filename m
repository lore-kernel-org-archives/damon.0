Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871002;
	b=1cqG0E5zxLRUvxmT651pLS408HtdcDtU2SiMO/C0A1Dx661K3zG4TmuYStdhjnnhUouH
	 7VbPCGEZreqFi9/cRnWLwv7W2OSvJ7RcqAspNEbkr2XVxL0GUJq7HPiopYyawZdNRl8pV
	 iFtLwEjXQPegrt/9QNVWcOJHfJoGdFtVPczutf6EPyG+I4xdUNeyqHGQ2E0GZlWf68s8c
	 +NPaUGY/1KUQWopKNxxYL8O4osx62Zz7ogerUc20a6RHLjIJls/C73h6uTi9+uVPymivy
	 kOuopd9qzwwgrir2uCgefVHrjI6pOURhQ1BXzOvbN0FaIli0lNKSbGmB7b6RBLYF6cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871002;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=KSDEcLAMviKNb0Q/ml+9Y+PAvX3lor7+37GXS9DoauQ=;
	b=E5lIP1zKxIiu2M2T32yoyxSlp5T3W02GJ8LTWCJ5eypI79Fa5Y8y3bmCXZj88xmUmfls
	 cjEgCrI0F7a16tk5o3URU1JOS+iEUGGwELvFCuFAnsOxv/BG3gVw/qUT/QjbCrGRYqSjf
	 push6nJLNZH3MPOwiJg27IozaJn5lRkdK+iGDsYhjLzdjYi1rsQ+nqBb7MdbzcrNqmiF0
	 i2p+9Hy4YAJ8DQA7WLJAWQwa2rcTN8czDXWVoOgWwyy7O01omO8oviExpNe2GCiSRhJpU
	 +YpFdA/OWtRGIat08zbB5o1JLbJAgO/HpvpCsSHIti173fevTg6FodebRMAjrbqdAXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YPHjuyXB;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A94606A31D
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 02:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3A94606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YPHjuyXB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=KS
	DEcLAMviKNb0Q/ml+9Y+PAvX3lor7+37GXS9DoauQ=; b=YPHjuyXBRTL4bLbNA0
	x01vzKSg7H86QyK2u4yGyELmB8/SfRO8PJ05I3rH6/dUEUbu9YSgkerg+2RKjAtG
	ezsgtdKQASxDS9EgmfweW4anEwoq77siMYlCrmYMOmcsGzFQj1Ki5Ke6CiaIsMML
	xGr5tpoWcMrzfvwpBJbMZAvGM=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAXoJ4+ExpraLOfKw--.59516S3;
	Thu, 10 Dec 2026 10:49:35 +0800 (CST)
From: liujinlong176@163.com
To: sj@kernel.org
Cc: akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v2 1/2] damon/core: fix 32-bit overflow in age and intervals score
Date: Thu, 10 Dec 2026 10:49:33 +0800
Message-Id: <20261210024934.1501204-2-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210024934.1501204-1-liujinlong176@163.com>
References: <20261210024934.1501204-1-liujinlong176@163.com>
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
X-CM-TRANSID:QCgvCgAXoJ4+ExpraLOfKw--.59516S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxuF1UKF1kGw48CrWxXw1xuFg_yoW5WFWDpF
	4rKw15Kr40y343Za1Fyay2q3W5Cry8GFnxCas3tw1xAF4Y93WSgFW8Jw1YyF13Cr9rXF1j
	g39FkFy2yayqqaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jx-B_UUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5wA2SWsaE0BS0QAA35

From: liujinlong <liujinlong@kylinos.cn>

On 32-bit, damon_age_for_new_attrs() multiplies age by aggr_interval
in unsigned long, which overflows after about 72 minutes of monitoring
with default intervals, producing incorrect age values when monitoring
attributes change.  damon_get_intervals_score() multiplies sz_region
by aggr_samples in the same way, overflowing with regions larger than
about 200 MB under default intervals, producing incorrect scores for
interval auto-tuning.

Use div64_u64 for the age conversion and u64 intermediates with
div_u64 and mul_u64_u64_div_u64 for the intervals score calculation
to avoid both the overflow and 32-bit linking errors from raw 64-bit
division.

Fixes: 2f5bef5a590b ("mm/damon/core: update monitoring results for new monitoring attributes")
Fixes: f04b0fedbe71 ("mm/damon/core: implement intervals auto-tuning")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index a1ac9cd65c33..046f9acb1362 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -991,7 +991,8 @@ static bool damon_attrs_equals(const struct damon_attrs *attrs1,
 static unsigned int damon_age_for_new_attrs(unsigned int age,
 		struct damon_attrs *old_attrs, struct damon_attrs *new_attrs)
 {
-	return age * old_attrs->aggr_interval / new_attrs->aggr_interval;
+	return div64_u64((u64)age * old_attrs->aggr_interval,
+			new_attrs->aggr_interval);
 }
 
 /* convert sample ratio in bp (per 10,000) to count */
@@ -2379,20 +2380,21 @@ static unsigned long damon_get_intervals_score(struct damon_ctx *c)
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
+	return mul_u64_u64_div_u64(access_events, 10000, target_access_events);
 }
 
 static unsigned long damon_feed_loop_next_input(unsigned long last_input,
-- 
2.25.1

