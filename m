Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541625;
	b=lAnBRxu2DPBfqPAH0r/2Izy5q7c1lc5iO7xES/xCdcwYyhW6isdCkILZ4cFuiTNG1/a9
	 ri0efzW16+TT7bDOWkPRnn6yGVPX62zipB85x1Xn404OcquF3SRDjd16/lxC1STB3YrO3
	 nPXeU6o7KPSd7lK5dIr7tTsjF842FU9oYwxAIr9pE1p+kR27jUiO1mTNR5cTS/lhwZd8b
	 L799gOwOqfckwQmO3pzSJuUvIJpstqt/wf+fKg6693vi3UATk2hxCWG6SD2qLKty8W2NL
	 PLQYJtOHuFQxupzY12reGedzLQMOGIHKAIi8/8Hnp8ez6SY/J10Ufw5Oltpn19y6NGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541625;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K0PsG2bOW2TO3szdRR5Sgf/L6a+XNs8LJRSKMi7GBrw=;
	b=jvk6wBFzJe0SXzkV0gbKg9IaFUNBcF+6W5CXYqFUbkXz8KID/jrTorLDVQtKdZKmdhiD
	 IVhmTYRaQI1mIg4Uxfos8TwCvKdN6y/ZT8jcGO0T4ji+swTia0o6P0B8PsDJPVGTktgVr
	 Zx9Zcgn1/OHJ9aHQwDENsOPWS6C6JG42SgBRYSzVYF5COU1WUQrlZZ+iDbHXn+PaKq3NH
	 eZr2LNsaAgwgCYE+804Yt6l7P/6nxHwF6CQvHzb+Vwq7MFuT97eCxtRaGKxxc10mX24Tb
	 XXZy/ZR4sUZUNwRjpiBn08fHegm31xTAxASCBBnaj7g84IwOU9E7q0NGlteiVsOjsCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FG4C28vd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F83606A31D;
	Thu, 17 Dec 2026 21:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FG4C28vd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2862D1F000DA;
	Thu, 17 Dec 2026 21:07:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797541624;
	bh=K0PsG2bOW2TO3szdRR5Sgf/L6a+XNs8LJRSKMi7GBrw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FG4C28vdgkhT9LMc80rAvcUPlj7hvdBD6dWlwmJyr4kbH5+Kb0MY9lTchq7GHGvh1
	 UcfEkWcz0A0wMtHO8uwd0UjfBkke/quYykxPPgmixkQEwYBulyEwx0dNm0+uhovOpw
	 DjLj7ZlHIXjaCUqDTVt1fKxnYikyWbR38uUhuuW8nUJSNrHpAQmnDSdnJjiEishO5K
	 g/n5UrNZWbop5yRbdysK9YB0hOBI5tfoPC8Nrh8HbL4vGXSvfOMkkWWM3VpIZVNqF1
	 m7cjamwAld2Mb4dSvs5vEjRCODExJtDdCtqn3NisasgAJ+O1NXgb6XINuhxiRQ87jH
	 Xa6laqFXIJQew==
Message-ID: <sashiko-outbox-276222@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/damon/core: add damos_quota_goal tracepoint
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ravi Jonnalagadda" <ravis.opensrc@gmail.com>, sj@kernel.org, akpm@linux-foundation.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org, rostedt@goodmis.org, kunwu.chan@gmail.com, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261217205838.42752-1-ravis.opensrc@gmail.com>
References: <20261217205838.42752-1-ravis.opensrc@gmail.com>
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
Date: Thu, 17 Dec 2026 21:07:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/damon: damos_quota_goal tracepoint prints raw internal metric
  enum
--

commit 8b5d60701a7520d983d21a1402cf85abe2fde268
Author: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

mm/damon/core: add damos_quota_goal tracepoint

This commit adds the damos_quota_goal tracepoint and emits it from
damos_quota_score() for each quota-goal evaluation.

> diff --git a/include/trace/events/damon.h b/include/trace/events/damon.h
> index 8851727ae1627..19c4b1529ae14 100644
> --- a/include/trace/events/damon.h
> +++ b/include/trace/events/damon.h
> @@ -74,6 +74,43 @@ TRACE_EVENT(damos_esz,
>  			__entry->esz)
>  );
> =20
> +/* Per quota-goal evaluation. */
> +TRACE_EVENT(damos_quota_goal,
[ ... ]
> +	    TP_printk("ctx_idx=3D%u scheme_idx=3D%u goal_idx=3D%u metric=3D%u n=
id=3D%d memcg_id=3D%llu target_value=3D%lu current_value=3D%lu",
> +		      __entry->context_idx, __entry->scheme_idx,
> +		      __entry->goal_idx, __entry->metric, __entry->nid,
> +		      __entry->memcg_id, __entry->target_value,
> +		      __entry->current_value)
> +);

[Severity: Low]
Should metric be formatted symbolically instead of printing the raw
enum damos_quota_goal_metric value?

enum damos_quota_goal_metric is a kernel-private enum with implicit
ordinals, whereas DAMON sysfs (damos_sysfs_qgoal_metric_names[]) exposes
metrics by string name.  Printing raw enum numbers couples user-space
consumers to the internal enum layout if values are ever reordered.

Using TRACE_DEFINE_ENUM() and __print_symbolic() on __entry->metric keeps
the 4-byte ring-buffer field while emitting readable names and exporting
the mapping in tracefs format metadata.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217205838.4275=
2-1-ravis.opensrc@gmail.com?part=3D1
