Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877394;
	b=amKE/pLfcoJh94oevL3Jj3BS7gV1PlHGghKKjchfWcx99hVaFys/DMixouIh8OMBzNTD
	 1ETLIeWznCpeZMxzVdXcLsNv33DIbi1J+oSuJDnzqhWK09uvqFZ7qQrKy3Xb3iqdzrX3Q
	 NWTQ5gYHabAXlSC5H/1kc/57Q7cjEjOt/ngINQXPcJLq4VzMZV9cOVg27mftzaNskyfnT
	 nbazreMYfEhAdZ09R5bMd3VQH4DfgF3uY4M6uM7ZI4c8IVWVnjzG0gu3u13hx7boBR1JU
	 /qiyGDDBynpc5/12RnPqJBbK1/K1zUgT5JbaU2PRb+NDGQWEwDUHmDFsAOvVTkImsig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877394;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=wT8mIOiypH8NhUlC9DkuYgqtVYUU0Vf+vszm7LtrdXQ=;
	b=Wlw2TrQ21iJn7p6ztuMWFnl6mcOtipQFpmXs+gNZ6t7Xcfr5OQBOgSNQUZOn70Am65v2
	 FVe9XI5NB+SIaSojk1n8ahhYtgcJKR1WoqpDNmK7j7HMFg65Rh9PWgQvvGCuCSdvMHOiq
	 wB9QPtEdAg0DkTry7K4rmSu7MXpY0eEiLS2HW6pm4noP0CXCcZTMN7ltwzERF+onXmb6i
	 +FJc8hmT1fvxIGCSCP0/GAq0M0z59DcdNpJAY7gXHpDMpDSS9l/Uij5FFtQ+EXBiI2xFQ
	 pcut50LqYsaP5Sj2k6KS9g2VJfncA6ABe2/X4yU7YWbSiAeGVdqGdHTBtyv0ScXMEOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEkl1DwW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99218606A338;
	Mon, 21 Dec 2026 18:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEkl1DwW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69A2C1F000D9;
	Mon, 21 Dec 2026 18:23:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877394;
	bh=wT8mIOiypH8NhUlC9DkuYgqtVYUU0Vf+vszm7LtrdXQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NEkl1DwWT4zZdbBlWfk+Egy86Mx/muuWnX3EBwbonYIk1L7l9r6uF0WsYBbG2hGDv
	 BFhp0Rvs1xgKDoT1OIyJ53+RdsHiZQZLsgpHLA8SkCQpm+b1hyZdqYjbSCZuxcJiep
	 ciqjX9nznxFqTI6irQHETsZpvghfb+2tZZIspS8wCw9Zh1qyPE1EJIufnCEwtmiEuB
	 nF3/OpAnBSPX/e40wzmPFUdJB3WFbe6GuSVVT7CE/dY2q4Pu2wbjrXLMh3T5RpIKyd
	 yp8ESqK+RUttNj9OBureUwzK/MHmGxNtQEuVYPJ3ZOWGRhfLWDdYBLUCOtZboFV6xW
	 EoqixqVMN5MDQ==
Message-ID: <c72a2803-6123-4a31-a46b-5476dd557073@kernel.org>
Date: Mon, 21 Dec 2026 19:23:03 +0100
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm/mglru: clear the idle flag on folio accesses
To: Aveline Noir <jm5905938@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Axel Rasmussen <axelrasmussen@google.com>, Barry Song
 <baohua@kernel.org>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>,
 damon@lists.linux.dev, Johannes Weiner <hannes@cmpxchg.org>,
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>,
 Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Oleksandr Natalenko <oleksandr@natalenko.name>, Qi Zheng
 <qi.zheng@linux.dev>, Ridong Chen <ridong.chen@linux.dev>,
 Mike Rapoport <rppt@kernel.org>, Kairui Song <ryncsn@gmail.com>,
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev,
 Shakeel Butt <shakeel.butt@linux.dev>, SJ Park <sj@kernel.org>,
 Steven Barrett <steven@liquorix.net>, Suleiman Souhlal
 <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Yu Zhao <yuzhao@google.com>
References: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/21/26 00:58, Aveline Noir wrote:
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
> Suggested-by: Kairui Song <ryncsn@gmail.com>
> Suggested-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>

Is this urgent? If not, it shall be ignored [1].

[1] https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org


-- 
Cheers,

David
