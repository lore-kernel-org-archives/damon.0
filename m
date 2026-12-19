Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675825;
	b=QmcN1OCepDjMHu7l/qOWgKhVPvd/KmePtxawDG+Y055i3FfQkIPeXfXKCD60mYtGFeLU
	 v/MMio5ob/dYJpq1OCHQij5QxY5D9i/Js+MZ+IKE4jbpf64JMXMtzWYEPLP6UUb7WNK5Z
	 w6YRCymaLi5Yn+uPeNgovJKRjdau3wI3CkVKiAA6vK5s9MFj2iZ8Uv0JqNsXjKz+gSwZK
	 hoG4fGd8UwYBYDLt14++OhXefWe/jexuApjiM6YpMkTGE7h8s9NCP3Myq520aEF3QyB/N
	 afNsQMiuGr7dXiy3p/Nm8Bfx3cWK+pIAq7SRhrj1K1uqzokxmPSXhGTgkRgg+rXXYDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675825;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iQ+Nj0Le0tGZJm7/wgzTl7byz/KJQ5EGpsvmLsfKYxU=;
	b=D4r11PW13ozv6rTrnO2fNa9btYGvAWHT8E91MkYppGOWJzacG5oLM6ahU1axBhnP6poI
	 59qnLX523WHMBJCyHG/JKUddZtpLCMfevuvNwGNKGieL7xCVtVnAPfOT7no284DP/kQO9
	 lCRgdrE0H+rFKI4w/EAZRKNGLmWBvMwHjY3jXwYspMO6NCE0dktNxDBPDimbdd8GYRcJb
	 PHK10jAJUtIGgANg9GTutGFcGM2txR4NKykDT7tp1CRH6m89tXY04ExlfQVM2qQ6MXUgS
	 letAT7aDcKBNZJza0hasBiaP4/289StPENn8n13++8Q4Yg/4/Frne0VCxI8sEeHdxrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=moBSFtF6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC5F606A32F
	for <damon@lists.linux.dev>; Sat, 19 Dec 2026 10:23:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=moBSFtF6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8444C1F000D9;
	Sat, 19 Dec 2026 10:23:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797675824;
	bh=iQ+Nj0Le0tGZJm7/wgzTl7byz/KJQ5EGpsvmLsfKYxU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=moBSFtF6S6LX2ZgnH4GKovupE/HTbr26VBRhodiktN0MPy8I8LbyRttFZCJoxDbfF
	 NKDYKisfRz7g4UeukIJVWnB79DvpVa5skj2hJzQWUzWzSVm59Q9aNsPDwhZqm77M/0
	 nZ093csGi8qRKmyhvq80/zYE9AxQ+Ae9tiodX9Nrt1kbQuAGS6H+kqsabDYoBUPEJ0
	 kCZsCcphlWkiSUu/2ncxnRsVBVYirJN4k/YI/XaJQG4Y8AN3o16s7Lcd42Aamw8BwT
	 olR3SU+aaya5hw+x2/rB19q9oZa6czm1NGPIHBzOlaOnMsKnX0sCDo7BrHH5bb+SZi
	 pUR2FQTCm0PgQ==
Message-ID: <sashiko-outbox-279339@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/mglru: clear the idle flag on folio accesses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aveline Noir" <jm5905938@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Axel Rasmussen" <axelrasmussen@google.com>, "Barry Song" <baohua@kernel.org>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Baoquan He" <baoquan.he@linux.dev>, "Brian
 Geffon" <bgeffon@google.com>, damon@lists.linux.dev, "David Hildenbrand" <david@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, =?utf-8?b?SmFuIEFsZXhhbmRlciBTdGVmZmVucyAo?=
 =?utf-8?b?aGVmdGlnKQ==?= <heftig@archlinux.org>, "Kairui Song" <kasong@tencent.com>, "Liam
 R. Howlett" <liam@infradead.org>, "Lian Wang" <lianux.mm@gmail.com>, linux-mm@kvack.org, "Michal
 Hocko" <mhocko@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Oleksandr
 Natalenko" <oleksandr@natalenko.name>, "Qi Zheng" <qi.zheng@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Kairui Song" <ryncsn@gmail.com>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "SJ Park" <sj@kernel.org>, "Steven Barrett" <steven@liquorix.net>, "Suleiman
 Souhlal" <suleiman@google.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Wei
 Xu" <weixugc@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Yu Zhao" <yuzhao@google.com>
In-Reply-To: <20261219-mm-mglru-clear-idle-v2-1-a582530ed932@gmail.com>
References: <20261219-mm-mglru-clear-idle-v2-1-a582530ed932@gmail.com>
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
Date: Sat, 19 Dec 2026 10:23:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/mglru: 32-bit page_ext lookup inside folio->flags
  try_cmpxchg() loops
--

commit da7603580376277b78c59f787713de0888d23de8
Author: Aveline Noir <jm5905938@gmail.com>

mm/mglru: clear the idle flag on folio accesses

This commit clears the page idle flag on MGLRU folio accesses in
folio_inc_lru_refs() and folio_inc_lru_refs_walk(), as well as in
folio_mark_accessed() for unevictable folios.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 6dd70ee192253..b7542c7591aa4 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -856,6 +856,17 @@ enum folio_references {
>   * LRU_REFS_WORKINGSET independently to make full use of tiering.
>   */
> =20
> +static inline void lru_clear_idle_flags(struct folio *folio, unsigned lo=
ng *flags)
> +{
> +#if defined(CONFIG_PAGE_IDLE_FLAG) && defined(CONFIG_64BIT)
> +	*flags &=3D ~BIT(PG_idle);
> +#else
> +	/* On 32-bit, the idle bit is stored in page_ext. */
> +	if (folio_test_idle(folio))
> +		folio_clear_idle(folio);
> +#endif
> +}
> +
>  /**
>   * folio_inc_lru_refs - Update the folio's LRU refs and lazily promote i=
t.
>   * @folio: The folio being accessed.
> @@ -929,6 +940,7 @@ void folio_inc_lru_refs(struct folio *folio, unsigned=
 int flags)
>  		lru_set_refs_flags(&new_flags, refs);
>  		if (gen !=3D old_gen)
>  			lru_set_gen_flags(&new_flags, gen);
> +		lru_clear_idle_flags(folio, &new_flags);
>  		if (new_flags =3D=3D old_flags)
>  			break;
>  	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> @@ -1071,6 +1083,7 @@ static int folio_inc_lru_refs_walk(struct folio *fo=
lio, struct lruvec *lruvec,
>  			*new_refs =3D min(refs, LRU_REFS_MAX);
>  			lru_set_refs_flags(&new_flags, *new_refs);
>  		}
> +		lru_clear_idle_flags(folio, &new_flags);
>  		if (new_flags =3D=3D old_flags)
>  			break;
>  	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));

[Severity: Low]
Should the 32-bit page_ext idle clear be hoisted out of the try_cmpxchg()
loops?

On 32-bit builds with CONFIG_PAGE_IDLE_FLAG and CONFIG_LRU_GEN, the idle bit
lives in struct page_ext rather than folio->flags.  folio_test_idle() and
folio_clear_idle() therefore perform out-of-line page_ext_get()/page_ext_pu=
t()
RCU lookups without modifying *flags.

Running them inside the try_cmpxchg() loops widens the cmpxchg window (also
extending the page table lock hold time in folio_inc_lru_refs_walk()) and
repeats the lookups on every retry.  Hoisting the 32-bit clear outside the
retry loops runs it once per call while keeping the 64-bit mask inside.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-mm-mglru-c=
lear-idle-v2-1-a582530ed932@gmail.com?part=3D1
