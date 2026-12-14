Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236245;
	b=givwvRWXl2Y8bX5NHWDx6CX8J6hXycw7qCNNamSDX6/kllIEoZxT6jjfDBdtWYV9FULz
	 m60uxBeSqtx6NRmjmgXxCcRX0TNOtWZdliQkjEPnK3aKWaWQD68Vcj+I8QBng3q70zC+r
	 yPoj3POj+JT1W/9cmPn2B7omS+DpynEkMXoRPaDlszhVhZnBVAZ6oXqZlBIYv7Kn/9KCl
	 CmmHimBLsk8ZPsIOzvejiRY2f6iqSMzG9ruQJPiiO5tiuOCxZEh2CgywgZ6xM2vPv6/yr
	 L5jrpC/e1X5jEbjQYq2vl6LffdUxiCNPrAhoUT+3R7yo1EgCRo090s8dmYdRTU3PUUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236245;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=lzc508WoObSdFllEg6yWKIk8S5uP6XPfniBaCnvVCwk=;
	b=AmC1euv6Yggin2xkL6AHKqBvz0AyRY0RjY5DCnUiucgwVzjOc0btWuKI1CderllkxEQf
	 doOHbwA/xzap3XYAPnXo671eSJn9W0EUXk9SqOrIlB5XsRCuFhoWD5x5X3EBMyGz70Q/N
	 W6I3zhlqyzfA20J9tFxQldBnW9LubPSlt2ZMlURBpv0B1s7e/rfCvJdGhfuOXo31CC+NA
	 UqP8TXSiNDMe85+qe6t8FFdEj6j5XBVAH2q7cgqeR6GMaT59jemeXaSs9XipQLdQbPif0
	 kSJCpurE/Wipe4dA7/QFTFf/GZGBtbSR6YWDeq2JWdZUDYDKpFGC4Tl1SJBOWwDXDIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L8h8v74Q;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ECEA606A693
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 08:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ECEA606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L8h8v74Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=lz
	c508WoObSdFllEg6yWKIk8S5uP6XPfniBaCnvVCwk=; b=L8h8v74Q0KF5KeYUE8
	148JP63VFhSeKbQMShU3zygjz2TLPW/haDOxXENWkBA7MsC3xGbk97pFhdI9/LfW
	LDmYu0C6hEPIaHjGXTPAt7SeXGkykKQ14YzHV50BVSQ9i2K2H7C6WjilIfYAHzos
	jLj8WJR/U3Pj4bgrlati+r9iM=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAX5pnrpR9r914XLw--.51307S4;
	Mon, 14 Dec 2026 16:16:45 +0800 (CST)
From: liujinlong176@163.com
To: SeongJae Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	Aveline Noir <jm5905938@gmail.com>,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v4 2/5] mm/damon/core: fix 32-bit overflow in intervals score
Date: Mon, 14 Dec 2026 16:16:40 +0800
Message-Id: <20261214081643.3788770-3-liujinlong176@163.com>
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
X-CM-TRANSID:PygvCgAX5pnrpR9r914XLw--.51307S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxWFykur13WFyDXryDJw4Utwb_yoW5CFy3pF
	4rGr15KrW0y343Za1SvFyxX3W5Cry8Wan8ua4ftw17Za1Y9r1FgFWUtw1Yy3W5Ar9rJF1Y
	gwsFyFy29FWqqaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jvq2NUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5w1HWmsfpe3SCgAA3T

From: liujinlong <liujinlong@kylinos.cn>

damon_get_intervals_score() accumulates the access events of the regions
by multiplying each region size by the number of aggregation samples, in
unsigned long.  The product exceeds 2^32 once a region is larger than
about 200 MB, with the default 20 samples per aggregation interval.

The wrapped counts make the score wrong, so the auto-tuning selects the
next monitoring interval from values that do not match the access
pattern.

Accumulate in u64.  Calculate the target access events and the score in
the way mult_frac() does, by splitting the division into the quotient
and the remainder.  div64_u64_rem() and div64_u64() are used instead of
mult_frac() itself, because mult_frac() would do 64-bit divisions that
32-bit builds cannot link.

Neither max_access_events * goal_bp nor access_events * 10000 is
calculated, since both can exceed 64 bits on large systems.  The score
is calculated as the quotient times 10000 plus the score of the
remainder, and the latter is again split into two steps of multiplying
by 100, so that no product exceeds 64 bits unless the target access
events exceed U64_MAX / 100.

Fixes: f04b0fedbe71 ("mm/damon/core: implement intervals auto-tuning")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index dad66a02d9cd..68f54cd6e623 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2479,20 +2479,29 @@ static unsigned long damon_get_intervals_score(struct damon_ctx *c)
 {
 	struct damon_target *t;
 	struct damon_region *r;
-	unsigned long sz_region, max_access_events = 0, access_events = 0;
-	unsigned long target_access_events;
+	unsigned long sz_region;
+	u64 max_access_events = 0, access_events = 0;
+	u64 target_access_events, score, quotient, remainder;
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
+	target_access_events = div64_u64_rem(max_access_events, 10000,
+					     &remainder);
+	target_access_events = target_access_events * goal_bp +
+		div64_u64(remainder * goal_bp, 10000);
 	target_access_events = target_access_events ? : 1;
-	return mult_frac(access_events, 10000, target_access_events);
+	score = div64_u64_rem(access_events, target_access_events,
+			      &remainder);
+	quotient = div64_u64_rem(remainder * 100, target_access_events,
+				 &remainder);
+	return score * 10000 + quotient * 100 +
+		div64_u64(remainder * 100, target_access_events);
 }
 
 static unsigned long damon_feed_loop_next_input(unsigned long last_input,
-- 
2.25.1

