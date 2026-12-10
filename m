Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867793;
	b=CZOX3NqYX9EviEZmPLeHukCIXVM6kGUCOkqNWErLJ1GWwCNvQJf6CyzSreEVc6Bv96hi
	 QaWB2BlYhCkkhtReE5PFuvCBEkQWPCvGfu7Gs45GPXqgQD78MI4FXMau+ot0cCtEnN41J
	 PW+Lae4/x60/NdVCyc6S+LUuNXmhLX8RmmA5GbpZuRWs3QS0bi8bYiIpIQIVZ7qmXPHiy
	 1vBgu8Kl7qd25qETBOSUrm0wgLREWTiZgHYG9Z8Gg5JZ3zmmGjejoLy+wDWV/DY/GJbdL
	 flWHoVQdY4UdP/1YT5Kt9OUSiHwrRuCdgU8/vWSx5hAupAHeBPODmW/OOS1eoF6uuCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867793;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=5YPLMCnU9imOlweYUx/oFKw0rtNS2S3Svscs/ZaLUMU=;
	b=QYgT98Aa/PA6+jbuIzpd+A4BK1RC+vOz5M+rkgkvssyH5c1VmvdrXwMdwy44YRBr/NgQ
	 ynF2w4HvEqtDT4bLwkqV6W3qoP+QdoQZytFpj5E/f0Kvy5FqQNpzcaISNWaVxejpAGvn8
	 O2SKOYwMAm9A608deBT0iQKUtcQUC/TYZs3Dcdsh2gAKry6OagJxjtP/wWWjBGVKhKL36
	 raylm7TkB8twGd2jXaWmkzIdQuM4XAD7umRKDEDZSY4AXp8r+AUCGabfhqTtTmVjW4XMA
	 s/WuAdV6Xr7lBB4qwLN2RWJdaOh7W5pkMmz/Q98g3IaeqaWoRJiw9pd5/HTlWfZ3iTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pJ9w3aTs;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61EE7606A31A
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 01:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61EE7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pJ9w3aTs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=5Y
	PLMCnU9imOlweYUx/oFKw0rtNS2S3Svscs/ZaLUMU=; b=pJ9w3aTs5hDhnMQUb3
	c/ec/IdRkJwAAdtVUeQKFOf1gjkFOfP9Y/Sl6RQZ7a3/3wntmbFC6wZ8v+Q9g995
	t/ht4a5CXe7h3jXzTESZoAhT7jKpTiuI2KE41V3toHwuOowbUOhUvzh3FVpaXT8H
	iTek8I8eK9gJROeeE7Ag+RW00=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3fyK0BhprxhWCNw--.59629S4;
	Thu, 10 Dec 2026 09:56:06 +0800 (CST)
From: liujinlong176@163.com
To: sj@kernel.org
Cc: akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH 2/2] damon/core: fix 32-bit overflow in region merge
Date: Thu, 10 Dec 2026 09:56:04 +0800
Message-Id: <20261210015604.1486685-3-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210015604.1486685-1-liujinlong176@163.com>
References: <20261210015604.1486685-1-liujinlong176@163.com>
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
X-CM-TRANSID:_____wD3fyK0BhprxhWCNw--.59629S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFWrJw1kKFy8XFWDKr45Jrb_yoW8tr15pa
	n3t34YkrWagF13Z3y0ya4UZr1Yk3y7GF47uayFvw17A3Z3Xr15KFyxAay7C3ZrAr97Kw15
	Zr9rGFykGF92vrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jBLvtUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5xYQI2saBrbtoQAA3P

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
Fixes: 57c6332f2548 ("mm/damon/core: introduce damon_region->probe_hits")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index f02b988b0845..f70bb650ed0c 100644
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

