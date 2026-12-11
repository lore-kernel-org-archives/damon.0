Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958634;
	b=mFXCdKdK0YfoK5lN/Iwq4eEye99d7k5sxA8/aTcgtC7EALoox5CDs38s+GJoTGbARb0b
	 9s5yi6yGcfDmNgpGrcDHVWGwgXB/wVbnpeAuYgXAB2HQlkuz8vTIUyqMfE1qWOBgobXyh
	 tqn1l9xFy9pTIgBm5njuH4gkqUETlo23H1pZvp23WFgg34TBl4tW396MXe1p9YB90+bPQ
	 q8pXDzA7MJ6/9Un2FZ74TV3SYALqcqwX6oK/UBCjzFpKuQA5Jw1VIcjvC7fV25hvrlq2T
	 gA2o0NZGXszjEq09/s1VIlTrv4qwF5Z25FZf1mKkIUdEHW2WqwAJ4x+NY0UsLKlwBeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958634;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=RLiidAGFszSEjMLp/nTPBp9URwGQWNtRCllFSjFRQBM=;
	b=JOcNgv/rEAIvl1kK+sDrWoTIPDjJmXV2yh9/7oOwwEV42iSDslOSWpZdyLhcHyIJqtcp
	 j1QU40PcmWQ3l1MnsuLVPs4FbbI+fHAtOfW4bUfbrsaAB/n54QautGYoZOL1b/vbinRTM
	 CcLKjok6KfuTeGNGH+jAIo/ifbxVGQsdbeKv9VroBXANk1ewvWjkEiSPfgyAeabWxIyK0
	 3F5j3dipz2rXEwTS2cTX5hqfDMUQV/AozibDg2KJHpP5YoDOlEbIAs32knzLJG2t79aT8
	 cbMRi3mPJcdO34u0YMYzELuBLZZzf3xAbiS3OqKSfzhFAsH7HoCDOjW4Ap72mguJMmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mgAoA7nK;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4351A606A31A
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 03:10:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4351A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mgAoA7nK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=RL
	iidAGFszSEjMLp/nTPBp9URwGQWNtRCllFSjFRQBM=; b=mgAoA7nKQ1tXVFmx1W
	/IjbM/CtE7rE0sObeXs1HO7uxG6cI9Ts/Bc3ILiGRHeQ7hOoCYBTR21DstyXCWep
	KwKcpBio9wGTsAaC4v+D9URrBCrF1uUdgyGqduKbZwKEZF/MQThCeRGxZSjOf8oN
	UxYetcVyCqdobvFCJx5WIsHh8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD339ddaRtr4znhOw--.27094S6;
	Fri, 11 Dec 2026 11:09:39 +0800 (CST)
From: liujinlong176@163.com
To: SeongJae Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v3 4/5] mm/damon/core: fix 32-bit overflow in age weighted average
Date: Fri, 11 Dec 2026 11:09:13 +0800
Message-Id: <20261211030914.2026084-5-liujinlong176@163.com>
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
X-CM-TRANSID:_____wD339ddaRtr4znhOw--.27094S6
X-Coremail-Antispam: 1Uf129KBjvJXoWrKr48Cr48Xw13Cry5CFyUJrb_yoW8Jryrpw
	s5tw1jkrsFgFy3Zay0yFZrZFyjy39xKr429a90yr1UAFnYg3WY9FWfGay2kanFyFWxGay3
	Zr9rAasrWFyqqrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jsuc_UUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC6BMYK2sbaXP9LAAA3z

From: liujinlong <liujinlong@kylinos.cn>

damon_merge_two_regions() computes the size-weighted average of the ages
of the two regions being merged.  The multiplication is done in unsigned
long, so on 32-bit systems it overflows once age times the region size
exceeds 2^32.  age grows by one every aggregation interval, so with the
default 100 ms interval and regions of about 200 MB this takes only a
few seconds.

The merged region then gets a wrong age.

Use div64_u64() with u64 intermediates for the calculation.

Fixes: fda504fade7f ("mm/damon/core: account age of target regions")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index ff323d74d3b1..067def2627a2 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3710,7 +3710,8 @@ static void damon_merge_two_regions(struct damon_ctx *ctx,
 
 	l->nr_accesses = div64_u64((u64)l->nr_accesses * sz_l +
 			(u64)r->nr_accesses * sz_r, sz_l + sz_r);
-	l->age = (l->age * sz_l + r->age * sz_r) / (sz_l + sz_r);
+	l->age = div64_u64((u64)l->age * sz_l +
+			(u64)r->age * sz_r, sz_l + sz_r);
 	l->ar.end = r->ar.end;
 
 	i = 0;
-- 
2.25.1

