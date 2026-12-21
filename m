Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843656;
	b=bZMlLZoZKr6twDaGr96BcZKfaWLbW6bMRSakzdHj4qCroq9ILAGpN0AGwpQqiUUiw0it
	 DP6cuyUNYjNEkQSCQUVc4YmzuZT3WCQvwJ8oPMaVj9+mkF5FOFJnVtBs8iZaAiq0VXEOh
	 RDEmoc2phwofCYbk534yEJ8OTJYynd9PkNHn6+QjF6PjvVX3aHFtq+T8AB0aXeA5wtp/J
	 Il9NdUJmWv3YxeGbymK4rmuLE15xnV+pgoqDo0B6pkaPRTxPrQvYDYkkIIJ+1hvz35PcQ
	 HyGh93IOY/sPxvwFqu5LuAb/D7DKbszeMcz1TcGpg1m+3J3JivkjVtuYGXrKGT5I2ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843656;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=erwh2gFHNwGn8KaVpnEFUEcWYEPpSAOzaX8kQ5eUPc0=;
	b=x2OumbYMmiTaIa9W69DdHjM04ry4vEUPyHlVkIyyDPG/I1Z9kJANaoxAQ2xT6ZHsCm8+
	 J6TUrWxZIohKwsWHF75j9toHfE25E8uKk9a3AqMnC+7BFUhAx9RJkcEbQTyGDVBkrCLeV
	 FZeBfe15gShaPVERStAXDU1ZRAh4tQE3omnTAhyCRlhfzZO/zKe6RHWN8hhH98NUAy0yT
	 FQFA2DIvvYHgCZYrdJNTwu0k3w7cfACIruLc4xyOkuZNWPd5TJ11lPgrgb6aDNmWjRFTO
	 H9hKDxEk5dWHD7pnGh5yvw9DsHNgQLVGcXhy6dxO2TG9USH7UFvnt8OMTqv99OK3Tzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJiKZ9+W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89928606A336
	for <damon@lists.linux.dev>; Mon, 21 Dec 2026 09:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJiKZ9+W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2030E1F000E8
	for <damon@lists.linux.dev>; Mon, 21 Dec 2026 09:00:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797843656;
	bh=erwh2gFHNwGn8KaVpnEFUEcWYEPpSAOzaX8kQ5eUPc0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SJiKZ9+WN5GFDPUw7GwiFK1Luqjesb7eems6B4lXlFWkrvFPl9e5Jt/qBm3F8oA0D
	 acHxtIoEbXlBCMYP3ZzdMZy7qWC88PzifBYYf6NZaVu7lCRu1Z58db8U7f4b9bO/Z4
	 MrGQFOPTE3u/ImYamgeeW1aW3Qf7xisR5F5Rkvx1KRU0AecjV6QooWG5T5NRYkt3ZS
	 +d9PWXncTn8oIi+SnJC99Co5+1xrsQ7JC/5aA2+d8xt8T0DoTLZLBpW1uYcMzTmE0P
	 lT8Jr7H01wp1AeUrjn1zFGHHdxXGMTZ/nl/2yA8S1jVd1yYqQsbqR9XVqhZwiwe7/J
	 arwnanqhQeQMA==
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94c9138f7edso480046685a.1
        for <damon@lists.linux.dev>; Mon, 21 Dec 2026 01:00:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH3zechk2XkqHAdDrsAvsEiGOlVVY7JidOKryf4l1Z6gK/tC1HeCS6c+c93reNtjKFLuFo/Pw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGg0BjZ4wYuCPnIBbsvSTizlWoMltccAI1KMeKY00s/YNUtHWv2
	hytfmv6iL5vnloYxbl8q6B/RwJeZr7bvgP+QdtfAlfxbgOOCOBzvsmcEYI+WmMyV9nel5n1exYA
	fNVyRTKcjpgvJGky1IRjHsdEL6kv5s98=
X-Received: by 2002:a05:620a:440c:b0:949:6e5f:7395 with SMTP id
 af79cd13be357-9520c51df8dmr1120427385a.79.1797843655169; Mon, 21 Dec 2026
 01:00:55 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
In-Reply-To: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Mon, 21 Dec 2026 17:00:44 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yMkjN4ZnH3C_td6bO_WJbJ=nv2ttX7icXZt8J+ce+v-w@mail.gmail.com>
X-Gm-Features: Aa3M54oLxpk2gLXDRa_F0Dqf0GALiFFHt9jA2wD7D9mLStZQGGXeB1ARp7aIHIE
Message-ID: <CAGsJ_4yMkjN4ZnH3C_td6bO_WJbJ=nv2ttX7icXZt8J+ce+v-w@mail.gmail.com>
Subject: Re: [PATCH v3] mm/mglru: clear the idle flag on folio accesses
To: Aveline Noir <jm5905938@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Baoquan He <baoquan.he@linux.dev>, 
	Brian Geffon <bgeffon@google.com>, damon@lists.linux.dev, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, Kairui Song <kasong@tencent.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Oleksandr Natalenko <oleksandr@natalenko.name>, Qi Zheng <qi.zheng@linux.dev>, 
	Ridong Chen <ridong.chen@linux.dev>, Mike Rapoport <rppt@kernel.org>, Kairui Song <ryncsn@gmail.com>, 
	sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
	Shakeel Butt <shakeel.butt@linux.dev>, SJ Park <sj@kernel.org>, 
	Steven Barrett <steven@liquorix.net>, Suleiman Souhlal <suleiman@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Yu Zhao <yuzhao@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 8:47=E2=80=AFAM Aveline Noir <jm5905938@gmail.com> =
wrote:
>
> With MGLRU, folio_mark_accessed() returns right after updating the LRU
> refs and never clears the idle flag. A buffered read of an unmapped
> file folio leaves no young PTE either, so page idle tracking and DAMON
> paddr monitoring miss the access.
>
> The page table walker and look-around also clear the young bit in PTEs
> without clearing the idle flag. Clear it in folio_inc_lru_refs() and
> folio_inc_lru_refs_walk() to cover them all, and in
> folio_mark_accessed() for unevictable folios, which skip the refs update.
>
> Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
> Fixes: 018ee47f1489 ("mm: multi-gen LRU: exploit locality in rmap")
> Fixes: bd74fdaea146 ("mm: multi-gen LRU: support page table walks")

I'm not sure we need all three Fixes tags, given that they were all
part of the original MGLRU series. Would the first one alone be
sufficient?

> Suggested-by: Kairui Song <ryncsn@gmail.com>
> Suggested-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>
> ---
> Based on mm-stable, which has MGLRU-FG now.

This looks like the right direction for the fix. However, there is
still a difference between classic LRU and MGLRU.

Aging and look-around only consider folios belonging to the lruvec
being scanned, while a single folio, e.g. one backing libc.so, may
be mapped by many processes across different memcgs.

With classic LRU, we rely on rmap walks to detect mapped accesses,
so we have a single place to clear the idle flag in
folio_referenced_one():

if (referenced)
        folio_clear_idle(folio);

With MGLRU, we may clear the idle flag during aging or look-around
in the folio's own memcg, and then clear it again during a subsequent
rmap walk.

But I guess that's fine, as it still reflects the folio's hotness.

Reviewed-by: Barry Song <baohua@kernel.org>
