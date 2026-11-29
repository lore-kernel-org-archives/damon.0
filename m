Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978600;
	b=Wva96xSXUPnoQ2vCPz8c8/bhSECF/A3V6PRoetyVgXFgnAv1ao4Qphkk6u2MkHlZL8zZ
	 eya/AO3X7xKVh+g3Y83EogocDdkmQoClTzNCfNMH2npNT5S+o3uyX9VhcNhLx9jFfJTW+
	 DzFkUftQsmyUpeey7iKRlyMCNIeOf0VAwyBt8lKSpAfowWoDNOR34LrM8hmJ5zcYsTQff
	 UL2Jbaxvxcui0C30fk+qcJd35dSVY60sXnrLdI1b62pg6+sQpPrNgcwjaB9Xg3EeEK/jt
	 iX/bWio6dxPuJroMhSBKOMAnmjMwlxyEu/kbFAmji1z1heyYJ/wZ2I58uyAl9oeZHqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978600;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AVwq8XeWO+iAUi07pxcvWjjYioa6pwLmt/4/Me3yi0w=;
	b=utMfH5M3UnkUACNBUV6SVQrfwQ4IXOUPyezi+gtZGMqiiR1/TFj159EFs0YHriMdjBG0
	 vC3Hu2kFDviHOlHpdzZwUVnpF6aLQnbFpyFIhDnPTS8OgP70eCoyOIhUoESukBxsJbPKe
	 30mvg3e+GC+O/QQWy/tdzvQ0X/0GI8L2jsok2IsKEvPQhEC9t7xrVt7h1HP+PscSIqzNY
	 FNIVtD07Cpf6RpkBz6/2HER0xOfeDPA+5Y22oZDZDu4POqrPtSQmAfc70+d+JN+mRjsgI
	 cMvMiJukltePtnEdlFEoliS9GdSN8jsM/uBy4xvgh1rPITbzcwYBP4NwneI9j9dDySA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkeJYone;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1570D606A31C;
	Sun, 29 Nov 2026 18:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkeJYone
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 791761F00896;
	Sun, 29 Nov 2026 18:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978599;
	bh=AVwq8XeWO+iAUi07pxcvWjjYioa6pwLmt/4/Me3yi0w=;
	h=From:To:Cc:Subject:Date;
	b=hkeJYoneXF4t9L6nakrJYRU15GrWq6GA8T3DtF+WjEbGsjiQx+3Q+pAq10+Jrj0yW
	 pveAml+Daqt0AdGKctzRMplxH98CewsG1/JjM9TAOfV6t+rJs5s00KpBejDRRvREY9
	 NuEX3Ncy8qksSVoAxjWNHiFtQtfChhltyCnm1BnYe5SvqfLomZ95DChbhbl+mc7qzb
	 8kf9tRi7tuxspeRYO7gy3Wz4Gel7Y0jrioXR2f5v8JuTi2c+L3gsO8QPj91nLgTr6E
	 G2PyFVjSpFbDhIPvMDCT1hsCMwdxQrD+uHV73b/CFdWfIWFjgcGos6b8AGtDRq+ZW0
	 vOu2Xk5lsVisQ==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH mm-hotfixes-unstable] mm/damon/core: do not update stat for core filter rejecting region
Date: Sun, 29 Nov 2026 10:56:29 -0800
Message-ID: <20261129185631.89391-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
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
doesn't update stats for regions that were rejected by DAMOS core
filters.  Those are counted as not tried at all.

However, the DAMOS quota-driven failure is handled before DAMOS core
filters.  Regions that would be rejected by the core filter can, hence,
be accounted as tried and failed.  As a result, users could show
confusing stat changes.

Fix by handling core filters before quotas.

The user impact is not critical.  No crash or leak happens.  Only the
DAMOS stat could occasionally move in an unexpected way.

Fixes: ab9bda001b68 ("mm/damon/core: introduce address range type damos filter")
Cc: <stable@vger.kernel.org> # 6.6.x
Closes: https://sashiko.dev/#/bug/linux-9c51890e-a25c-4534-afab-ef33f22a9557
Signed-off-by: SJ Park <sj@kernel.org>
---
Changes from RFC v2
- RFC v2: https://lore.kernel.org/20261128185140.163079-1-sj@kernel.org
- Rebase to the latest mm-new.
- Drop RFC tag.
Changes from RFC
- RFC: https://lore.kernel.org/20261127203938.94339-1-sj@kernel.org
- Update 'sz' in damos_apply_scheme() after the core filter handling.
- Rebase to latest mm-hotfixes-unstable.

 mm/damon/core.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 653b25ddea74..a1ac9cd65c33 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2790,6 +2790,9 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 	}
 
 	if (c->ops.apply_scheme) {
+		if (damos_core_filter_out(c, t, r, s))
+			return;
+		sz = damon_sz_region(r);
 		if (damos_quota_is_set(quota) &&
 				quota->charged_sz + sz > quota->esz) {
 			sz = ALIGN_DOWN(quota->esz - quota->charged_sz,
@@ -2799,8 +2802,6 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 			if (damon_split_region_at(t, r, sz))
 				goto update_stat;
 		}
-		if (damos_core_filter_out(c, t, r, s))
-			return;
 		sz = damon_sz_region(r);
 		ktime_get_coarse_ts64(&begin);
 		trace_damos_before_apply(cidx, sidx, tidx, r, nr_accesses,

base-commit: 4d66b270dd7eeb692c7d31078b54d37274ad8a0f
-- 
2.47.3
