Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580744;
	b=RKZRP80B2pDOcPu17mOXsRE+uBTNLRWVGSm/axwfz/iBYGv7UGqcWl04GWZ5HFjmDSaq
	 nVqHPEWqoyFZdTO0Fze6g48vcMyQXrs8MkBIz9j4NG0i9GZ50DrQfrFeLBUsDOFpuDBKC
	 T/axFM0oXxKc/ISJvkBJsbgRwnwWnEhqv5Mt7UAEBJ6FoEkIYuzPiA7yukM8GA8NfhAS1
	 V1kHVH4nigZakmd8PgcbmN2b5CwBlYH5eGmYtgkBaN2av1u4dSNw4NnQKxcFX0hflt8f6
	 EgIXuwyB6EqOjD5zaN4ZuwwiiFKcaKReNR9QgN96uki7SKOIBHqKpyhXjA1ufYUEzNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580744;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MC4LFPGQy6He8MzC/pioiuorWb9K/nEX/P66tPEW0Qg=;
	b=jZEEpUSNLl2t/oT6qDKAPaa+0Cz/5Y5aaxF/vzLb9x8TUSDapn8JQRYEplyE64LHPlfW
	 MYSrbTIz7z8pWsOR1Qrtbb9Zajei4yFozh5kIOZsjOMuw3XGQ1JWV/VSAXBtFPIxvGLky
	 TFyQwQzOJWSPjpu1vTjY3WezV9vK7iRNki8tOP9IZ1vpCMK0wVhz9CAGB+MPK5Q4I2SI3
	 XGo8IRxNnkqRGTtDjSLRe5XETtCoFqPXV4EIe17wtqUMGhoHjJqIWpPjOXAaV1PK4AHus
	 nCDiQxsqx7wyUJn47x9L4Nkvg+a3UH3Nx/Hou4dzKM7xafMEOvFSehjWhNsp+hSV22w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKn+Oxco;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA9E606A31F
	for <damon@lists.linux.dev>; Sun,  6 Dec 2026 18:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKn+Oxco
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEDE61F00A10;
	Sun,  6 Dec 2026 18:12:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796580744;
	bh=MC4LFPGQy6He8MzC/pioiuorWb9K/nEX/P66tPEW0Qg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fKn+OxcoRZWTXYVOVEPzt+PkTmi87WaplscLr/fdCAOiASLmGPq/vDBy9Ezowdl5f
	 ZlEFTUTGRtq/vWagcKUnrAzT0dcHN1lpbpFg2LLYVE9FVTuP/wmti9iD2sW+42Db3k
	 p7DK0xM1yuMixjRbJPIlxz76nuNYHGig76BeQb4NqXw5SBvKTRHJjSnnhCA6WqlXUD
	 XIFoBKaompposxSLuwdXev7Dt81e3DMZUZ9mmu6gak6XvwqROB0gWNlco3Gldy/h4P
	 KaUm41c1+C4eJWRZ9jCj9Q/x231as17JLao+pkxe7WXFGnR86jPGjoQRp3Ni3IuYte
	 hbvmynU/ugcQw==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Aveline Noir <jm5905938@gmail.com>,
	SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH 1/3] mm/damon/core: preserve deadlines when tuned intervals are unchanged
Date: Sun,  6 Dec 2026 10:12:12 -0800
Message-ID: <20261206181216.85373-2-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206181216.85373-1-sj@kernel.org>
References: <20261206181216.85373-1-sj@kernel.org>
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

From: Aveline Noir <jm5905938@gmail.com>

kdamond_tune_intervals() calls damon_set_attrs() even when clamping or
rounding leaves the sampling and aggregation intervals unchanged. This
restarts the ops update and DAMOS apply deadlines. Repeated same-value
tuning can keep deferring longer update and apply intervals.

Return early when both intervals are unchanged.

Fixes: f04b0fedbe71 ("mm/damon/core: implement intervals auto-tuning")
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: SJ Park <sj@kernel.org>
Signed-off-by: SJ Park <sj@kernel.org>
---
Changes from v1
- v1: https://lore.kernel.org/20261204-damon-preserve-tuning-deadlines-v1-1-fc3aca86a76f@gmail.com
- Collect R-b: from Enze and SJ.
- Rebase to the latest mm-new.

 mm/damon/core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 6dfa31cd2207..cdf3e4eb3b65 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2532,6 +2532,9 @@ static noinline_for_stack void kdamond_tune_intervals(struct damon_ctx *c)
 	new_attrs.aggr_interval = new_attrs.sample_interval *
 		c->attrs.aggr_samples;
 	trace_damon_monitor_intervals_tune(new_attrs.sample_interval);
+	if (new_attrs.sample_interval == c->attrs.sample_interval &&
+			new_attrs.aggr_interval == c->attrs.aggr_interval)
+		return;
 	damon_set_attrs(c, &new_attrs);
 }
 
-- 
2.47.3
