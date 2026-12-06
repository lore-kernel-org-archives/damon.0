Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580743;
	b=iqhyiJqeav78HJflCES28tipL6m5+zXrVOL9JB+Q3DrY47jZFEyuZ85QNAEEx3FtA+L3
	 qfjIyy8Cb6sFpXWHp0iaucZaVTgRrsnmAwWpUV1seyhNjZNUx9YxiS6BHp1RrM4S8Fmwi
	 enhJs6v+MVEaF0yc/Aj4SV1ym+hHVfdrLvC8QCiiPAX3EC/WbJiH2Qr4+umLSZsEASH62
	 uGB13yPo5LukcSMark03lfh2iZn9O/P95aBuBPPuHBTAHDJ0zICRUrhDoJ7wjSszpfNUm
	 5I79l/8Dskqj4uHGQiw3BvAGbO6mtrQkBBLTb8/CBi1eA9qUuKppp5h61OBF2mwDMOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580743;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B3QOHfy999znOhUbWQrezG5j2J9oMze+YkHYQp5dhbk=;
	b=ZB/HxCkdgM6qt7UTVtaLSnTNG4jIaW/h1lQDed4ZfME7muuN2ZN0r17iCeuAEhXaySzu
	 HTyMSsYhpxhi1vcpYrGqJG/LY7PMlJ5kqPjhoSwOvdIrEKsKz/Z7E5YDF7n8IvT25OH7/
	 IQCGQcQ7Ps08xpJntHD9cr2PJGqTvH0lyLQwY9MCsGGwVtEFe4o4b3FVPR+eTRlGdbbfh
	 yrjcbCXZiyBrdox6uiGnPs+EHiW9SBGTZHgjn9Mhf6rFdmHrpbvT5agZvdzC9kx07VrCo
	 c1SR/xk2K8iGkUpjXb22jmP0M5tlNxgH7YgRqhN3+MgWZfuMMjnOQTDdcIezISSqorw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aau4i003;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB4B9606A31F;
	Sun,  6 Dec 2026 18:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aau4i003
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 604201F0092B;
	Sun,  6 Dec 2026 18:12:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796580743;
	bh=B3QOHfy999znOhUbWQrezG5j2J9oMze+YkHYQp5dhbk=;
	h=From:To:Cc:Subject:Date;
	b=Aau4i003ptEEGHuIgq/0OWdNH8ovyWlneUyijMLTpnOVFX3kOzsxFklwttQDDf6qw
	 HLu3ZFPK5zjgVNKSDze1NyjWUe36bnfsBu8gycZkahk9l3ohVaJZ4rCc8P/JSjfs0r
	 usiYr20O9Hlm8+eJK2CHvVuV/U3nEZPL+6QOCed914I9yY1CHOj3BHEPJZFNuMpVA7
	 u2A9FKe721RkmRPSr1BYER/PecR906qptgSFyoyn5cURIxKJQmd+7INE7NXisffh34
	 T11dKUkXAEOhJUCmBzgu1rkFvj/IvEQEBC7RXQQzaVIcgDanh7SsdsedCqe19feMVO
	 6iuUbk/i2ZolA==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Aveline Noir <jm5905938@gmail.com>,
	Enze Li <lienze@kylinos.cn>,
	Lian Wang <lianux.mm@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	damon@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 0/3] mm/damon: fixup intervals auto-tune and selftests
Date: Sun,  6 Dec 2026 10:12:11 -0800
Message-ID: <20261206181216.85373-1-sj@kernel.org>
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

Avoid unnecessary operation delays from intervals auto-tuning, via
patch 1 from Aveline Noir.  Fixup selftest typos and make the tests more
reliable by disabling THP on access pattern generator, via patches 2
and 3 from Enze Li.

This is a batched reposting of separately posted and reviewed patches
for being merged into the mm.git.  Refer to changelog on each patch for
changes that were made before this reposting.

Aveline Noir (1):
  mm/damon/core: preserve deadlines when tuned intervals are unchanged

Enze Li (1):
  selftests/damon/access_memory: disable THP for deterministic access
    pattern

zhaozhengzhuo (1):
  selftests/damon/sysfs.sh: fix typos in test messages

 mm/damon/core.c                               |  3 +++
 tools/testing/selftests/damon/access_memory.c |  6 ++++++
 tools/testing/selftests/damon/sysfs.sh        | 10 +++++-----
 3 files changed, 14 insertions(+), 5 deletions(-)


base-commit: 6855c02e7d65a8539dc3f8a24946c1ff9bd81361
-- 
2.47.3
