Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958621;
	b=dFy4qqt6P3HWEnsaC9amZs4qJwI2s62f3XKZNN2v2AKDU0Ip/m8XC0ejCCv2TNYgwLIz
	 aBLzfAYkKf+cP4uRZHP6ioGaUcezp/3+wChUGl02FckCPAK9FnV74G12R+sgXRGdXNgAx
	 AK6hsuZ6wrnSoXnfp3kMGIlUTN5wsUBmMoX35phIPrp7dymWgezP0zbhfX1J6xqegZ/Y+
	 vMgCyyNAAkIohXCxCC55or/t3yJzFHe7vGxSTFAjEcz74EDAWZrE4y1idkcnp6pzbmaV3
	 LH3ZFHvbDnvLpa8sdzCEcJjq4i5DcycTcJz78Rq9tkTKUA2+uA5e962G9u6DujR39Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958621;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=o+aq6Ha4xMoErfbnA/ZXbgL+IjM/Y9MDIvORI6Ka0vU=;
	b=t5j+heu9mBL4dTv7j9UFMCrjo20+0FeVfFwHB2PrP0RL7UNbpHrFgFv4B0Ss1NzrZ3uR
	 XzoTwe7p0hWhCLuItS/WjPlcY71CT7opHHOmwcVfnitSk2vOajvZzomBPbrJgy6n8746j
	 AQpkMyUMNkG4TYT3xo3IxkuLTaBwFJdl7n2f0lZQephzm3R+S3asEvZgla3kSVYzAzgXX
	 YP/uw6Eorxsbz7qtWxlj2REInZDSla2N1s9RwT9k5jL+NuRpBK7JhK4RekSHopmbNt0Co
	 n00mbwVlQ9r1irVBwgbYA0Lv4V0cKfgpLoAJ1Cw/McxI6stMWRrS+OIcD0w7C9qBsVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=M+IAhRLr;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0E6606A31D
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 03:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB0E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=M+IAhRLr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=o+
	aq6Ha4xMoErfbnA/ZXbgL+IjM/Y9MDIvORI6Ka0vU=; b=M+IAhRLrwAeAAqB0K5
	8huxGJ+SJ2zQNDFmXAeS5xhDrn87tDcZgpz7UPaOmX8opqMN57Nv7UZWxCZcMF0q
	3Xmcd7EXwUqf44vMSOtS4oi7IJk1ic+SSe1WZaU1sH7UaxcGGdIxEJ5Dg/+8Cwjs
	cZteShOXZMwm4JR7ZZawcgDZo=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD339ddaRtr4znhOw--.27094S3;
	Fri, 11 Dec 2026 11:09:31 +0800 (CST)
From: liujinlong176@163.com
To: SeongJae Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v3 1/5] mm/damon/core: fix 32-bit overflow in age conversion
Date: Fri, 11 Dec 2026 11:09:10 +0800
Message-Id: <20261211030914.2026084-2-liujinlong176@163.com>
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
X-CM-TRANSID:_____wD339ddaRtr4znhOw--.27094S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7trW7XFW7tF4DWw17CFyDWrg_yoW8Gw1DpF
	Z3tr18Gr4qqw15Xw15Aa9rJ34Ykr9rGFW7AF93K34jkFZ0q3W2qryjvrWYyFnFkry8AF4j
	vry7ua4UZayDJ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jxhL8UUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5wsWKWsbaWvl-AAA34

From: liujinlong <liujinlong@kylinos.cn>

damon_age_for_new_attrs() converts a region age from the old aggregation
interval to the new one.  The multiplication is done in unsigned long,
which is 32 bits wide on 32-bit systems, so it overflows once age times
the old aggregation interval exceeds 2^32.  With the default 100 ms
aggregation interval this happens after about 72 minutes of monitoring.

The converted age wraps, so region merging after an attributes change
works on wrong ages.

Multiply in u64 and use div64_u64() for the division, which avoids the
32-bit __udivdi3 helper.

Fixes: 2f5bef5a590b ("mm/damon/core: update monitoring results for new monitoring attributes")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 9995df4d9a61..dad66a02d9cd 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -988,7 +988,8 @@ static bool damon_attrs_equals(const struct damon_attrs *attrs1,
 static unsigned int damon_age_for_new_attrs(unsigned int age,
 		struct damon_attrs *old_attrs, struct damon_attrs *new_attrs)
 {
-	return age * old_attrs->aggr_interval / new_attrs->aggr_interval;
+	return div64_u64((u64)age * old_attrs->aggr_interval,
+			new_attrs->aggr_interval);
 }
 
 /* convert sample ratio in bp (per 10,000) to count */
-- 
2.25.1

