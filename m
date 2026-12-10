Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871002;
	b=Lod9bx+mRrISI0blgsAifUynrDZFUprPy+9ucC3t90SRS0k/egCeqVqk5f+gnfQW/Zpy
	 iQ41V4SfYy+n/LPBX/DBDGzMd4HMMYLxbv9ihYPBYNK+vgKNanfPBJTB2L4ZqYD0grZ9b
	 /+HSOGn343jQM0VM2VlpHoM+eXVvo7xrYqvCe0Zv+o30nftnQKgHsK4Qr+VF6IPFiH8J8
	 WGS7YSIXZju9/UvOvZp+pJ2cDch2p1IRGtShAxAWg7gIsDDNkJQmtxwNmZkH7bz2mKY4r
	 kcVom6IQ8eNAm8HFX1Ch6TJsZD1osltxZnrymO/G5mDho3AlsKHSM7OLL1dLga3HFcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871002;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=6kscYHA/tVpeMPKWOvvUnoZaMAE8ZkeSxfKtmKv9xDY=;
	b=Ad8S1OwVS+2zTpE/RoweC9GCZftdPhKmKTnGAciMTEkbJIf5RK1z/e8gs8pzQsAyICFS
	 oZ0wqW0lxtTrbM6lF5g7M4TfoMdKDMsxCUwNtTKigNPXRt6keNlVFJ9qcH8ZeS1EEiDqI
	 R872ZLPbm/3Lft36+FrfdIQUJQs5klH54tLnwU/XVjUID6fnyCo562IqY3/xedL5ctO8d
	 XwkAYiFhUFFo+igUBg3YmTnI+GK0PoYvloQccxSqtDSO69k/b9bVVZvlOMx3FU+H2P0ER
	 vC0WSRDVFjvj2frqDHYjS0J8ZnQTJHwZvEfpqTcolMiCXtsxr0FqhSa1Tmq+rtHD9rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lneadQnB;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 625CF606A31A
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 02:49:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 625CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lneadQnB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=6k
	scYHA/tVpeMPKWOvvUnoZaMAE8ZkeSxfKtmKv9xDY=; b=lneadQnBR6/iCPXpIZ
	jWV/uueZU2Gylp+qj6L/oaxrCdA6hLQSEv5D58PpVazLp1Uj0/FhhCTUg0d2H/rn
	G+lPHDe7r1ApPezx4Er6DV81ZvuwuVZXYsh/TCpkG2nqok8G7RvXY0nx1Ox9yzWi
	luJohJJYF9jpWgBf5JWX3p6BQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAXoJ4+ExpraLOfKw--.59516S2;
	Thu, 10 Dec 2026 10:49:35 +0800 (CST)
From: liujinlong176@163.com
To: sj@kernel.org
Cc: akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v2 0/2] damon/core: fix 32-bit overflow in monitoring calculations
Date: Thu, 10 Dec 2026 10:49:32 +0800
Message-Id: <20261210024934.1501204-1-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:QCgvCgAXoJ4+ExpraLOfKw--.59516S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Gw4fGr1ktr1rKw43Gr48WFg_yoWkArb_ua
	ykta45K3WkZFyYgFW7uF17Jry8ZFWUZr1ru348WwsrZ3sFy3ZI9w4kArWIvFyxWF4DAF15
	JF1UZFyfZwnagjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8Ha0PUUUUU==
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC6B81SGsaEz9U0AAA3T

From: liujinlong <liujinlong@kylinos.cn>

Several monitoring calculations in mm/damon/core.c multiply values
in unsigned long, which is 32 bits on 32-bit architectures.  The
products overflow under normal operating conditions with default
parameters, producing incorrect results for region age tracking,
interval auto-tuning, and region merge weighted averages.

Patch 1 fixes damon_age_for_new_attrs() and damon_get_intervals_score().
Patch 2 fixes damon_merge_two_regions().

These are independent fixes but address the same class of 32-bit
overflow.  The fixes follow the same div64_u64 pattern used in earlier
DAMON 32-bit overflow fixes.

Changes in v2:
- Use div_u64 and mul_u64_u64_div_u64 in damon_get_intervals_score()
  instead of raw division and mult_frac to avoid 32-bit linking errors.
- Add missing Fixes tag for the age calculation in patch 2.

liujinlong (2):
  damon/core: fix 32-bit overflow in age and intervals score
  damon/core: fix 32-bit overflow in region merge

 mm/damon/core.c | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

-- 
2.25.1

