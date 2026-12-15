Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300570;
	b=1yoWLlZe7vxD+P/TUJi5yFGXTCzJyt88a6KMHuTgpgHMYGwDDt+O2GEvsknYw/MDDa5Z
	 QZIyo2b6waNrcZ7iuzaScBAtFjGz34ShZCCs1lbofjdnFH5uDZGV2DzBzOEbrMboD/4ET
	 wcMkZKMsCdxPq+blHTGXO8ikeBdVfa2/YOTEqQfG8rheROgjcKwXnu9qWHsRflLvBED8g
	 QnRwHnbW5/qqLIEBh9CwLu89EnNNk7fpPpfS4XlOProj9Io84bAa0/tO+2h79NWM1ipH9
	 bZ9st5ooWAGDaKcV3yy1s8mtuaBEo2NRjLmo8nSnXd3LWJZuBnloesgI8038vMpABxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300570;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VYkyiPrnzuaNEIO6mNp23Zu9QHG9CunxH4ygfxh8flw=;
	b=QtVgQD7GPR7aiQT1ycTd1oTx1Ohu7xTa53gwuezFEUZXBzvrSbHwqxl+UOCj8IXDGWwD
	 +5ru8t7JlEHvrszE3ZIcLKOI8rdSlm2RsqZqBv2ht2iw9OTrLooA2V5sUGUNAciKtDnI/
	 CnNaG0epDlE26UFClYWicGCjxuNlwhg//j10o/sFVer0s09OPjl57k6caAZjXzpUzq8RV
	 z4Sz/F+NoabICM1bVlhkLWJVgGVZGp3PkxDVvo+PZsF9N0K5kh4UwKlF80ZD/9TuqW19W
	 igRJUjQi8IslJqgKqYfi59oF3aoOY93a1V8u2F1F1OC1WUBjOicbv7nSM3HWiS+WIag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YuWlK9Pq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD58606A31D
	for <damon@lists.linux.dev>; Tue, 15 Dec 2026 02:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YuWlK9Pq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B0AB1F00936;
	Tue, 15 Dec 2026 02:09:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797300569;
	bh=VYkyiPrnzuaNEIO6mNp23Zu9QHG9CunxH4ygfxh8flw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YuWlK9Pqdddn5JCiiJw5w91fdKAEzWAhGwQoyi9ej8IQBmuvRklxSLYRARAluJCuq
	 0DgFHEXu+dRD2Kq5cgmEJw5KZk9c8Rc6Gdhgm5YakJ0yZfuHkAMAwTZqDJnRewLeBa
	 Kf9S/F2y+IqKO39aoNkFPtTG9xRESwY0aLIXoOZjbdWOnWCyjG8x/tG12g4p9ztC2c
	 8fALTtlrxrPgSj5dHH5NdvlxiRS0xUR0gEzQZltbeb4YTbNRJMdCTSacjopsx7VESc
	 qITAALz476uNr/FlUP1P9UXawtmUW+mtQRe6YVkiaqpWSK+tugIWKH0E8ccDnwchGl
	 WsIseTEKZQHiw==
From: SJ Park <sj@kernel.org>
To: liujinlong <liujinlong176@163.com>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	Aveline Noir <jm5905938@gmail.com>
Subject: Re: [PATCH v4 0/5] mm/damon/core: fix 32-bit overflow in monitoring calculations
Date: Mon, 14 Dec 2026 18:09:22 -0800
Message-ID: <20261215020922.88065-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215013937.215619-1-liujinlong176@163.com>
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

Hello liujinlong,

On Tue, 15 Dec 2026 09:39:37 +0800 liujinlong <liujinlong176@163.com> wrote:

[...]
> This was entirely my mistake.

No worry, everyone makes mistakes and learns from those.  Thank you for
accepting my humble suggestions.

Let me give you one more suggestion, though.  Please do not [1] "top-post" when
replying.

[...]
> Regarding the Sashiko finding on damon_get_intervals_score() (overflow
> when target_access_events is 1 and score * 10000 wraps), I agree with
> your assessment that it is not a blocker for this patch.  I will send a
> follow-up patch that returns 20000 early once score >= 2, as you and
> Sashiko suggested.

Sounds good.

> 
> Thank you again for your time, guidance, and patience.  I truly
> appreciate it.

You're welcome.  Looking forward to your next patches.

[1] https://subspace.kernel.org/etiquette.html#do-not-top-post-when-replying


Thanks,
SJ

[...]
