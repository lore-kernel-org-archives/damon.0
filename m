Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433861;
	b=KfO/lf4UG2PKqBybWY+o8ks3kn2Cb1BTMXE3OZVByazmarPnFV+IwfMahgrfW0dCylPi
	 3x1Edx1HS7sukzlfFvW5aSlaqHzVOdRPbsfSWG117PRT9zpqlOMAcgZwYbpyLQ0btQBev
	 qU6xspUqex6GvEswL4hFgbtHJG7g0nsbDTXdgKPs2O4phKbCeGuUR1MWbRLIIsE/2ewB1
	 3y/NPdH6u8nufzwvMnKzdN5cLsNMwD+vak0NIuPxFQo9W2ks8xD8GOz/TCPxWsPVycwHp
	 z4mruwcQS3AZiDdCR7VXD8mkhUp63WD7WytRi285cqmK4it3xDg5NR5F1BA3kNRjnCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433861;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Nu+6fxDKOEj/2Em7afNpynyQeBsUj0ie8XI4IInQcDw=;
	b=d04Z/U8LWTEM5sMtLZ2ohxoGA9LupkXEBcWrKFllegfWNyCggVo7J12n+KU6MhyJOiY6
	 V/k9vQtZZrTlYrZjXoSUIjHZOFWDxseaudIyFI7eCi9la+UQKinXkhq0XmqUcdGZ+gpiP
	 tOZw54/Nt6pk2TohOM4qBwnOAxNVDhwTkdvB0ek7PXtIjIHT20gU06hQapFQRkuBpy0pv
	 x9mwII5P2E5n/5nOaZig1iqWkLQwfJdkRC7zeFJtWHJyu+F5rvnun4YhJ4j/2nw9l7IZ8
	 SqP4Umodn6bd7lZvjdTYZPWB5gBeEpE2TGzGuOiPGa+fRpuOs/mLCXonGGIIW1ZpqBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jiFoQJgU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32EAA606A320;
	Wed, 16 Dec 2026 15:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jiFoQJgU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3DEC1F01568;
	Wed, 16 Dec 2026 15:11:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433861;
	bh=Nu+6fxDKOEj/2Em7afNpynyQeBsUj0ie8XI4IInQcDw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jiFoQJgUPg0xL6g1NMZRbRC97egRkTBT0HML6XmBWxYf3hluNflIZnQgmigX3KCrS
	 nnslTN0ZDxxGSMRgygUFy8+/eFJHNTDr1fs2iV/mQFrEZD3FcYRJCH6hC8PKD3DXsR
	 WmOftw+8K8VzoamNgDouygnJNNRR7pgCGpl180P2tRS8H8P8aaWqNR86NRMoVNgi0k
	 CQ00zSiOOgW/vTAXztjOmdu0tSEBMhznMIoE0cIExFEDaGBEHQyvi1cx/uvBWy5+eV
	 icaY9IaxqE01XigDKk0QxeKCQgokqguclsM46epi6c4ZGIBYTrmNfzYo5UmXL1/raE
	 TagfUmqJ/imCA==
From: SJ Park <sj@kernel.org>
To: stable@vger.kernel.org
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 6.6.y] mm/damon/core: do not update stat for core filter rejecting region
Date: Wed, 16 Dec 2026 07:10:47 -0800
Message-ID: <20261216151048.119837-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <2026121611-trend-undocked-a1e4@gregkh>
References: <2026121611-trend-undocked-a1e4@gregkh>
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
index d5959c1a2478d..dde6ebe93da4a 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -1005,6 +1005,9 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 	int err = 0;
 
 	if (c->ops.apply_scheme) {
+		if (damos_filter_out(c, t, r, s))
+			return;
+		sz = damon_sz_region(r);
 		if (quota->esz && quota->charged_sz + sz > quota->esz) {
 			sz = ALIGN_DOWN(quota->esz - quota->charged_sz,
 					DAMON_MIN_REGION);
@@ -1013,8 +1016,6 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 			if (damon_split_region_at(t, r, sz))
 				goto update_stat;
 		}
-		if (damos_filter_out(c, t, r, s))
-			return;
 		sz = damon_sz_region(r);
 		ktime_get_coarse_ts64(&begin);
 		if (c->callback.before_damos_apply)

base-commit: 84d5497a8410b6acf5d583acf01ab96f78128d82
-- 
2.47.3
