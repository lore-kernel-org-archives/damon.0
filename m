Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064814;
	b=YarpJc/ccw5zD2OF6qmdBow/EhJDgun5al45qKmjKiQv0ntFM3ue/S6epJv7T8hZ7iMa
	 S+Lp9r8IkgGrqtmZ7b9atxUjsEy49XvYLmxswU0Oow/3NLcW2/oFzBVkrshBA1/A7DrgM
	 9tnsF+GFAmFBMgDJBW1dN/dMTq3aTyuI+4qjatNY1wSDKPewPZUQVzxk7epSODZNpUfSF
	 7z42+YY/NRhoDlK5PPfHf0Pg+PZVFmmgIFzHddBJYYGrf5+QYZaNuYCLhqPk09JKkjEYb
	 Haww/SOJ+SE0GVWIAk4aBEvh/AxNNypf8DWH89DNxRKmmxuSto/tve7NrXAbjBdaAhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064814;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BXXKnc/gTXFJJEt10QG7iRI6MSD0AlkxMSF4M/evEOY=;
	b=tmWpgI8uGpmwzF8vwbX6s9qN1EUQo+S9xIhAtRnWIc0v9wdxwYzXzenU9F3dp4hTWTVd
	 o5bElbGr5o3PqK4vzeWZkQ3k/2oa2lBEUmh24panw5GpSUWQBx1JTKl5zGRvJv8T/M9+r
	 pS/ESl0WdCTQsk6MipaAbfqbQdHcInv6Pun2dCuGuUnWIFw/kBclCg+GLPNSwzE7/iblI
	 sEa3ITdwEYGLwRhFy0EO35We1a1dc5t1e2n+9i6wQ57A7skwcqw6pzxg5uOlNypDEavFu
	 q6N3P+2YakgOpJRAc7vKwYOQ5yUUHCeCEDEOs3wkzoONA2KZSKy7bGWgr7cksnC3JGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mz7n944W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAAF7606A31A
	for <damon@lists.linux.dev>; Sat, 12 Dec 2026 08:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mz7n944W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DA201F01562;
	Sat, 12 Dec 2026 08:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797064814;
	bh=BXXKnc/gTXFJJEt10QG7iRI6MSD0AlkxMSF4M/evEOY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mz7n944WH5vXrxHwtvCr9hBkq9qHLDUWl+C1A5+kDRT1bzOctt8YAJ0S+C+U4A4J8
	 PFBHqJ5FFtSlIYF+5zKw9kAKGaW8IHZ10b+3iaovFRV3EcceZHNJOPtaR0aNvqgiCy
	 Pv8+jVjKo3d2kKig4An9HH93hdZrO69kF9iicFZhHz9ePCJGhmOJvcgGi+wTl0SJIe
	 3ZiH5YGxo53spXFBBKgSjzh9zMgGqrHXwR0o0fw8L2QACTp1hEjUtalLlDhW5YNfU+
	 p0WUwQC4vq/MOQELbq9FBSoeg3a06CJKqVPq945PLp8Zpwp7tW36n9B30IF+e+j+9g
	 yNq11Ve7qd6mA==
Message-ID: <sashiko-outbox-265232@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] selftests/damon: support 32-bit systems for access
 pattern age
Reply-To: sashiko-reviews@lists.linux.dev
To: "Enze Li" <lienze@kylinos.cn>, sj@kernel.org, shuah@kernel.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261212083126.596414-3-lienze@kylinos.cn>
References: <20261212083126.596414-1-lienze@kylinos.cn>
 <20261212083126.596414-3-lienze@kylinos.cn>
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
Date: Sat, 12 Dec 2026 08:40:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/damon: missing Fixes trailers for 32-bit age maximum
  fix
- [Low] selftests/damon: age max uses native_bit_width instead of 2**32
  - 1
--

commit b5a338ff2c17acd4d85b71b4c1f1bc250760ffff
Author: Enze Li <lienze@kylinos.cn>

> selftests/damon: support 32-bit systems for access pattern age
>
> sysfs_update_schemes_tried_regions_wss_estimation.py, damos_quota.py
> and damos_apply_interval.py set the age maximum to 2**64 - 1, which hits
> the same -ERANGE from kstrtoul() on 32-bit systems.
>
> Use _damon_sysfs.native_bit_width for the age maximum, as done for the
> size maximum.
>
> Signed-off-by: Enze Li <lienze@kylinos.cn>

[Severity: Low]
This fixes a 32-bit test failure in three existing selftests.  Should
this include Fixes trailers for the introducing commits?

  Fixes: b5906f5f7359 ("selftests/damon: add a test for update_schemes_trie=
d_regions sysfs command")
  Fixes: 51f58c9da14b ("selftests/damon: add a test for DAMOS quota")
  Fixes: ce7a2834659f ("selftests/damon: add a test for DAMOS apply interva=
ls")

> diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tool=
s/testing/selftests/damon/damos_apply_interval.py
> index 0ad110be0fb94..b8f0c065abb2e 100755
> --- a/tools/testing/selftests/damon/damos_apply_interval.py
> +++ b/tools/testing/selftests/damon/damos_apply_interval.py
> @@ -23,14 +23,16 @@ def main():
>                      _damon_sysfs.Damos(
>                          access_pattern=3D_damon_sysfs.DamosAccessPattern(
>                              # >=3D 25% access rate, >=3D 200ms age
> -                            nr_accesses=3D[5, 20], age=3D[2, 2**64 - 1]),
> +                            nr_accesses=3D[5, 20],
> +                            age=3D[2, 2**_damon_sysfs.native_bit_width -=
 1]),
>                          # aggregation interval (100 ms) is used
>                          apply_interval_us=3D0),
>                      # use 10ms apply interval
>                      _damon_sysfs.Damos(
>                          access_pattern=3D_damon_sysfs.DamosAccessPattern(
>                              # >=3D 25% access rate, >=3D 200ms age
> -                            nr_accesses=3D[5, 20], age=3D[2, 2**64 - 1]),
> +                            nr_accesses=3D[5, 20],
> +                            age=3D[2, 2**_damon_sysfs.native_bit_width -=
 1]),
>                          # explicitly set 10 ms apply interval
>                          apply_interval_us=3D10 * 1000)
>                      ] # schemes

[Severity: Low]
Should these age maximums use 2**32 - 1 instead of
2**_damon_sysfs.native_bit_width - 1 (here and in damos_quota.py and
sysfs_update_schemes_tried_regions_wss_estimation.py)?

Unlike max_sz_region (unsigned long), struct damos_access_pattern defines
max_age_region as unsigned int, and _damon_sysfs.DamosAccessPattern
already defaults age to [0, 2**32 - 1] since commit 80d4e381075f
("selftests/damon/_damon_sysfs: use 2**32 - 1 as max nr_accesses and
age").

Writing 2**64 - 1 on 64-bit systems currently works only because sysfs
parses age with kstrtoul() and damon_sysfs_mk_scheme() silently narrows it
to unsigned int, so using 2**32 - 1 avoids relying on that truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212083126.5964=
14-1-lienze@kylinos.cn?part=3D2
