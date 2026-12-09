Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840494;
	b=L+PPZFIprgQn91k2XcgRid5KdJkWamUA9WDwdCaWmuAnnOhfh8LNERaXNtIQhu3/s/iV
	 QiOQWRkV7lgk+A/J0GSk1lJGmyCgifQKWOq665dcWy8L1sGK/elmETbknuu1L2dax2Hpi
	 DTc/Lfen6bYLdUwc9ytmg9uTTMugVBrKSWeGIxXVCjBehuLAXfRXBNcdfKwCXsLp+bE40
	 oCeDeoBSih8+VLNiHVIZ7u9IkYhQ+THTaKFTExLPKOH892yeWeEQi6R0VuiPEZfbfsYxA
	 74wnfgQsl6W62isU/GqbWRqsmRo7o1/eZFpDfS1IPW0TdhxXGD09wquACEpJ30StyWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840494;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qVVHmXezO7XR3EgC+5eel2/9Te0nqKiO82FNi8nTJI8=;
	b=Gt7z5p+mB81YLSbfQtDKtKxCXMk+ayESuxS7iu7sn/0ObBnq3gdlVcSkCzFAnWUtC9wh
	 F8BEHFDSZw3H+PCTeedKZ628QR5YbY4OexG/T+xdYocdfzenl0iv3vZU7BIJX+n7Y7CGL
	 8ZBBeZLJlT4jDh33cZR/niP9bI7uaP8ozhqSg/qYhxlRV+6f13F6IvmHYII4pknuy2lPy
	 TrCC3VJ/cE+HxeZTBsVxucD/entZzWy712ZIdKTWwoCylQ3DzNhS0ZkPWxm50nmQxwVDH
	 IGHbVNJcN7XACoDu3t/WqliO67KTCJMGfxYzn81JrAkeMqTZmGbt/rCh5vaXDSRl3bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LXeBhZWd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E5A606A33E
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 18:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LXeBhZWd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A26B1F00936;
	Wed,  9 Dec 2026 18:21:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840494;
	bh=qVVHmXezO7XR3EgC+5eel2/9Te0nqKiO82FNi8nTJI8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LXeBhZWdoCKlbsQ7z6RMS9cP6O4uCWlT3Yzsj/nnk/2r4T9e6DXSwhlnUCQJS5d45
	 nQqgMVufpbcOjowZurNvGcgyGFeYQAHsr9k49loxQL+q5EN5GXOUTHzlPHBsGtFd9G
	 E2YoCxCCTalAVMg8gc9cenXzmO9gE6sNrIIvn8J+QIAEqsNxk7SrNCJO/rJcuh/n61
	 jX/56hks+ywC8g1BhbW78RylfsZMwTZV5RZYfU5CDKtD4kyUUspwlZRnczQN8VyqP7
	 3baYSgsrihLnxZWP8BT/su+2NCATMEv6l9D3UoZ+gF1/iI4XA+u7nMkyjnonpLMDZO
	 HsK8/XSbC8QZA==
Message-ID: <sashiko-outbox-259353@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/damon/ops-common: make active filters follow MGLRU
 accounting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aveline Noir" <jm5905938@gmail.com>, "SJ Park" <sj@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "Enze Li" <lienze@kylinos.cn>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Kairui Song" <kasong@tencent.com>, linux-mm@kvack.org, "Randy
 Dunlap" <rdunlap@infradead.org>, "Yu Zhao" <yuzhao@google.com>, damon@lists.linux.dev
In-Reply-To: <20261210-mm-damon-active-filter-mglru-v1-1-b58d16ab3f76@gmail.com>
References: <20261210-mm-damon-active-filter-mglru-v1-1-b58d16ab3f76@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 18:21:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/damon: open-coded page-flags and MGLRU internals in
  damon_folio_active()
--

commit e5396a64f49f4946ff16d42690b33ea4fc1823d1
Author: Aveline Noir <jm5905938@gmail.com>

mm/damon/ops-common: make active filters follow MGLRU accounting

This commit replaces folio_test_active() in the DAMON and DAMOS active
filters with damon_folio_active(), checking MGLRU reference counts for
folios on a generation list and PG_active for classic LRU folios.

> diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
> index adbdba6dc6da0..da63f23ad1e14 100644
> --- a/mm/damon/ops-common.c
> +++ b/mm/damon/ops-common.c

[ ... ]

> @@ -373,6 +374,20 @@ bool damon_folio_young(struct folio *folio)
>  	return accessed;
>  }
> =20
> +static bool damon_folio_active(const struct folio *folio)
> +{
> +	unsigned long flags =3D READ_ONCE(*const_folio_flags(folio, 0));
> +
> +	/* An isolated folio can retain PG_active for putback. */
> +	if (!(flags & BIT(PG_lru)))
> +		return false;
> +#ifdef CONFIG_LRU_GEN
> +	if (lru_get_gen_flags(flags) >=3D 0)
> +		return lru_refs_is_active(lru_get_refs_flags(flags));
> +#endif
> +	return flags & BIT(PG_active);
> +}
> +

[Severity: Low]
Should damon_folio_active() live in include/linux/mm_inline.h as a shared
helper instead of reaching into page-flag and MGLRU internals from DAMON?

const_folio_flags() is otherwise used only in page-flags.h and
mm_inline.h, and lru_get_gen_flags(), lru_get_refs_flags(), and
lru_refs_is_active() are only used in mm_inline.h and mm/vmscan.c.

Open-coding raw PG_lru/PG_active checks and #ifdef CONFIG_LRU_GEN in
mm/damon/ops-common.c couples DAMON to internal MGLRU flag layouts.
Moving this into a helper such as folio_test_lru_active() in
include/linux/mm_inline.h alongside folio_test_lru_refs() would avoid it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-mm-damon-a=
ctive-filter-mglru-v1-1-b58d16ab3f76@gmail.com?part=3D1
