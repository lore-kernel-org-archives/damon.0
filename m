Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433680;
	b=dnF0qmOl4sFYhHlHaPQ5PMoxeC6y2nUOycdWsWv9Ymoe81eA7V8jBloNDiR7NFbIivSc
	 aEAT/uES0K7EKczjLb7wSyDyXU/YyuBqsrp0tm7ot6nOG5C23NTjYue0VL9Nq41poaq8V
	 P14KlVC0KMZpKKUW1VxIQWEICDl0I7HTwcpxnHrVLZp80WzcQRKRo61QIwlORohPtyCAW
	 Hu3Uw90bUnpgZT2+GZAFbvT4H1msEgg1FPMKCsMWAkw/q8lVw4evWvNqxMiBTNaoqDyrb
	 f184WMVYe4pGVN8DCyV8vn6ONmgB2I2plfIcURSKci2pQjz+RTyngB8OQJsgibjMapg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433680;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wgpii0j8iMsHiYREXxTMFHLiWJcU4qdaHGGwDHchYmQ=;
	b=weEcONYHCX2AUyaTDS0fcBirKNBd0b63IANmaymleeioEfn0lzCc1RLSEx/ELNK3VFMG
	 OCW873rOQd0MqYwFeTaZaYUWZPHj6pEEk+uYdR4nE0uzLSSoE2HBrAsJLiNLiux60RPsz
	 /hNBBWLxPgotwT7q0MX1oYEsYfkVr8zEWTh7AmTZeJaH92dTmGv+vqeWBR30xp4Ch/GyO
	 6J4AYds9EsWAH8PipImBzdvNCTKVOCDsGHgta5E8AzkOCtbmT2jxksLW89QcBSZN1UhRM
	 VfsM355Q6ZOxbbkRpPDd1ox3ACYKmw1omW0aF8vAwHGGLpkcYSe94Usz3IeeS+gJI8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bofMOfc1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7622C606A324;
	Wed, 16 Dec 2026 15:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bofMOfc1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA89B1F00936;
	Wed, 16 Dec 2026 15:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433680;
	bh=wgpii0j8iMsHiYREXxTMFHLiWJcU4qdaHGGwDHchYmQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bofMOfc1brnmmF8b1xnXHelnH6ERwVtXcyRgjCLxyuFB92qGSucn1KMcqGp3L55TX
	 zfqWILIraAZo9Ol3zg9sKto0uvb+PiLVTxBKTDmUy2ezz+BYfVbBVu+PjajYcuwf7d
	 /88no271Nh6dcFvTsPBm+WFjd4P70Vx7HFh3yma8+yPMvMQ+ytRziwVg7Ef0D9e7HC
	 m+nvliL2zLEZiB642OR4R61cmuHVM3ROH/SATiX90JGNJPoP1K20qPcv1x3hLVoKAJ
	 uQUL2A5oV9s3/xBId/2Ko5k7Gzzyyhe48hH26fUy/MsZh5HE2pmanJ148RsbaGOLz6
	 BMxPHqrYrrGgw==
From: SJ Park <sj@kernel.org>
To: stable@vger.kernel.org
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 6.12.y] mm/damon/core: do not update stat for core filter rejecting region
Date: Wed, 16 Dec 2026 07:07:45 -0800
Message-ID: <20261216150746.108099-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <2026121610-chance-fifth-37e6@gregkh>
References: <2026121610-chance-fifth-37e6@gregkh>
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
index 2dc7f2a1cbf0d..8063e9cf8e505 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -1485,6 +1485,9 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 	}
 
 	if (c->ops.apply_scheme) {
+		if (damos_filter_out(c, t, r, s))
+			return;
+		sz = damon_sz_region(r);
 		if (quota->esz && quota->charged_sz + sz > quota->esz) {
 			sz = ALIGN_DOWN(quota->esz - quota->charged_sz,
 					DAMON_MIN_REGION);
@@ -1493,8 +1496,6 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 			if (damon_split_region_at(t, r, sz))
 				goto update_stat;
 		}
-		if (damos_filter_out(c, t, r, s))
-			return;
 		sz = damon_sz_region(r);
 		ktime_get_coarse_ts64(&begin);
 		if (c->callback.before_damos_apply)

base-commit: 2955ca0a423d1c2c65dba2900f15a775425a3637
-- 
2.47.3
