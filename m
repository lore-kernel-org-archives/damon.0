Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298824;
	b=B91pVKOaQ4dTtS4ZIXtWj7b9Km9MXY2lKNvJsWQgPoCqBAtmhAt5eW4a9xhHOPC4XYP1
	 qYg7mzL5q7Fx8kLauSSpe043EGyIfgdPJuCY8+eXu/RR4x9ByVIWY5apbUaLv+WocGMUB
	 z9ubyPmpQzKJVa5b7nNdGjvCWcGiw6LUKpt/2BDhnppMCClZd5bme1GX+cCOFNY+A1bpG
	 /qvJ7uQaNu+S0tVfiAcCceXodUH8zm0s8s2/9A8qTFQE6GEGeN7s20OHxLift7JdphEMk
	 QOIkbnuhHpvVXzgB1omm87jOdjAA8gpi2ylWE85ogH/CCB5E4ja8REm8B+KCjsTJqDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298824;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=sI1QUicnywPokyoykQhrZ7r4X1wYG/J2n7EG6XVUq/I=;
	b=MfP+8Z07U+ERGizXO0gDm5zgJYUe2TpxFupkjtQbo4D7jstTzs7Q0Fxnx5popfNUGrUl
	 aM/TxO78GR5OyJ+q2e5jGF8JGDSQFajAZvYGv7w0TqvptMLr1uPTR84LH8320x+1mRP/y
	 92Lfm3VT1Lybn87qQoeHNrSS3Z7AVGK8PE/DgpBloPgh5SlleQ/8c9pCd+boMGSERq5K5
	 V/bCPBvQIxvYZIxGFYgfcS6AqlCl7qKD/N+PXMxqNqGHfsGUldUCWM0Gt/d4jyNZtPBAe
	 WV93dl1M+qkNQ39GFNL7/wbLY2X7sD/HxcXJOOQNtOkdKr+oVrwkOGshuYMNjdtYjWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=B8wooHKL;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07423606A31D
	for <damon@lists.linux.dev>; Tue, 15 Dec 2026 01:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07423606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=B8wooHKL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=sI
	1QUicnywPokyoykQhrZ7r4X1wYG/J2n7EG6XVUq/I=; b=B8wooHKLp/PxgI76uu
	AVhnzJXsIS+r/E+MK913nZyAQlaxcmwvRMLvhGknqg9xG7p4ax6fxZ+nDmitAlaV
	5dRKhzstrNInx0pOfGLYgDY38qYaiEhxPJLefSlBWh0MNcCzl7bannTK30fwzFYR
	jsyMlHH4iRUYEMsEqZb15uuTg=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD33zBkmiBrQpqlPw--.51825S2;
	Tue, 15 Dec 2026 09:39:49 +0800 (CST)
From: liujinlong <liujinlong176@163.com>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	Aveline Noir <jm5905938@gmail.com>
Subject: Re: [PATCH v4 0/5] mm/damon/core: fix 32-bit overflow in monitoring calculations
Date: Tue, 15 Dec 2026 09:39:37 +0800
Message-Id: <20261215013937.215619-1-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261214154801.98979-1-sj@kernel.org>
References: 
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
X-CM-TRANSID:_____wD33zBkmiBrQpqlPw--.51825S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFyUAw43Ww4fuFy7Zr4xZwb_yoW8Xry7pF
	ZYgw1rAw48Jr1fKrn7Zw48Xa4jq3s5G345Xrn0q39xCw15WFyIvr1UKw1j9a4xCrsrtw15
	Kw42qas5Za4UZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UI2N_UUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5wWitWsgmmXvKgAA3E

Hello SJ,

Thank you for your review and for picking up this series.

I sincerely apologize for not replying to your comments on v3 and for
ignoring your reposting sequence suggestion from v2.  I did carefully
read your comments and incorporated them into the patches, but I failed
to reply to them point by point before sending the new version.  I
wrongly assumed that addressing the comments in the code was sufficient
and did not give you the opportunity to review my responses first.

This was entirely my mistake.  Going forward, I will reply to every
review comment before sending a new revision, and strictly follow the
reposting sequence you described, to give you proper time to review.
I apologize again for the inconvenience this has caused.

For reference, your v2 and v3 comments were all addressed in v4 --
patches split one bug per fix, rebased onto latest mm-new, mult_frac()-
style calculation restored for the intervals score, and complete
changelogs added.  I should have replied to each one explicitly rather
than silently incorporating the changes.

Regarding the Sashiko finding on damon_get_intervals_score() (overflow
when target_access_events is 1 and score * 10000 wraps), I agree with
your assessment that it is not a blocker for this patch.  I will send a
follow-up patch that returns 20000 early once score >= 2, as you and
Sashiko suggested.

Thank you again for your time, guidance, and patience.  I truly
appreciate it.

Best regards,
liujinlong

