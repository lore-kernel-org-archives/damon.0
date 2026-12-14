Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236248;
	b=qAM0r42eTMc5blLYaFh0uuPHHCAeSX47v62+iurF2jTL2VIdwU53OyhjHpuDVoHcolr0
	 1x4ZVfeupMN9b3kXeG5NKujIgS7STIIHkkUk9ELbZ2cCDQjX56TnPIt0cnfNdgMzM0sVy
	 hJK0MDFKWae+MBZLrdnkFZEMFTzpomU0ntH9QJyqqrkZsH+zM5x7mbXjX5sdejOF5Wc/C
	 pfAUNY6EgqgIGx+0IEv38ZL0kOdXd5d5QQgIianDrjkfrO9eL9Y+llhCpVJgkBSdLl0Cn
	 fP2Oxut6Dh2xMOm1GY6esdMRARc5RIIvfTsHdMZC6Fkwyb09P40NonLqzDUR1DfLkVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236248;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=R6NDap8U7Eax4vSTnUzuNrCpmCMrvj4wp4mfrfWHeRA=;
	b=oN3EU9/Tu3hQwph11dxcDaVV5F/Kn290K1L+iVIRDTvZXv5uVauMo/GC1GkLkCC6Xzs4
	 9WlqwegggI6z4ep1J0WvTqVBd++mhnJH5SPMn+skUdNdDAb0uslkVmjb7g6/GNkLg9Wwd
	 WO5co9KX4w9tG8P4Y6Ro7j6CcS1iI+Z4tcX4+QMNvSLQQnnTpiOgfzBLQGHx5aTMhrbFY
	 O/o7wluwNEx8VDQ2bRL4I53qjmY8eUO6djF8o9AWh4PqsTGqc4XtEGP5iGZ+kxExG6pYv
	 XpFtJdrp9phQCyBceaxl9dfjTB3SzKDSTo1F+mh7Qdi1N9bNYS+wojxALOJVY0J4AaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Lt7gRNhZ;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D01606A33A
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 08:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D01606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Lt7gRNhZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=R6
	NDap8U7Eax4vSTnUzuNrCpmCMrvj4wp4mfrfWHeRA=; b=Lt7gRNhZzxlAQv9OdF
	xVJXOmfZ+SzA1cP0DuoGvP8c6uYgDCkU3YJBhlGAxet5TZWentFUjxS6NViXfEwU
	og6np86tcLPYtnxyFq3QcHzNgwf/cWY7l7D9aUijQmSICWo5HbTKzQtMg6gqEIBF
	vAfcnoLeuUMFARkP6oXPhZQ9s=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAX5pnrpR9r914XLw--.51307S2;
	Mon, 14 Dec 2026 16:16:45 +0800 (CST)
From: liujinlong176@163.com
To: SeongJae Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	Aveline Noir <jm5905938@gmail.com>,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v4 0/5] mm/damon/core: fix 32-bit overflow in monitoring calculations
Date: Mon, 14 Dec 2026 16:16:38 +0800
Message-Id: <20261214081643.3788770-1-liujinlong176@163.com>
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
X-CM-TRANSID:PygvCgAX5pnrpR9r914XLw--.51307S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WFy7KFW7Aw18WrWDJw13Arb_yoW8KF48pF
	WfKrn8tr4DJ3W3X39avay7ZF1YyF95Ja1rWFZxK3yrAF4Yv3ZruFWI93WrCasrCr9rtF1S
	qwnrX39ruayqq3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j773kUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC6A1HWmsfpe2Y0AAA3M

From: liujinlong <liujinlong@kylinos.cn>

Several monitoring calculations in mm/damon/core.c multiply values in
unsigned long, which is 32 bits on 32-bit architectures.  The products
overflow with the default parameters, producing incorrect results for
region age tracking, interval auto-tuning, and the weighted averages
computed when merging regions.

The five fixes are independent, but address the same class of 32-bit
overflow.  The divisions use div64_u64() and div64_u64_rem(), which
32-bit builds can link, and the intervals score is calculated in the way
mult_frac() does, so that no intermediate product needs to exceed 64
bits on both 32-bit and 64-bit builds.

liujinlong (5):
  mm/damon/core: fix 32-bit overflow in age conversion
  mm/damon/core: fix 32-bit overflow in intervals score
  mm/damon/core: fix 32-bit overflow in nr_accesses weighted average
  mm/damon/core: fix 32-bit overflow in age weighted average
  mm/damon/core: fix 32-bit overflow in probe_hits weighted average

 mm/damon/core.c | 35 +++++++++++++++++++++++------------
 1 file changed, 23 insertions(+), 12 deletions(-)

---

Changes in v4:
- Fix the two 64-bit overflows in the intervals score that Sashiko and
  Aveline Noir reported.  The target access events and the score are
  calculated in the way mult_frac() does, by splitting the division into
  the quotient and the remainder, so that neither
  max_access_events * goal_bp nor access_events * 10000 is calculated.
- Add the changelogs of all previous revisions.

Changes in v3:
- Rebase onto the latest mm-new, as Enze Li and SeongJae Park asked.  The
  region merge patch now follows the damon_for_each_probe() loop.
- Split the series into one patch per overflow.
- Use div64_u64() instead of mul_u64_u64_div_u64(), which can raise a
  #DE on x86_64, as Sashiko reported.

Changes in v2:
- Use div_u64 and mul_u64_u64_div_u64 in damon_get_intervals_score()
  instead of raw division and mult_frac to avoid 32-bit linking errors.
- Add missing Fixes tag for the age calculation in patch 2.

v3: https://lore.kernel.org/all/20261211030914.2026084-1-liujinlong176@163.com/
v2: https://lore.kernel.org/all/20261210024934.1501204-1-liujinlong176@163.com/
v1: https://lore.kernel.org/all/20261210015604.1486685-1-liujinlong176@163.com/

-- 
2.25.1

