Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581037;
	b=E1tdHjZ7q70W+Bzvwcd6M0cPcYBktYsxdxxOkm3zUdIs8LqkmIUAIs5lI+LzMUvYUI9I
	 3qrjpwaaGwsR2S2o1yC7ShckEVqToOIzLVNBTheIsHEmENLxAyrS/0VHLNJxUj0I3KNrJ
	 EOfL0YZ+S9aJs1c2zFMcgB0NDmjFW0Tf4TfhVXlwpNjT7ylgpfsCk76EKA2uWtDNf7QAH
	 JWGF+smMUfzT2C350+jVwUEBkAKMYbxqJZ61iTid09hO3cUETAh+RYnhh/Lej6o9aLBo4
	 76a50TdETtogW2pnT7HqhO/zn5Mj0xr6DG2gUI4tnufCBYGScYE82BM/NdqjPDV/LUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581037;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=x2McCRJghAYwYLwdBk/VyFyRpElt1e+778wlYKTsMUc=;
	b=GXDgiXKg8zzikNb4Vz/P9TcA02oWQneO8AWqL2x+aSfKi0HlBq0GylSKOO8ezfdeEsv5
	 BjynlJ15u5SazyWQ02OunrcsR3v53Wq4Ej5duuL7Uvmein8Koc/t0hnhUNBfAySDooPGi
	 LX+zI1ltThLCcZC9fSrnM+xZViyR5kf1rKwkBzBFn9sB425CLMqdNMjOy9QQMmrTw5Zhg
	 NFOqYmfM4X1jPYIUp1l/HFCsS69qXDBltA7Ok1YyHIAR2lnXjpDiiY8fGBTuuDHQYCR4/
	 mu/yjLAJNlNfHbxvehB4D+AlbDmRRWN/u9TfWI09Vh+Q/zK2yObe8wo+NoFJ+ySGOng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eosx1y7A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 707E2606A31F
	for <damon@lists.linux.dev>; Sun,  6 Dec 2026 18:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eosx1y7A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B79F71F0092B;
	Sun,  6 Dec 2026 18:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796581037;
	bh=x2McCRJghAYwYLwdBk/VyFyRpElt1e+778wlYKTsMUc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Eosx1y7AZpRGCgMP37/j81mHvMF+aAWgXQuUUpFxziur7hhVGaQvoFO4pO5FZaDeh
	 IfniIjVshA2YfW4olhlCmxggrx3b6EEQO7G58GRaBC0l/A2amDs4m4/b6uv89vGqwq
	 EtG3o26LkplQe+D3+YTzarzcAMITMPBG5kwR9NY5q3URrh3NjJWp++BeoDcMBMZBjj
	 QKPCZqEzybjflB+TfnES6yoXk6JgCji/NZ/hiNDmLJvrn24iJFyRxbX4SJMMy2IeTR
	 u30SVsoPiYRDojxlpKwJehXjEHgXFZ0uNS6wDpNz36VMnBO0CN7ltzCRJltu8a/TgO
	 cTGSo72fhnQGw==
Message-ID: <sashiko-outbox-252695@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] selftests/damon/sysfs.sh: fix typos in test
 messages
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>, "Aveline Noir" <jm5905938@gmail.com>, "Enze
 Li" <lienze@kylinos.cn>, "Lian Wang" <lianux.mm@gmail.com>, "Shuah Khan" <shuah@kernel.org>, damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261206181216.85373-3-sj@kernel.org>
References: <20261206181216.85373-1-sj@kernel.org>
 <20261206181216.85373-3-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 18:17:16 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/damon: Fixes tag cites stale pre-rebase commit
  e6e80ed3a810
--

commit df089b772a82c397d77d92375a4b52d26b27f816
Author: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>

> selftests/damon/sysfs.sh: fix typos in test messages
>
> Fix typos in the DAMON sysfs selftest failure messages:
>
>   "invlid"   -> "invalid"
>   "uinvalid" -> "invalid"
>
> These strings are only printed when a test fails, but they are
> user-visible, and the same function already uses "invalid input"
> for the producer_state test.
>
> No functional change.
>
> Fixes: e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic tests for admin=
/reports/")
> Signed-off-by: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
> Reviewed-by: SJ Park <sj@kernel.org>
> Signed-off-by: SJ Park <sj@kernel.org>

[Severity: Low]
The Fixes tag cites e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic
tests for admin/reports/"), a pre-rebase mm-new commit not in this branch's
ancestry.  In the current history, test_producer() was introduced by
d04ac264f0fb ("selftests/damon/sysfs.sh: add basic tests for admin/reports/=
").

Should the tag be updated to:

  Fixes: d04ac264f0fb ("selftests/damon/sysfs.sh: add basic tests for admin=
/reports/")

or dropped if this patch is meant to be folded into that mm-new commit?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206181216.8537=
3-1-sj@kernel.org?part=3D2
