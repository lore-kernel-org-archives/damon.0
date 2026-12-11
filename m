Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005452;
	b=kl7QwYIlL0wc2JKTrVlEJTB+wHYqpgucpUFi570vb4U2iboor/PRPjumv+D/bkVzF1dZ
	 ZCrZXgvuUxMZXtlVgKZJccbf2tF+BPZ0E5TgVNmrKOFQ09LV5L/3kAouRRd7UZgifPvS4
	 5kzXdBXAS0JoLSWDILXnrT5B3EEXtiF1cCrgQN94t1kcAnl4T+5Eop0smMKTh2Co+giDE
	 s+vFTLlTiK/PdnEexClKcvFrfsm9Qq5lGhZF/UZWQd4hTJnLJvkDJZu9lhvRKAQqB4Zpy
	 e3K+jI/59HNBj4eXUhX2HAATsaOFI6iExZXWh7zbWnq0tlYAMnileDeZRSHnIoeHWiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005452;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GIoU1fDZaYD3sxwFXEpmvOe74xJJDsmuH6epgq7g2rY=;
	b=CWu08tq6zrMDPEOAPd3MMo8uZ3Zm1u7l4ni10I+S1HpJpHZJ971dY0b0jPGlYmIuAQCS
	 U9mOLlRpLgAyUSZTltYqZzhIyy4ZnI9g1T9cltcTtO9I/+ZsH+xef78sunMh5557XASZw
	 TYhbx2rhU4loSKwlkwkA0auDRlz9HHqPTQdEXxJAJ8eoqrJh1+D3Ib19trEJ2MzPiaf/W
	 X7qzQnLTAsYiDbIeI2H+qr2ZNxloMXjMcB6MipMY2SdXsVoRNCiJdkENR0oOI4LsyXcLD
	 xqFwzV5jqgU4V3iu8YRwfkkt/AXPNvyFpoZz5OgKPRWHApZJ9Nowp6FtN54HLSiiHUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyhbS638;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A020A606A32D
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 16:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyhbS638
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 207191F01563;
	Fri, 11 Dec 2026 16:10:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797005452;
	bh=GIoU1fDZaYD3sxwFXEpmvOe74xJJDsmuH6epgq7g2rY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FyhbS638FPut51mPjf2xOl7f7H22drpuPfYawhLH4ZsagxLjbkiQrLNLqQASUDixk
	 SFPD+qu/BkP/VE4WEghmaU5wwKW4YH/8vBXU/DJdx/Dfb/zQSbIfY2ZHIcAfWYbGCL
	 +bx0bNvYjemBDyAw42UGg5NzyRdU4WFVaEieK811ODBehs9IKY6wjFB3XVhYG+GRpp
	 omElQQxNeullMu8I+HvGuB8DYEGkrkpBQc92DhHGxLNSM8BovbM926W79yiqVf7uN1
	 ZE2PjxtLUywXIHKoMrlTvG8D0rhEbX59vVISfTUyxf5araLDbcC1XSjRbIeyiAIzps
	 MnOHJ2tF/+Zfw==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	jm5905938@gmail.com,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2] mm/damon/core: add kernel-doc for damon_set_target_pid()
Date: Fri, 11 Dec 2026 08:10:44 -0800
Message-ID: <20261211161045.95446-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211133750.62094-1-lienze@kylinos.cn>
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

On Fri, 11 Dec 2026 21:37:50 +0800 Enze Li <lienze@kylinos.cn> wrote:

> damon_set_target_pid() has only a one-line comment that does not
> describe its parameters, its return value, or the ownership of the
> struct pid reference it takes.
> 
> Convert the comment to kernel-doc and document those.
> 
> Signed-off-by: Enze Li <lienze@kylinos.cn>
> ---
> Changes in v2:
>  - Drop the code change; document the constraint instead.
>  - Link to v1: https://lore.kernel.org/all/20261206061915.294783-1-lienze@kylinos.cn/

I think you posted this too early.  Please give time to people for adding any
comments after you shared your next version posting plan, from the next time.

The patch looks ok to me.

Reviewed-by: SJ Park <sj@kernel.org>

I will add this patch to damon.git for-next tree [1] after 7.5-rc1 release.
So, no action from your side is needed for now.

[1] https://origin.kernel.org/doc/html/next/mm/damon/maintainer-profile.html#key-cycle-dates


Thanks,
SJ

[...]
