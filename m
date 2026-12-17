Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541507;
	b=Vcj358F52FNSfh8xkKFN6CyxJlOdLPU0nTTzXeAS4O5R/1ZbrHk+dCGFEc89MGpY4YDQ
	 t94tTTUim3WSyIl1M7THhIupsERdQhT32m7/1edoK/PiDerw3MIMTRtsoH5cyCOtnN80x
	 GbTlVqQpu1FNtnYqm3wLNUuaOcqAb5SBtkxPbIz7pg7RRLasdOT3A/QPV8w5OiGJxKtUL
	 p4i5UgPgUtb5sy71yh4gWPhzSrbme2y/9ho+xbQKSqdzIz2D7yPWJrhcF0Q6+6uXyqtWv
	 oKp4J/2QsMpM4Au/Qp37Ghn8AvqIS0B7v2kJslhNcyWbX7juwsNr3Sz7oybfCYtsHtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541507;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QE9rOL2J98d7e9C9tTYU9GBnaWc2xzoeV7L3YLA3U24=;
	b=xpiAK9o8ye49tBGUwuk5vgSSog4wjEB/P6mKrUlu2N+g92KWiCkqBwzRRPEv/OgnDoiG
	 qH9obBGHwKknvqaRsisZBYghdGQcI6LBvl/lH4cCoeDMdPOhcbZxLxkaIerlueOH4OgG8
	 uC34qqOZbKQ2V9zEXRfwBkacjcYV5Z108caFsSmIVtG33t1N/1BLF5VSNxZKRkh8ua0Mz
	 x4cVQd9+6ES8EN39nz0KfZleKurZrj0pwVHMi/vFoASvLmp4yHw9zd1pD1MmkLKxBiWyh
	 xxa3xs9X2PvuoqpKwbEDxJMVErAFeUfC7UsY0C/pFi6pXvOlsvS2klBHnhP7d3CUEgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cw4jkyHi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF881606A31D
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 21:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cw4jkyHi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CABF1F000DB;
	Thu, 17 Dec 2026 21:05:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797541507;
	bh=QE9rOL2J98d7e9C9tTYU9GBnaWc2xzoeV7L3YLA3U24=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cw4jkyHiDC8tmEaV7YH+JjTmGTySZtmp5sWyK7tF1y3Qbe2U23LkhYJ4BjC3Vo+W2
	 cC7So0s2lEXVjuRZ0mj/VssuXcicG46GgYfCt99yQQeNHgy3RcGiek5sAlgGcZKX7u
	 XmEw/wpO7hJpPUXrPKThrgFAxmxWbawbDeuxNfOj/rLmCon3fT/Wb7H/twGanWozKL
	 KLIRzejhFkmOOWISAwwv2tkAvi6vlXPpunSwfaWtqFdrmL5YNrxqq3bVtowWwk8KZ7
	 Z4tJozj5R67W9tCtI+cCfhKkGwuS7c1QajAiP0sCEzlZbRHQ4AIUXXOHgh5qxIw6xQ
	 Y1Z+2U7KIEJ0w==
Message-ID: <sashiko-outbox-276218@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] mm/damon: expose busy report submission count
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ravi Jonnalagadda" <ravis.opensrc@gmail.com>, sj@kernel.org, akpm@linux-foundation.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261217205845.42772-2-ravis.opensrc@gmail.com>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com>
 <20261217205845.42772-2-ravis.opensrc@gmail.com>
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
Date: Thu, 17 Dec 2026 21:05:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] docs/damon: omit reports/nr_dropped in usage.rst sysfs hierarchy
--

commit e2e664fb58cf0f48e3f4d9964afb160b9070ebd7
Author: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

mm/damon: expose busy report submission count

This patch counts busy DAMON report submissions rejected with -EBUSY and
exposes the count via /sys/kernel/mm/damon/admin/reports/nr_dropped, along
with ABI/usage documentation and a sysfs selftest check.

> diff --git a/Documentation/admin-guide/mm/damon/usage.rst b/Documentation=
/admin-guide/mm/damon/usage.rst
> index 9312db5973aeb..ea4aa0c65fed0 100644
> --- a/Documentation/admin-guide/mm/damon/usage.rst
> +++ b/Documentation/admin-guide/mm/damon/usage.rst
> @@ -740,6 +740,19 @@ Please note that it's highly recommended to use user=
 space tools like `damo
>  <https://github.com/damonitor/damo>`_ rather than manually reading and w=
riting
>  the files as above.  Above is only for an example.
> =20
> +.. _damon_usage_sysfs_reports:
> +
> +reports/
> +--------
> +
> +Under the ``admin/`` directory, ``reports/`` directory exists.  In this
> +directory, ``nr_dropped`` file and ``producers/`` directory exist.
> +
> +Reading ``nr_dropped`` returns the number of report submissions rejected=
 with
> +``-EBUSY`` because the global report queue was locked.  It is owner-read=
-only
> +and excludes both reports overwritten by later successful submissions and
> +invalid submissions rejected with ``-EINVAL``.
> +
>  .. _damon_usage_sysfs_reports_producers:
> =20
>  reports/producers/

[Severity: Low]
Should the Files Hierarchy diagram earlier in this document also be
updated to list nr_dropped under reports/ and link to
damon_usage_sysfs_reports?

Right now the diagram still shows a bare "reports/" entry with no files
after the slash, which leaves it out of sync with this new section and
leaves the damon_usage_sysfs_reports anchor unreferenced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217205845.4277=
2-1-ravis.opensrc@gmail.com?part=3D1
