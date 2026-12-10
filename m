Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867794;
	b=qR6zNJLB3UyKQB67sVhNaIIB1nv0yH0gPy5cczToFprXY9LiA7Vo/JLVUcUgaE94A+3G
	 yJ9ddog45IouQjskq5yRxiloSiK+72DC48WkOgO4kJu9RdHPLjbCQh2MlFsEkW3Ev+C8K
	 bcibJvNx0SW0XwiRCZIApsNLTz9ZkoFIecIq9cOynHkqR7KHZhC+mZHqf3n30XHjG2NFL
	 IbKEA06CyQpNhkTzhQYUHmt0ZnMSq+vfgPG5k4kMXCkofuV1Myul1u7etNXEE5dW8+jKA
	 D267bCtUeSSHht+K5e2kb2j35oABNN7yvgvI+5CNteOA4qwUM3jJMlMx9YIH0HHJQOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867794;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Wwblaf8xspkU+4xzpJrrIuvq0TxwIFUx/Bn2xo/yklo=;
	b=3e+UX0oCK9v893d0Ec8/kmkCo/34CwT+Kg0lo8bNH0S7r4u2NV2POaEjybl/9sNL4iDX
	 myMpZKIBoA8WqaK6uRY4zPzzb4JObEI5F/ZxPHY64Lj7qgVhopKe3ib5Om+wk4hiIjBdZ
	 MVMx5fj0yLdMwbPvax9xsA8O0bLMW0NUvv9BUwJaTSSlNAUXx26bfhu1qM+aJYXp0K9Rv
	 FCNSY+pRotOMyai4eMZtkQnnmQWnejK+88d3oY28EqZpeFl22GLGftV1DIsbjt1KJrUrr
	 XN5iqDGNjGzCwICh5e/s8jBMKIUH2F+rtxm3zFTXhc+xG7Oodh90NF1XIqrL9McQi1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RtXvwy66;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1720606A31A
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 01:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1720606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RtXvwy66
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Ww
	blaf8xspkU+4xzpJrrIuvq0TxwIFUx/Bn2xo/yklo=; b=RtXvwy66exBDFf/X89
	q6eER4CF04RHeRnJsgfIi6HKJdfKQ8IqozbTDyHFDjAWvdXVKM9CaRvsnuToVfgK
	hsQB45DUaq2BuSdW1FcCWvFn52gmc18kzhyrYzkszAXEGcbGzoqJg5rD1vPBaYdJ
	UkuVJy5E/SUcekix09pHRvj3Q=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3fyK0BhprxhWCNw--.59629S3;
	Thu, 10 Dec 2026 09:56:06 +0800 (CST)
From: liujinlong176@163.com
To: sj@kernel.org
Cc: akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH 1/2] damon/core: fix 32-bit overflow in age and intervals score
Date: Thu, 10 Dec 2026 09:56:03 +0800
Message-Id: <20261210015604.1486685-2-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210015604.1486685-1-liujinlong176@163.com>
References: <20261210015604.1486685-1-liujinlong176@163.com>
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
X-CM-TRANSID:_____wD3fyK0BhprxhWCNw--.59629S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kw4rtw4fuF18Kw1kCw1rWFg_yoW8KrWkpF
	4fKw1Ygr48try7ZanYva9rXa45CryxGFnrCas3Kw1fAFs09w1SqFW8Jw1YyF1akry7ZF17
	X39Fkry7AayqqFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jxfHUUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5xYQI2saBrbtjgAA3g

From: liujinlong <liujinlong@kylinos.cn>

On 32-bit, damon_age_for_new_attrs() multiplies age by aggr_interval
in unsigned long, which overflows after about 72 minutes of monitoring
with default intervals, producing incorrect age values when monitoring
attributes change.  damon_get_intervals_score() multiplies sz_region
by aggr_samples in the same way, overflowing with regions larger than
about 200 MB under default intervals, producing incorrect scores for
interval auto-tuning.

Use div64_u64 and u64 intermediates for both calculations.

Fixes: 2f5bef5a590b ("mm/damon/core: update monitoring results for new monitoring attributes")
Fixes: f04b0fedbe71 ("mm/damon/core: implement intervals auto-tuning")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index a1ac9cd65c33..f02b988b0845 100644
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
@@ -2379,15 +2380,16 @@ static unsigned long damon_get_intervals_score(struct damon_ctx *c)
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
 	target_access_events = max_access_events * goal_bp / 10000;
-- 
2.25.1

