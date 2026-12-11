Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958656;
	b=wZ8evmd9NdU49WyBk/Np11W/EjEQLJZWSF3NNE3B9oaj3xkeGYzJKpEoB22jL8UDRDE3
	 snnnma1oY3ulDhwW7cDuQctVOQeimK4YvTwWtea4fNzuCJBNp2VtYMH9mhBhdCm8Dc50/
	 KsW5LrlTId/95Fu2JY8BFLj1QCfoxxb5kbtz2QkcGApQvriXtOITWr4ICSiLnDd8knRmb
	 d1pL7l2VnCVt+xhNV7RBf6FGujE+rIZYBY5WZxm/RDSqz31WbXIYSUU8XBnpsBAOBeOwM
	 vI+pyV44Q2Y7er17BZzikLFT0+Uroby0RCMFEhcWcmUxB9e3GkOQcVAJX4YhbJBVqvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958656;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=PHTWyM3CYuVmu/ZtlX8Ryn0/f0MNHKIhAwtHVrsyDUo=;
	b=ThK4qTqCE+xKac2Fu9dptfgb20Jwu5W4cnMTMaUQdicbevnsaHtZeCRZQiP2EWcZr2ZQ
	 cC+mOm9LIkq3GQYc6aY0rkbfXJEAK9tEbfkWlAEvNqFHdPRUoF9hK7aURFYta8lb3QVE6
	 d01A4rIWm3M2bf4xFzFVYOsEpI2BNtwY7IzpccYfXQkSVnoJmwETiw4XTNdGhESsQV4Ha
	 lQgpg3norAKwC5LxpWaq95rkS6AlgqbsZVogZyRKx5zrrTmUfnxVdTm28muts2hrEpH1Y
	 t5Ll+LtCoFkyngzXUOqYFEtB2QaTHcLzaIgX8B9xMZ2UeJTV0fV8NgnLaAX3wSkcb3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NRoSfT61;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A186E606A31A
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 03:10:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A186E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NRoSfT61
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=PH
	TWyM3CYuVmu/ZtlX8Ryn0/f0MNHKIhAwtHVrsyDUo=; b=NRoSfT617MgNpiFYbb
	O+1nbetTalAaj7lCnCvkdXDLRPOxehnbvFMsF0vgICAdUDItAvGypQdxb63/Sipp
	vPXDuHnQ2J8Ic0V6dCjVZNUB/b1kcoTlWO46rbTiEdD3GjLkANlXMlXdaWDIGu5w
	w6RRYJxa6asNvvnnX/UoMNuzc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD339ddaRtr4znhOw--.27094S7;
	Fri, 11 Dec 2026 11:09:42 +0800 (CST)
From: liujinlong176@163.com
To: SeongJae Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v3 5/5] mm/damon/core: fix 32-bit overflow in probe_hits weighted average
Date: Fri, 11 Dec 2026 11:09:14 +0800
Message-Id: <20261211030914.2026084-6-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211030914.2026084-1-liujinlong176@163.com>
References: <20261211030914.2026084-1-liujinlong176@163.com>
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
X-CM-TRANSID:_____wD339ddaRtr4znhOw--.27094S7
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFyxCr18JF18CFW5tF13Jwb_yoW8JFyDpF
	n3tFy5tF43KFy7Za48Aa45Xr1rtr43Kr13ZFZ3tw17J3Z8Xw1YgFyxCayYkr1kJF92va4a
	vr97WFyDGF92vFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jsWrXUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC6BYZLGsbaXb9zQAA3U

From: liujinlong <liujinlong@kylinos.cn>

damon_merge_two_regions() computes the size-weighted average of the
probe_hits of the two regions being merged.  probe_hits is an unsigned
char, but the multiplication with the region size is done in unsigned
long, so on 32-bit systems the product overflows once a region is larger
than about 17 MB when probe_hits is at its maximum of 255.

The merged region then has wrong probe hit counts for the DAMOS filters
to work on.

Use div64_u64() with u64 intermediates for the calculation.

Fixes: 57c6332f2548 ("mm/damon/core: introduce damon_region->probe_hits")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 067def2627a2..a99a99cec11d 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3716,8 +3716,8 @@ static void damon_merge_two_regions(struct damon_ctx *ctx,
 
 	i = 0;
 	damon_for_each_probe(p, ctx) {
-		l->probe_hits[i] = (l->probe_hits[i] * sz_l + r->probe_hits[i]
-				* sz_r) / (sz_l + sz_r);
+		l->probe_hits[i] = div64_u64((u64)l->probe_hits[i] * sz_l +
+				(u64)r->probe_hits[i] * sz_r, sz_l + sz_r);
 		++i;
 	}
 	damon_verify_merge_two_regions(l, r);
-- 
2.25.1

