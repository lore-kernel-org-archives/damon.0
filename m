Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236244;
	b=DH+NB3oSVFfDYI6KOIqE/1ZuBLWLUMpfpMkI722FhHdVlSiMWJ2zKQdjcFXiBSi+xr1q
	 Qwd3/jQWqAVHgKKselny7y/IWRKMqDJNEuvlzpOvQhLxgKjCa1tJ3ZuPWypXIhFXdnoF2
	 xlFPpFmuctRzOB+jeZulfbeHEpefz+Mw+gc9lT6MVWgHAZanFmrv16Wexj6/5z9qEgqTh
	 oB2iWyVUQmfhIoAw/VfWQH6pFsr2Xn0mi/Dhycvb+5+7sUJ0nbTYpvu4JJAXDaOQKvikz
	 EbK/T8vwp3QSGUZU6N8nwPGAxU1sRJP3/sIZrmaP6VIYUvJiILANGBjv9Hz9IR5P+SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236244;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=yECK86ZWmL/mZcB/+Nzc6sQj1B5wOvIcIX0NBEUm59w=;
	b=qBYiat//QXGvGCJI+biXnbl+wr9yau/5Yd7n7V9+gJKqdbJHvx96UlEcS9dOA3wymwdN
	 Fv/lDca72WncN9AhHGFi4+LCWq2jq20T/d/6Exi/VP4fgqOw3RGFnXJ5FDLWI/LZK994i
	 Q+SNaxGHOWddBmW3SB/1RpK/alPRyKPMK2nA4gN4tV4wszrMNYm0+qZ3oLAYledehpJkS
	 jMva1YxWwd+WRxCzWbUa6SUZ5QHRv2Rlq585U5h2VymKgwP++hl2e0SXrJsALIoRBPBHE
	 bgtcI8rxhhp3akJCh017bypKkMSIEFpDtiEAT1De13I0hGjT1x9Z46ULje6ehUaAtVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CbAfKqNl;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A07DB606A69E
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 08:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A07DB606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CbAfKqNl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=yE
	CK86ZWmL/mZcB/+Nzc6sQj1B5wOvIcIX0NBEUm59w=; b=CbAfKqNlkEL5pKQcp0
	r9/sepHKSixL+1LjK9KSGaZG2fgnLZITJltMatH7h1dmcahJoETopKqtYa79gBDS
	1QUOUYl4FTquWTMoLmKAiKkdHJmFJbdPeaZZqWj4a1luY1m0RJteOW3oVuNESjT+
	GibMEJWzGTUfFJatoXAYQBw5w=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAX5pnrpR9r914XLw--.51307S5;
	Mon, 14 Dec 2026 16:16:45 +0800 (CST)
From: liujinlong176@163.com
To: SeongJae Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	Aveline Noir <jm5905938@gmail.com>,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v4 3/5] mm/damon/core: fix 32-bit overflow in nr_accesses weighted average
Date: Mon, 14 Dec 2026 16:16:41 +0800
Message-Id: <20261214081643.3788770-4-liujinlong176@163.com>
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
X-CM-TRANSID:PygvCgAX5pnrpR9r914XLw--.51307S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7KryrZF43uw1kZry8Xw4kXrb_yoW8Jw1Dpa
	n3tw1j9FsFqFyDZa10ya47XFn0k39xGr43ua9YkryUAFsIgw1YgFyxZa4jkrnFyryxGay3
	ur97KFyDGFyqvr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jJWrXUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC6A1HWmsfpe2ZCwAA3W

From: liujinlong <liujinlong@kylinos.cn>

damon_merge_two_regions() merges two adjacent regions and computes the
size-weighted average of their nr_accesses.  The multiplication is done
in unsigned long, which is 32 bits on 32-bit architectures, so the
product overflows once a region is larger than about 215 MB with the
default 20 samples per aggregation interval.

The wrapped sum gives the merged region a wrong access frequency, which
DAMOS schemes then use to decide which regions to target.

Use div64_u64() with u64 intermediates for the calculation.

Fixes: b9a6ac4e4ede ("mm/damon: adaptively adjust regions")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 68f54cd6e623..70d90ec7664a 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3716,8 +3716,8 @@ static void damon_merge_two_regions(struct damon_ctx *ctx,
 	int i;
 	struct damon_probe *p;
 
-	l->nr_accesses = (l->nr_accesses * sz_l + r->nr_accesses * sz_r) /
-			(sz_l + sz_r);
+	l->nr_accesses = div64_u64((u64)l->nr_accesses * sz_l +
+			(u64)r->nr_accesses * sz_r, sz_l + sz_r);
 	l->age = (l->age * sz_l + r->age * sz_r) / (sz_l + sz_r);
 	l->ar.end = r->ar.end;
 
-- 
2.25.1

