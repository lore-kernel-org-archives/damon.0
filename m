Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958631;
	b=AQKjZtVSltIs7l7i9zzlXFXAjLUPMvKhDXf/ZZQ5AiYh6yWhWyrSicEd/x4goRfUwh0+
	 ZGrrsR8wKHyEdskDFXmxhy/GLTYtaDU7ZF/AF5Z1T7aDsvAa+cpRYPBLckQgKxStRP3nC
	 cRilpc7bcNShjr31ykTj713/OPlAe+jXLfGup2egnd8Koa+OtAR/qJvDmaWoIPTdRolhb
	 xPPDuFEr7OsXfKx7GDT7HmRL8kpGI8mQg195Z4e5IpdlBQdVMEiYfXcYnwFFMpGGIYdFK
	 IzUkjQJA+C6fQGJOHtKjXIcfSm1S+gcocPun1cj6h35tE9zVFBob6eGfNbslE/ygw7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958631;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=vOSvkavirfzQiaW4hRMUYYPg1/1B5J8b0xYs2jgkvtE=;
	b=CNLivOO4E2Knn1GGI5ehvoMbVxNsOkZ6YI3F/wfdxVAYH3M1fIUJn+pS1Z7SJvFi9Fwx
	 P3Kdnu3mAM6DAzBfneiHqDvenxbgDaxyHcTE+uod9FBaiCQb1tzFdirAGAh6x2aYpo9w0
	 rfBgH6WsQB76Gg60uogO52OyU0TzBQuj4zaJXTexBCTPbajLiiCft6mGxhXilKfZI/TjR
	 J7vD6vver4aRBcn2XB64uN82QSpv8fzCY3E6N+uecETVmcZAG33jD/wISoDdUaEnt9eM0
	 ejY0uIshkRNb/fgrmU4aE0PZjg4Jb1vdqdJ9XHQlI2pHjtZV4LJXW+2Y8LiB3WqVClw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GC9pkJUT;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43F1606A31D
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 03:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A43F1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GC9pkJUT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=vO
	SvkavirfzQiaW4hRMUYYPg1/1B5J8b0xYs2jgkvtE=; b=GC9pkJUTdlG/a87dZk
	hd9GOFHJn2gqHQ0D4rQIVXeFwzejiJAIoUYUMPtjKcrmzQTv367k5fDzQgAmEbSD
	zTXK8lv2FQUzf5+T1YLBEza1h0BdtbCVi7DNqqhjMqP9KDBGHQExk3CfVrYUWaKM
	P92CT+KRJ2ViBRIMJqFCvbyc0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD339ddaRtr4znhOw--.27094S5;
	Fri, 11 Dec 2026 11:09:38 +0800 (CST)
From: liujinlong176@163.com
To: SeongJae Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v3 3/5] mm/damon/core: fix 32-bit overflow in nr_accesses weighted average
Date: Fri, 11 Dec 2026 11:09:12 +0800
Message-Id: <20261211030914.2026084-4-liujinlong176@163.com>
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
X-CM-TRANSID:_____wD339ddaRtr4znhOw--.27094S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7KryrZF43uw1kZry8Xw4kXrb_yoW8Jw1Dpa
	n3tw1j9F42qF9rZa10ya47XF1qk39xGr47uayFkr1UAFsIgw1jgFyxWa4jkrnFvFWxGa43
	ur97KFyDGFyvvr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jXdbbUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5xIYK2sbaXLn0gAA3Y

From: liujinlong <liujinlong@kylinos.cn>

damon_merge_two_regions() merges two adjacent regions and computes the
size-weighted average of their nr_accesses.  The multiplication is done
in unsigned long, which is 32 bits on 32-bit architectures, so the
product overflows once a region is larger than about 215 MB with the
default 20 samples per aggregation interval.

The wrapped sum gives the merged region a wrong access frequency, which
DAMOS schemes then use to decide which regions to target.

Use div64_u64() with u64 intermediates for the calculation.

Fixes: b9a6ac4e4ede ("mm/damon: adaptively adjust regions")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 101d2ccef462..ff323d74d3b1 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3708,8 +3708,8 @@ static void damon_merge_two_regions(struct damon_ctx *ctx,
 	int i;
 	struct damon_probe *p;
 
-	l->nr_accesses = (l->nr_accesses * sz_l + r->nr_accesses * sz_r) /
-			(sz_l + sz_r);
+	l->nr_accesses = div64_u64((u64)l->nr_accesses * sz_l +
+			(u64)r->nr_accesses * sz_r, sz_l + sz_r);
 	l->age = (l->age * sz_l + r->age * sz_r) / (sz_l + sz_r);
 	l->ar.end = r->ar.end;
 
-- 
2.25.1

