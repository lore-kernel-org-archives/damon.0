Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541450;
	b=4baiH7fwLo9Nju+k92FlT5d8sdBZbwwgB9BJ16ODnaRRpmw3qUpHsAD6lkN52+eZ2oGF
	 ZHJWiwfnSI17EcUO1oL1FTic2/zmZ31F7xaMGxCc9QjpH+DQg675/GNhDSkejINrRvSYm
	 L54Opu8zv9WRipRj518C72Lt2FRlBg+F2ZBAa1T7FrUeYCvc77MfhVY7BcGxBkUtkc4Fs
	 sUHWQGqATFQ2UpfKJdCkVyJ+4HmFr/c+yBWv2L81NkhBNNNbrfwg98ILtfi7H28dXWqDv
	 yVPOkzJREt+LIXqrn79qvcdQmKzvP3NS00AmdaAGpd9msL3lBCxqbCePjcyLWKbLRug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541450;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ncnMaMv7j0Ppf813APsx2OzNQTNuVc4wKUhSy1ZYmF0=;
	b=FGDt//xv9+PlNHJMzYYHZqMMDgZPWLvQVLzY94mKydFLnn73CpqdcuV/gHobEDI09OBJ
	 h7H2segx4QbU0CkgIYayDI1ylFXr8m4f9/j91kNAP5hQmsOa8joEgXi10fGc26cpzwmlQ
	 7UqkLd4Xwuf8hF/Xc7OeYHr/Kgu3TZPQ7y42jI1fAb7GVdJWICIDwyWCFBdisjjImzdVz
	 tcPrQqdEDMZy+yzFbo8eKb/kSlNP4Gd4O6koX6h75W27n8crbNie53biGZRsCb3W3NdsV
	 r1rQFF1LgPNRQS49nCk96t5ElAbqW9k8dIgpdyVTzfDmW8gd9eOJ9j/O3bwRU4P784g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdmIrSWl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5BF6606A31D
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 21:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdmIrSWl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B1A61F000D9;
	Thu, 17 Dec 2026 21:04:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797541450;
	bh=ncnMaMv7j0Ppf813APsx2OzNQTNuVc4wKUhSy1ZYmF0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WdmIrSWlZAO701sofuqioL9j1Tuyz1FNZmu5nC9fEjCD35w/a45vT2WNrgjlQZK3g
	 CjctiOp8iW19w4Yn7l/DdCeAvghp6LqoriWuxvIze1rzU4dZuZhHgWrAoRwheOarj7
	 jbmCC5RIf+bPITLhOJNhhCEl9BsV/Eo1kOEuuZONg6rnLl8KtLKG8RAs5klv7jgDzE
	 m4YESR/GYeAS/8rlibwBWub5Xk5HrDDj3p98s0OEzl+8eaLQvBMMJel6Mx79SwGXzK
	 DSQUSXO2o08cvHk1puzfrmeh86UQrt6QUqkpoY5SPT4aAOXTa9eoNsjBEJSliBhiMi
	 CqK5vBydy5kjw==
Message-ID: <sashiko-outbox-276216@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] mm/damon: reject empty and inverted report ranges
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ravi Jonnalagadda" <ravis.opensrc@gmail.com>, sj@kernel.org, akpm@linux-foundation.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261217205845.42772-3-ravis.opensrc@gmail.com>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com>
 <20261217205845.42772-3-ravis.opensrc@gmail.com>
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
Date: Thu, 17 Dec 2026 21:04:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/damon: missing Fixes trailer for damon_submit_report() bug
  fix
--

commit a455e0e760b45d1fa9ed5b94c8d994ceb4bbe579
Author: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

> mm/damon: reject empty and inverted report ranges
>
> Report submission accepts ranges whose end is not greater than their
> start.  These do not describe a nonempty interval, yet consume queue
> entries.  The manual sysfs producer does not validate their ordering.
>
> Reject such reports with -EINVAL before stamping their time or taking
> the queue lock.  A range starting at zero with a greater end remains
> valid; this check does not validate physical address resolution.
>
> Update the DAMON sysfs selftest so submitting from an untouched [0, 0)
> producer, an equal [start, start) range, or an inverted range is
> expected to fail, and verify submission succeeds once addr_start <
> addr_end is set.
>
> Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

[Severity: Low]
This looks like a bug fix for damon_submit_report() accepting empty and
inverted address ranges.  Should this include:

  Fixes: 00ddb525d45b ("mm/damon/core: introduce damon_submit_report()")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217205845.4277=
2-1-ravis.opensrc@gmail.com?part=3D2
