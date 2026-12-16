Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433505;
	b=b89OcGAd5Z/tntni/co/W3m1Upbdc+i3shegV2IeF2C4hgTm2ctICJvEs2HVwMNw++KH
	 BAbztWjw9jOwvcja4niLHZbgtKRhK6H81pW5veUEnQFXOr5f9fUGE9xiixC18A/w+E7Ig
	 2CYzEmOhiVQ2KGMA9qGk3Hr9Lk4Oly9TY3I2D0DUgezb7q12qOEA8N9VFwTIf8g7Szv2/
	 bA6IaLjcDOp8Kh6f+4u83tY6S1iammfqWbx1b9tfBRGGCL5R0+KKmGqKUOOxz3WpeKl9B
	 tIaLFP17bjqTZrPugPPA+GRrCMplxrJzPIdx4jeH53hGzHSvdI9rSYUyFi7TdY3FUkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433505;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Bbujr8iHM/BxTNUfZ+v2O52cLrnocLZqigEb1F23tDw=;
	b=RIdXbkEghYq2qB36O501+yBI/AyrylOUuIM2LtDOUKQjurBYLjj4/qRBN+HxhD5m9dvh
	 se3Myjkfey6BqsrPA0olyX3LrCgVD6FIXX5bEp0uncjcYhzdT+zqx/y52RbrFa0RS5g9C
	 37iqADVHxYeNDmIzPUSjx0o8jEcJTDqumosG4Plp8wGG4gkAiDkKmQgS8YndmS9Yhou5/
	 YJs8YqzpISwaaj/PTrWPTjRqq6dxFhFB2HQg5cquBVn0lT/9jgqlMLmKs0bdIbZkTb3KV
	 DHXalaoYvtkAB05tY0rr1DSCW24Dniq6NL/0vqLnAWQQIUJCgZDJwczMDTFEzylO+Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lpm8zrpg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F75606A320;
	Wed, 16 Dec 2026 15:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lpm8zrpg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A1251F01562;
	Wed, 16 Dec 2026 15:05:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433505;
	bh=Bbujr8iHM/BxTNUfZ+v2O52cLrnocLZqigEb1F23tDw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lpm8zrpgBV10bzCnXKme8V6qjBEfi8zJYfgLNtVXGXHGUaBh61/QRb9JOfAFDYkQl
	 DTuotLzE9U24o+X7zeIfHdTmnwUkTRHX9YgbVBipozHjow3DqRYB2LgT6ZU09Gq/+H
	 wzTypC3QBrKS0wt2O10myKF3fS30dFsZzz577+GiiDG88/Ht40qD2MJpnxYlRgWfdp
	 bSR7CQxJHwSVLXo5mNTiCs8gn127TPK7tgxwUqw5wIZd4UKfs0hI9rklsqpZ+iMjPK
	 YqjQK120wRi8W4z+GKQjOPDGkncNEG4EE/I9xMYFVPisd9jqNCXJ8cfiCWcigUcew0
	 um+g8WtdrMH2g==
From: SJ Park <sj@kernel.org>
To: stable@vger.kernel.org
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 6.18.y] mm/damon/core: do not update stat for core filter rejecting region
Date: Wed, 16 Dec 2026 07:04:56 -0800
Message-ID: <20261216150457.96628-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <2026121610-untoasted-duh-f658@gregkh>
References: <2026121610-untoasted-duh-f658@gregkh>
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

damos_apply_scheme() update stats for regions that were unable to apply
the scheme due to the quota.  Those are counted as tried and failed.  It
doesn't update stats for regions that were rejected by DAMOS core filters.
Those are counted as not tried at all.

However, the DAMOS quota-driven failure is handled before DAMOS core
filters.  Regions that would be rejected by the core filter can, hence, be
accounted as tried and failed.  As a result, users could show confusing
stat changes.

Fix by handling core filters before quotas.

The user impact is not critical.  No crash or leak happens.  Only the
DAMOS stat could occasionally move in an unexpected way.

Link: https://patch.msgid.link/20261129185631.89391-1-sj@kernel.org
Fixes: ab9bda001b68 ("mm/damon/core: introduce address range type damos filter")
Closes: https://sashiko.dev/#/bug/linux-9c51890e-a25c-4534-afab-ef33f22a9557
(cherry picked from commit 3bf51e1c8407258d5560bd0be4d480f26697a6d9)
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: SJ Park <sj@kernel.org>
Cc: <stable@vger.kernel.org> # 6.6.x
---
 mm/damon/core.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 369a58ad9c27d..a929ea7111f69 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2015,6 +2015,9 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 	}
 
 	if (c->ops.apply_scheme) {
+		if (damos_filter_out(c, t, r, s))
+			return;
+		sz = damon_sz_region(r);
 		if (quota->esz && quota->charged_sz + sz > quota->esz) {
 			sz = ALIGN_DOWN(quota->esz - quota->charged_sz,
 					c->min_sz_region);
@@ -2023,8 +2026,6 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 			if (damon_split_region_at(t, r, sz))
 				goto update_stat;
 		}
-		if (damos_filter_out(c, t, r, s))
-			return;
 		sz = damon_sz_region(r);
 		ktime_get_coarse_ts64(&begin);
 		trace_damos_before_apply(cidx, sidx, tidx, r,

base-commit: 0f1c9c6d203c875ebbdcaef9b14ee154a6f9bdf0
-- 
2.47.3
