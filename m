Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236261;
	b=5eirVYRIl3idB38rutd1qI6xbvJOVviUi7o4qxo1lXtLujEGptT2Kn+UuhDFgjBD8OFM
	 Y4UPSupUgDT2pDFdvblcXm1U84rzW08kiRMIWc37YJjPDAZ4NJJPVXsZiQtW2nmM9oIHj
	 pBf0slWeHsSiwJMcpRCWmd8giUzK/ErN88OBxStF2A1N0g39CsqI3oRCWpYxcfsHu20DN
	 1aQXDHZvhiTyYvRU8Prrt4b7p9NeFXzdasBq+6sU0xJrHmtS2ZUIR38PyDyrXN2qrKcqB
	 ZRe/+JwRpxJbJmhIyNShGjIpCuKZvSsbUTguZ8KwW7usjR782lFgDWlYHaGSolnDdLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236261;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Gw4R5kquwVo6hoMTJfgVGufEl/xedUMxcopLvXSY0NA=;
	b=i4MPMJddtNG3GceVGjHJI0lKwFwWxnXtRPH0P8kWrxQW36l67CG9VjNwYe7WTI2WnMQm
	 IDCUEGeSMYMzAElIY01ZpATMwfKqbFAYT0XvheJoX0eN84GUrlQ7Zi2ZjWDh3kJvMfB4G
	 p0k/T+3VpW8iV/0ShDRQvitIEiL5QdLpG7A56JZbeFLTe9SG0YSPAm+L0Gr8ox6HKeYZI
	 9jWAGIDrApluuUE9/9G8fTXYerxk+D6pVEyZCMEpvOVi3OYuRbW9vm5gU8XTexajhGCbE
	 fhBBvtFyxKJV6vF+K0SFG19g0qhxqliYQy3Mcmmnd7lZDNLTNalpjHtu4+eR92Id0pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="Ha/MChqC";
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A70B606A330
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 08:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A70B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ha/MChqC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Gw
	4R5kquwVo6hoMTJfgVGufEl/xedUMxcopLvXSY0NA=; b=Ha/MChqCv9p6jMH5Vm
	sh4jnyVyMTu0OmCZDoSg37csNlaKMap8ljBoPvTWslAxVve9vTvGBuSR+DWA7G2j
	ws/jRCfDYHxK9x2HN7bS+lNpyRQYwey9jUZr847UcMGf30ckn9sqQCPM473PTQHP
	FI1oKafDDXcaU5Efv8JU1Qr5I=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAX5pnrpR9r914XLw--.51307S7;
	Mon, 14 Dec 2026 16:16:46 +0800 (CST)
From: liujinlong176@163.com
To: SeongJae Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	Aveline Noir <jm5905938@gmail.com>,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v4 5/5] mm/damon/core: fix 32-bit overflow in probe_hits weighted average
Date: Mon, 14 Dec 2026 16:16:43 +0800
Message-Id: <20261214081643.3788770-6-liujinlong176@163.com>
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
X-CM-TRANSID:PygvCgAX5pnrpR9r914XLw--.51307S7
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFyxCr18JF18CFW5tF13Jwb_yoW8JFyDpF
	n3t34YqF43KFy7Za48Aa45Xr1FyrW3GrnxZFZakw17J3Z8Ww1j9FyxKa1Ykw1kJrZ2vaya
	vr97WryDGF92vFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jsTmhUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5w5HWmsfpe7SQwAA3a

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
index 51917d8c1e78..c4d06f6fc78b 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3724,8 +3724,8 @@ static void damon_merge_two_regions(struct damon_ctx *ctx,
 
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

