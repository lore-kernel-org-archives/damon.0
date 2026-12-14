Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236242;
	b=UliBfOjp7/HNIdJRvrI1yqSbb3aN/w//VBASBGwC9Ea4ztJ65whGwV3jZpXDHRWhRO3b
	 r9LdEB0LV/pPHvLD4xgbSXa2UOzmrFPYb9mRK6/bP86EJseULwkCsY6Nm1j9XSWIIhO2S
	 W5lLggAx9Uswpx7Xh7BzlKU1m+duIllbPcV8Am4dFoxA4irywNt0R9Mzhp9q/L4h5OoNF
	 7msB4gXtVGkFXkpX4i+9MpWn9kII3gqXA7DMFEHNYyAu+vD7WKIy8Cgx/kG7F/mqpzRMu
	 Buh1Cf3+U7+ufC8+cgNPTP/5D399VA2KHdnzIS1+0ZJ++d6GzzlJm6V2LyURASbv9WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236242;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=o+aq6Ha4xMoErfbnA/ZXbgL+IjM/Y9MDIvORI6Ka0vU=;
	b=yH2INwhutQjHIwMDsQ43DBOjrQ9XLEcJJVrcaBtlkanK0zHk6MyFcvL0BD8ALFLm1iKH
	 2rMtlzoCfthCZGVkBi0ysqNRTJUcY55mhh9JuKL1dwZZOUszHIfDYXeim+yMJIlYPd3Gl
	 PP5y5Zd6AyuA3F6bsXSxdUOmV9VFNk+b4vvZkpkqqb5hlKiY2CiCxAYJV++GLhAv/HtMK
	 FhhiPY/uzWEcnrLb6pLyhvGWeNJ4kwEBm7vb8dz89ZBsO+x5qsdsvS7n4lk3M0A7KYMRg
	 P6A1d23wJIbqjQMC8gwExA8Tt0/1bXKQWtoxxltcS3De9C70jzSZpqt/l1GaZQssh8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YIDcdaMe;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E54606A6A3
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 08:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1E54606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YIDcdaMe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=o+
	aq6Ha4xMoErfbnA/ZXbgL+IjM/Y9MDIvORI6Ka0vU=; b=YIDcdaMejytnBnyV39
	v259kMiWH0yT/DFX1N5gjTaQ3sJPt4z52+Zj7ll+vv6QW6JxPPWpQosAcRJqEA0O
	g6qd2SaJMPUi3betl1HTY3Sl3r3weJIl8rXNUVr4m9hYPQ3uTa1wf//7xtaJ/uGF
	KH0EdpHz63PMg/go4ucH7Lho8=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAX5pnrpR9r914XLw--.51307S3;
	Mon, 14 Dec 2026 16:16:45 +0800 (CST)
From: liujinlong176@163.com
To: SeongJae Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	Aveline Noir <jm5905938@gmail.com>,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v4 1/5] mm/damon/core: fix 32-bit overflow in age conversion
Date: Mon, 14 Dec 2026 16:16:39 +0800
Message-Id: <20261214081643.3788770-2-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261214081643.3788770-1-liujinlong176@163.com>
References: <20261214081643.3788770-1-liujinlong176@163.com>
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
X-CM-TRANSID:PygvCgAX5pnrpR9r914XLw--.51307S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7trW7XFW7tF4DWw17CFyDWrg_yoW8Gw1DpF
	Z3tr18Gr4qqw15Xw15Aa9rJ34Ykr9rGFW7AF93K34jkFZ0q3W2qryjvrWYyFnFkry8AF4j
	vry7ua4UZayDJ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jxeOJUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5w1HWmsfpe3R+AAA3i

From: liujinlong <liujinlong@kylinos.cn>

damon_age_for_new_attrs() converts a region age from the old aggregation
interval to the new one.  The multiplication is done in unsigned long,
which is 32 bits wide on 32-bit systems, so it overflows once age times
the old aggregation interval exceeds 2^32.  With the default 100 ms
aggregation interval this happens after about 72 minutes of monitoring.

The converted age wraps, so region merging after an attributes change
works on wrong ages.

Multiply in u64 and use div64_u64() for the division, which avoids the
32-bit __udivdi3 helper.

Fixes: 2f5bef5a590b ("mm/damon/core: update monitoring results for new monitoring attributes")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 9995df4d9a61..dad66a02d9cd 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -988,7 +988,8 @@ static bool damon_attrs_equals(const struct damon_attrs *attrs1,
 static unsigned int damon_age_for_new_attrs(unsigned int age,
 		struct damon_attrs *old_attrs, struct damon_attrs *new_attrs)
 {
-	return age * old_attrs->aggr_interval / new_attrs->aggr_interval;
+	return div64_u64((u64)age * old_attrs->aggr_interval,
+			new_attrs->aggr_interval);
 }
 
 /* convert sample ratio in bp (per 10,000) to count */
-- 
2.25.1

