Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076354;
	b=DLu0VKKDhOXYUbLNLWz8nfuvxYhRa5acXrVWgiI8VjpM5v1ml6YBGZ15MgNTD2rUute/
	 Te8yaoxd3FIWcroCTPtDCnfGMuiO2hp1q4xKdQ5yg5sfuQSB6lNv4enVjMtEV0fiAbrw5
	 kZMb5UvmZzLGkMDaDpMW1RSRYXA+d+ubBZEMGzc8zJTV/4rW7XX6NDPJTUEMF0aSUkIdT
	 f4OdOBfHkqpupY/fznieCXKv6e7NfuRc4QhNdDZAi20rRSm0qNNkgkyNV5/F0VfU1fi1G
	 7EXBZkrEZa2Mtc+CuTu1qdnp1ne14Zoq0VjfEa56uu0kFyOGI+EDej3CTpHuRpgItcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076354;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=DER2EkYXnjtnI7hMFQOZxOo0pi7Qykv7bkxg/yrl4kc=;
	b=Xsya0shRjWxALVTjZm7X8rZUjKMxAwrACBdfELplcSLt6r1+RiElkYjOATF/3MLnvSpW
	 f9C6jcJE92wrHkRDVneBq/t1zFa8Gf7YT7e84Ra15TY45YU8j4wgH6vOo5wYw+FRT0CP/
	 RtIrnamjrnjOsuYyIJXjhjqC5MiWjUaNbVxCLbEmITGM4eiPYhaCYHJbi/TR+inuZO2u6
	 D3zKMuHABMeouRjd62OrFAZ8wzT2W3XxoKCqpax0A8i8fKteEvZj0QcHEhKZ/g+HhmksY
	 0V4ohav32BpQ+tbLbA0KMCLlb2CDjp94jm9AuzSZ7fMshSqqkptzBE+KeRrdVU+GFXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aL5HGXE6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C0C6606A332
	for <damon@lists.linux.dev>; Mon, 30 Nov 2026 22:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aL5HGXE6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E82FD1F00925;
	Mon, 30 Nov 2026 22:05:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796076354;
	bh=DER2EkYXnjtnI7hMFQOZxOo0pi7Qykv7bkxg/yrl4kc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aL5HGXE6WxvVpxLKUx9dNwH9ZqEh6+AjEE9YEb1C6a9UMY8EoTU3f/5zxNNlKFXUQ
	 nccw82At+OXPwFWx3QcadFE0V2zfMdyI044EE3t0cs67Xh8wXzvPpWReu4PLAEuEtk
	 6xcPFkkdTiu7LLhABMBHOl90edIUbXSfA/708l6tbDGAojSdQUEKfvleD/DPAfsk0t
	 s/q4Da1mmAoxtKNuUhrg0N3FXE1tXZe8iJ7GEFXlJfTVIAkChxcOgNqVvenn2JAkep
	 ixbLzpLx/l408lepCAb3L1d3O+X7Ol2TdqRTX7oecVrrEb3BCHrRSTZulZp7WcGkDN
	 9K0emOO13GKYA==
Message-ID: <sashiko-outbox-242075@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/damon/reclaim: use age_ms filter for min_age
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arijit Desai" <arijit.desai@crusoe.ai>
Cc: damon@lists.linux.dev
In-Reply-To: <20261130-damon-reclaim-age-ms-v1-1-595659163211@crusoe.ai>
References: <20261130-damon-reclaim-age-ms-v1-1-595659163211@crusoe.ai>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 22:05:53 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

> From: Arijit Desai <arijit.desai@crusoe.ai>
>=20
> DAMON_RECLAIM converts its min_age parameter (in microseconds) into
> DAMOS min_age_region, which is in aggregation intervals, once when the
> parameters are applied.  When autotune_monitoring_intervals is enabled,
> the conversion uses the initial 100 ms aggregation interval, but the
> auto-tuning soon grows the interval.  The region age threshold therefore
> stays at the same number of aggregation intervals while each interval
> becomes much longer.  For the default min_age of 120 seconds, the
> threshold becomes 1,200 aggregation intervals, which is about 2.5 hours
> once the aggregation interval grows to about 7.5 seconds.  As a result,
> DAMON_RECLAIM reclaims almost nothing in that setup.
>=20
> Use a DAMOS_FILTER_TYPE_AGE_MS filter that rejects regions younger than
> min_age instead, and set min_age_region to zero.  The filter compares
> [ ... ]
> changelog, and ran the tests above.  I reviewed the change and the
> test results.
>=20
> Link: https://lore.kernel.org/20261121015324.83753-1-sj@kernel.org
> Signed-off-by: Arijit Desai <arijit.desai@crusoe.ai>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-damon-recl=
aim-age-ms-v1-1-595659163211@crusoe.ai?part=3D1
