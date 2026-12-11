Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958611;
	b=yQS3aknDbeIUr9mltDq3p8drLzAjCR+u/J73k1+44ES73AJ7GszBplX4tHJ06jYoC0Hv
	 JTwa0cFydVeHZUqwFMDiJgdhJc5UYcyLMaoQ2JDsU3/BmLmJKIdgukzF3G+Q3SkN/3Zcf
	 K7o2Taat8M3IyUEC6jAGhZOvBMKmJfj9WrFhIUdycwYkR6nafvJnV7CLlK7CsP8kRfvMr
	 9NSjMbkhxORRzmvTiRRaimuOogvDbLPVb3ceHhLQiz/EO0ndq4BpwPGLsTbbrD7s0oz7O
	 dhEfHA+nt8WGNAE43L6FurfxUBn5c26/Y6Znc7z0p13kFqxUntdCE79/5Nx5D/SHTrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958611;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=eRYHKUXiLoAfabHmMgvqitwJ/dnVXmJkqI6vN822Uyc=;
	b=Xl5Go+n/7Jgn6aSdtuXohg78c/hy5xf8oBfVAflKCmFR5Wy6jWzIYeo+1rkylWAu3jPV
	 4O5lxe2aThcMm1dxSSKg6nrwi/mEPS4YlWSggXh5nm6fdlt3fDjGNfNyzOfsZ09tij3rp
	 YAS+fxfHMq/cuahr8/JdaYuNudxtXW3Nse2pR6rmhD6yg+/UBlnZ6eZlGbYgWDqlrF74w
	 SQ1QOCQ4zbYWhrMe3mSHOBfAgWnRVWGmwAMIlFNIvwjhSROY92TUTqIROvK35P82qAmpM
	 mXLqhLfBx9UtIRYP46z2qNiI9e70AELdnImJNYnFbUPgYyDgHcdddPdAKg2pRKpvFMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BuzivS0u;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C44E2606A31A
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 03:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C44E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BuzivS0u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=eR
	YHKUXiLoAfabHmMgvqitwJ/dnVXmJkqI6vN822Uyc=; b=BuzivS0uqvdev3+HEp
	Kr3HzaIsFEf9Yn/JGScGPg4WmLWPxdPskVQ5dMthhtNaOYiU8HQdLol7jUMo2yPF
	ToGinlKO9tF0U2L6yly1HLQsgTBAVGPY/Tvl4HY5QSHv9lAWs7FwvZaB3G1L95OJ
	xvirJWDsjtwYlUrMLuNaUsGQo=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD339ddaRtr4znhOw--.27094S2;
	Fri, 11 Dec 2026 11:09:17 +0800 (CST)
From: liujinlong176@163.com
To: SeongJae Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v3 0/5] mm/damon/core: fix 32-bit overflow in monitoring calculations
Date: Fri, 11 Dec 2026 11:09:09 +0800
Message-Id: <20261211030914.2026084-1-liujinlong176@163.com>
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
X-CM-TRANSID:_____wD339ddaRtr4znhOw--.27094S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WFy7KFW7Aw18WFWDur4Durg_yoW8GFW5pF
	Z3Kw13Kr4DJr13XrWSvay7ZFn8tF93Ja1rWFZxKrWrtFn0qanruFW0gw1FkasrCry7tryI
	vr1DJ347ua9Fg3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jozuXUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5x4TJmsbaV7irwAA3G

From: liujinlong <liujinlong@kylinos.cn>

Several monitoring calculations in mm/damon/core.c multiply values in
unsigned long, which is 32 bits on 32-bit architectures.  The products
overflow with the default parameters, producing incorrect results for
region age tracking, interval auto-tuning, and the weighted averages
computed when merging regions.

The five fixes are independent, but address the same class of 32-bit
overflow.  The divisions use div_u64() and div64_u64() to keep the
products in 64 bits on both 32-bit and 64-bit builds.

liujinlong (5):
  mm/damon/core: fix 32-bit overflow in age conversion
  mm/damon/core: fix 32-bit overflow in intervals score
  mm/damon/core: fix 32-bit overflow in nr_accesses weighted average
  mm/damon/core: fix 32-bit overflow in age weighted average
  mm/damon/core: fix 32-bit overflow in probe_hits weighted average

 mm/damon/core.c | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

---

Changes in v3:
- Rebase onto the latest mm-new, as Enze Li and SeongJae Park asked.  The
  region merge patch now follows the damon_for_each_probe() loop.
- Split the series into one patch per overflow.
- Use div64_u64() instead of mul_u64_u64_div_u64(), which can raise a
  #DE on x86_64, as Sashiko reported.

v2: https://lore.kernel.org/all/20261210024934.1501204-1-liujinlong176@163.com/

-- 
2.25.1

