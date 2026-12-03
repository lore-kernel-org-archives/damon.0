Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796337556;
	b=vx71iE7muWtfmfpqnmX55FiKekCqdS8THWjt8jSNZsIYDNOxcYgg/Q2R/Z9zsnn8pYfe
	 QDYzgv2h0DQGRNtw6XzdNJOlyGNp+2sRKhO707G8sz2wbaI2583azw1qgvdTtNeub649u
	 ftI66EDJ+Mx7ldPMZ8iXuJ6a7KQceJhQgjukGk6Z1gDL+KMNesbFTwfpe2/3YPLjga3Gf
	 5aGINccYGw7eTtdRkTwp4o9EZYHLb47nuyZJGV2aiYtkpZjlgdEWjDeaPobS92UstQpPZ
	 271TvEkh6RonRuXhynqk+Qvl6qo6jHIOK8Wi3u9+j11fl3nlGqLZHFM4ipp5P/xIXcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796337556;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=tsTJ84FO1yP8OPtOnroP77nODxhqFjNsYcbRGCKQ1Tg=;
	b=PmZUaclj9z0nqrCoDEjed0TEr51W0rCTogVi/Q3PsE8x/auAZsB216Ov7heXAauKOeLU
	 p9apQYyaQbz1JjQB89FAkZU2GLyKlaZIVJomeEyPpx8jbwPCbUg5hVBa54KNpiAZm0gkK
	 OXq/W/ESzeFM7XDbbvfRvlJyyVBOGB1KCYeFMBe2zUcXXdqtZf20C0XGzJfLgPYZCtkT7
	 lQVOjqNh/2j93G0PCaCxY1SqMcVMl8uruPXUPyT1JiScMZliNCtUKA0+S3PzEU73agrSR
	 LgO6CG/X+vU5/5L919LKgHMxy7ml2X9qMm7ARA7t33xa5RuSCKhSFGXUC9qOu1Ibbgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOpZMKHt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A196606A322
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 22:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOpZMKHt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B3451F0092B;
	Thu,  3 Dec 2026 22:39:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796337556;
	bh=tsTJ84FO1yP8OPtOnroP77nODxhqFjNsYcbRGCKQ1Tg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JOpZMKHt6saCVbsx9WktKQwukanLeVERhcZUQ1ydkuHW1iz8D3oZ0K5HpbcHVxgst
	 fXwAG/ucgaSbQsweZh0VzJHEwdwqLIOAn2/OzY19loFi48ei3HNwwwro00eh8Ns1w5
	 9NTjqIyR9CW5mcPNjbOqUU0GxZ4ha9fFHAQ/BI2otVyYZPasVWwgNfEZrJRxfG/oH+
	 3xQeNit781bs+28aqYMx9Nfr5hlm5jT+DR+DGsRV4D0clWXF+AmD7e1NXNlK/fAbdL
	 v/B9ggrbyYXXcjUCCMm+yr9GjED4ReARVfRsDWqgineWcmNAYUByQoufWjZo38B1SQ
	 5egi5KTgeI47A==
Message-ID: <sashiko-outbox-248753@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 00/19] mm/mglru: frequency guided promotion
 (MGLRU-FG) and flag cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kairui Song" <kasong@tencent.com>
Cc: damon@lists.linux.dev
In-Reply-To: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 22:39:15 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 19-patch series:

- Patches 2-4, 10-13, 15, and 17: no issues found.
- Patch 1 ("mm/memcontrol: allow update of LRU statistic without..."): 3
  potential issues (1 Medium, 2 Low)
- Patch 5 ("mm/mglru: make generation page counters atomic"): 1
  potential issue (1 Low)
- Patch 6 ("mm/mglru: skip the flags cmpxchg when nothing changes"): 1
  potential issue (1 Low)
- Patch 7 ("mm/mglru: frequency guided workingset promotion (MGL..."): 6
  potential issues (2 Medium, 4 Low)
- Patch 8 ("mm/mglru: make folio lru referenced times count a ge..."): 3
  potential issues (2 Medium, 1 Low)
- Patch 9 ("mm/mglru: move add/del LRU size accounting out of lr..."): 1
  potential issue (1 Low)
- Patch 14 ("mm/madvise: adapt for LRU refs based operations for..."): 1
  potential issue (1 Low)
- Patch 16 ("mm/huge_memory: mark folio as accessed more accurate..."):
  2 potential issues (2 Medium)
- Patch 18 ("mm/mglru: folio LRU refs based active/inactive numbe..."):
  1 potential issue (1 Low)
- Patch 19 ("mm/mglru: make folio_inc_lru_refs lruvec lockless"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 5-9,
14, 16, 18, and 19.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-mglru-fg-v=
8-0-64f81c876c15@tencent.com
