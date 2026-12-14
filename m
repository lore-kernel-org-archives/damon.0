Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236264;
	b=FmIcQdVpG+gA5//P0LkrSDY5fiuL4i9NIVc1mwczdQx0zSnZ+U2jT1Q/9mZiS3d5jLGO
	 1nyQhTCeVd8HlEPKV9Uzf6r+VEpVukkR85H1CVx+PvahWR8CCCfS2cX/SUAUcOtOrI95h
	 qh3xgFIUGOSblSBQeW21PALWtrJQPdnHIoZvTybAtFHl8GJHx83XRRPk7513QmhFs1531
	 13yp62X9CuVdCGBsMLbDKZxveLZOF+RJhAYZwwKV3+TzjIGVaQmdpbcANvp05ZHKe0rSY
	 m21Npt93AYdaqLaxuIiGEW9DnOkIvUojGMHegkTO7zXlDdyW4hmxZ4TvaQXMOX2konw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236264;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=KmFHCZwDfVMOPHdpG/pEtw6eGuvqNDi+ChPRVIRCIcY=;
	b=xLr6qWvXMEkx0V3jJKK2JVGWJEs4FSbXz43LS8bKROe7gLLaEMFkRHtAWkE7dgSeiUhH
	 HGg3B2ZSOXky4P6zcDYpWb7Kg/fh9RZOsGqyus5EWAAg3qntw36DKzJC9gJeu/RNPllJ2
	 nazDx9cMUPZVEg9GIPrwXRVjeatMlh/HhRiwfIRse7ICrVXEL3VAx41it3y0gCwllURuN
	 yu/I74UE2vS80M2avEF/BKDOWxJLcB49RPL2pu9QbaYS07IX/+NvBa+I35QOhDh8sJ0v0
	 ozB8uvJEvLQo1fuVG2+vO0qQc++VnreeenT7LA4GWzM1ce83lmaio5UmETXwIKnnclg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MXSTgR+F;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F38B3606A687
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 08:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F38B3606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MXSTgR+F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Km
	FHCZwDfVMOPHdpG/pEtw6eGuvqNDi+ChPRVIRCIcY=; b=MXSTgR+Fxeuz1OjSam
	kpcqU+RawTNs4+y9yB32mNSNg7SLSn+icukL4ofiv2dTLFwUb260WSzq/71kpoZa
	C0vteiwKwEPsbLIonza821RnFfSAj9vcPGSmrXFBToVT9M9m1GO16HQyaGzXN/u0
	xCLb40Qhma1VFxGf/bGdjKxtQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAX5pnrpR9r914XLw--.51307S6;
	Mon, 14 Dec 2026 16:16:46 +0800 (CST)
From: liujinlong176@163.com
To: SeongJae Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	Aveline Noir <jm5905938@gmail.com>,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v4 4/5] mm/damon/core: fix 32-bit overflow in age weighted average
Date: Mon, 14 Dec 2026 16:16:42 +0800
Message-Id: <20261214081643.3788770-5-liujinlong176@163.com>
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
X-CM-TRANSID:PygvCgAX5pnrpR9r914XLw--.51307S6
X-Coremail-Antispam: 1Uf129KBjvJXoWrKr48Cr48Xw13Cry5CFyUJrb_yoW8Jryrpw
	s5tw1j9rsFgFy3Zay0yFZrZFyjy39xKr429a90yr1UAFnYg3WY9FWrJa4jkanFyrWxGay5
	Zr9rAasrWFyqgrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07js6pPUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5w5HWmsfpe7SMQAA3o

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
index 70d90ec7664a..51917d8c1e78 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3718,7 +3718,8 @@ static void damon_merge_two_regions(struct damon_ctx *ctx,
 
 	l->nr_accesses = div64_u64((u64)l->nr_accesses * sz_l +
 			(u64)r->nr_accesses * sz_r, sz_l + sz_r);
-	l->age = (l->age * sz_l + r->age * sz_r) / (sz_l + sz_r);
+	l->age = div64_u64((u64)l->age * sz_l +
+			(u64)r->age * sz_r, sz_l + sz_r);
 	l->ar.end = r->ar.end;
 
 	i = 0;
-- 
2.25.1

