Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871002;
	b=ujB0tQGV1KN2zU+0l/I4Gphz4iJhODUzmrqKri04V2HyP92XpsbrGYpFsH3FBSpXzduv
	 Vk2Pr74Zb6trkiHs3L5c2RnyZYobzIC3ouecVYHgh7h+AiuzT1EI4fogB7YJgD8blO4cz
	 VkovTSoWe1D+fH11Pl7NtbMg/+JcHB3Go5YlrU9e6FkGp0IQrmH18YscpmTW3sT3uWend
	 QJaXq5noBDuVOWsqhZ5JAjwWkilbEpN0aoHYIoJwxNEU9ldJTje+EXpdJ2K+4iq5sAGLG
	 BD644JV60Q7bMHw7/cbOgqBUr62a0uxo11qp/WVZQ/C8TuwY9PdOAiz8zl9W2nWmiOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871002;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=xhy/ESGSfCMub9zUf9kVWynbxcVfruTgsSN2/zq5ibY=;
	b=idPmD9TnJ3i0wxxFi04H9ol0kOBFtNlBuMDMz29gnFtmznWSkJHyfusI8EUuC2q7zp+a
	 Ips1pMviQdNaYnmS2KOeHicr/kuhZacNC93wWRgCRqqD9fpQ3U+idUiMSPTEr5zt7ol4u
	 Dlz2g/HEQfDDAa7Psj0bGCohSzjwaClxNlcDTQYBzWOyNlhJTfh7COpZyZsw5oYADHjA/
	 C24hzPQHw2F9aaLYD8mzQ3rrUqiAY5oEMVjslNT841PewILCH0madxqIqlDTpeLJz04lN
	 4heFzZ6nNTbu1CPQ26MsLjZuuMoAOeiz3SxldA06o5p5bNadkfQ5kdoqqiYpSyZr4lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fdjS5aks;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 401A7606A323
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 02:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 401A7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fdjS5aks
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=xh
	y/ESGSfCMub9zUf9kVWynbxcVfruTgsSN2/zq5ibY=; b=fdjS5aks/J7cxXmiE8
	AXpONMMinSayxVZTF62A6bPeZ7uKR0wkFtcdHSO37IAZ0ujlSk67oHjMKQWjXtsR
	Ee2jZxvOYQW3P4v4vwsiXCxw+5UpNoSmfTZj6/isYhPrW/k3EGBMdBfcWczI3ntD
	7VbBiCtkw/EZ520bx540fOSDM=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAXoJ4+ExpraLOfKw--.59516S4;
	Thu, 10 Dec 2026 10:49:36 +0800 (CST)
From: liujinlong176@163.com
To: sj@kernel.org
Cc: akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v2 2/2] damon/core: fix 32-bit overflow in region merge
Date: Thu, 10 Dec 2026 10:49:34 +0800
Message-Id: <20261210024934.1501204-3-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210024934.1501204-1-liujinlong176@163.com>
References: <20261210024934.1501204-1-liujinlong176@163.com>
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
X-CM-TRANSID:QCgvCgAXoJ4+ExpraLOfKw--.59516S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFWrJw1kKFy8XFWDKr45Jrb_yoW8tFyrpa
	n3t34YkrWagF13Z3y0ya4UZr1Yk3y7GF17uayFyw17AFn3Xr15KFWxJay7CFnrAr97Kw15
	Zr9rGFykGF92vrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jBLvtUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5wA2SWsaE0BS3gAA32

From: liujinlong <liujinlong@kylinos.cn>

damon_merge_two_regions() computes size-weighted averages of
nr_accesses, age, and probe_hits when merging two adjacent regions.
The multiplications are done in unsigned long, which is 32 bits on
32-bit architectures.  With default monitoring parameters and 2 GB of
monitored memory, the age multiplication overflows after about 2
seconds of monitoring, since each region can be up to ~200 MB and age
increments every 100 ms.  The probe_hits multiplication overflows with
regions as small as 17 MB when probe_hits is at its maximum of 255.

The overflow produces incorrect weighted averages, corrupting the
access frequency and age information that DAMOS schemes rely on for
deciding which memory regions to target.

Use div64_u64 with u64 intermediates for all three calculations.

Fixes: b9a6ac4e4ede ("mm/damon: adaptively adjust regions")
Fixes: fda504fade7f ("mm/damon/core: account age of target regions")
Fixes: 57c6332f2548 ("mm/damon/core: introduce damon_region->probe_hits")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 046f9acb1362..7c4b0e0d78ef 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3578,14 +3578,15 @@ static void damon_merge_two_regions(struct damon_target *t,
 	unsigned long sz_l = damon_sz_region(l), sz_r = damon_sz_region(r);
 	int i;
 
-	l->nr_accesses = (l->nr_accesses * sz_l + r->nr_accesses * sz_r) /
-			(sz_l + sz_r);
-	l->age = (l->age * sz_l + r->age * sz_r) / (sz_l + sz_r);
+	l->nr_accesses = div64_u64((u64)l->nr_accesses * sz_l +
+			(u64)r->nr_accesses * sz_r, sz_l + sz_r);
+	l->age = div64_u64((u64)l->age * sz_l + (u64)r->age * sz_r,
+			sz_l + sz_r);
 	l->ar.end = r->ar.end;
 	/* todo: do this for only installed probes */
 	for (i = 0; i < DAMON_MAX_PROBES; i++)
-		l->probe_hits[i] = (l->probe_hits[i] * sz_l + r->probe_hits[i]
-				* sz_r) / (sz_l + sz_r);
+		l->probe_hits[i] = div64_u64((u64)l->probe_hits[i] * sz_l +
+				(u64)r->probe_hits[i] * sz_r, sz_l + sz_r);
 	damon_verify_merge_two_regions(l, r);
 	damon_destroy_region(r, t);
 }
-- 
2.25.1

