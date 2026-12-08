Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697700;
	b=lcrknlsvO0CE10Xg/vdewhcSuFMMFWRmbzSZojlj2fOsMzTc3lRcoWGzSza6kY3KV5A/
	 tYp2DzFXngeCQSAlOZqGPIrYFQf4qrz3pw/RmeeTogZVcgdprDgN77qcl4jFhI/FS8w40
	 gOj8YgKzvcOP38CCWkh5lDdYvcLwAjcDjOkH/MG0LQtINEYinBRyZZ5NJcH83PejG3Uud
	 ntDbFzQJ0L6YPutkEObpUhk7b0M5EY5qsIUnY3wHiO0jcICbsQWIIw6VJhTIT7CqmIGDj
	 hPKRhiGejrn0v8UgUhs+FxjGs/F0yubRZf+6xd6jpS1wpDDvXuzrDmsv4lx58QRVjgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697700;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=twNfndoPF7NEZyfBQ+5aGZQ4uuaUoX8nTgsb120iMws=;
	b=3HDFgF9MjjoxPdUfWV1zAprdzAssb3a+6g4+bmx1jwylJfMHfVESuWqUBWH9x3Rrt+bO
	 whmsYx7mOrgIjCwtUbyDdrNTGXNSC/gBD//FCDeD2sxpBFeSPyuwuCZClWOdgdilHpwvk
	 1HLhmrLLzWS2II99Gaq8VqjP1nE0aJANNYQdUgL/chD4JvpM26JgtPZujwOXE9TAgoy9e
	 yHRwYF3mXGl6NiZ72B0lZGR2LbgYgaYCuE41sQ5KE/GP9CwE2Oy6TU8htZ0bTIy+wiq7k
	 2J6JAPOCN7/hiRKpSv2skPN+OVcHJRLM0T1tRXwq02KwXgAgLyQSpd8mlvvQrUO3jSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhjEjKUQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88043606A32D
	for <damon@lists.linux.dev>; Tue,  8 Dec 2026 02:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhjEjKUQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 338121F0092B;
	Tue,  8 Dec 2026 02:41:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796697700;
	bh=twNfndoPF7NEZyfBQ+5aGZQ4uuaUoX8nTgsb120iMws=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mhjEjKUQbPQ/ndtCbvA0V7iVuOUOxQYHjYmlkSXz9E2maVUx7QM8ogt5bfvUiN4ua
	 qtdPM5ueI/yqzdZUhGx2jzVcmKieTpFOYwcVe64sT5EZWYKuChIvwHWtjqt5ejIHVE
	 HqXTpOW4sCK21iAhEske3BniNOvnCkAIbjq2jsWzpb1qE/5srZwoZKPK3o5k8unUFm
	 xNnTkoMXMU3uHzQ/uQyS7ucgdX/nlS1B7BQ9mUBEH6hVigYHYl+8dpUWdQEVCZtUM+
	 3TQD60uw9D53IDWPHTIbsi6gJ91B0HlkgJStkUZwz5P2+B/clBVKYHd9Z8q2DiVkoI
	 mnUd/jg5Cd6zQ==
Message-ID: <sashiko-outbox-255652@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] selftests/damon/wss_estimation: handle early
 access_memory exit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Enze Li" <lienze@kylinos.cn>, sj@kernel.org, shuah@kernel.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261208022729.135613-2-lienze@kylinos.cn>
References: <20261208022729.135613-1-lienze@kylinos.cn>
 <20261208022729.135613-2-lienze@kylinos.cn>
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
Date: Tue, 08 Dec 2026 02:41:38 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests/damon: pass_wss_estimation() masks crashes and
  prior fails as skip
- [Low] selftests/damon: pass_wss_estimation() swallows kdamonds.stop()
  failure
- [Low] selftests/damon: 40-snapshot skip check breaks stable backport
  to b5906f5f7359
--

commit 83a8bffc35b013a1dc65ef49f7bb4d78889de981
Author: Enze Li <lienze@kylinos.cn>

> selftests/damon/wss_estimation: handle early access_memory exit
>
> If access_memory exits immediately, wss_collected is empty and the
> percentile check at the end crashes with:
>
>     IndexError: list index out of range
>
> Skip instead of fail when fewer than 40 snapshots were collected.  The
> target might have exited after enough snapshots were already collected.
>
> Fixes: b5906f5f7359 ("selftests/damon: add a test for update_schemes_trie=
d_regions sysfs command")
> Cc: stable@vger.kernel.org
> Signed-off-by: Enze Li <lienze@kylinos.cn>

[Severity: Low]
Will backporting this to stable trees without 57525e596bdb
("selftests/damon/wss_estimation: ensure number of collected wss") cause
passing test runs to skip unconditionally?

In b5906f5f7359 ("selftests/damon: add a test for
update_schemes_tried_regions sysfs command"), access_memory ran for a
fixed 4 seconds without repeat mode and normal passing runs routinely
collected fewer than 40 snapshots.  The 40-snapshot invariant and repeat
mode were introduced later in 57525e596bdb, so this change should either
target 57525e596bdb (or note the dependency for stable) or only guard
the empty-list case.

> diff --git a/tools/testing/selftests/damon/sysfs_update_schemes_tried_reg=
ions_wss_estimation.py b/tools/testing/selftests/damon/sysfs_update_schemes=
_tried_regions_wss_estimation.py
> index 36e7ae5f826d8..ac57028503197 100755
> --- a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_ws=
s_estimation.py
> +++ b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_ws=
s_estimation.py
> @@ -39,6 +39,14 @@ def pass_wss_estimation(sz_region):
> =20
>          wss_collected.append(
>                  kdamonds.kdamonds[0].contexts[0].schemes[0].tried_bytes)
> +
> +    if len(wss_collected) < 40:
> +        print('not enough tried_bytes snapshots collected; skipping')
> +        err =3D kdamonds.stop()
> +        if err is not None:
> +            print('kdamond stop failed: %s' % err)
> +        exit(_damon_sysfs.ksft_skip)

[Severity: Medium]
Should an early exit from repeat-mode access_memory fail the test rather
than skip it?

In repeat mode, access_memory loops forever and never exits normally, so
collecting fewer than 40 snapshots only happens on abnormal termination
(such as an out-of-memory kill or a crash) rather than a missing
prerequisite.  Exiting with ksft_skip here also masks earlier failures
in main(): if estimation fails for 10 through 80 MiB and access_memory
dies at 160 MiB, the whole test is reported as skipped instead of
failed.

> +
>      proc.terminate()
>      err =3D kdamonds.stop()
>      if err is not None:

[Severity: Low]
Does the early-exit path swallow a kdamonds.stop() failure by still
exiting with ksft_skip?

Stopping an already-stopped kdamond succeeds in
damon_sysfs_turn_damon_off(), so a non-None error from kdamonds.stop()
indicates a real failure.  Moving the len(wss_collected) < 40 check
below proc.terminate() and the existing kdamonds.stop() check avoids
both hiding stop errors and duplicating the cleanup code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208022729.1356=
13-1-lienze@kylinos.cn?part=3D1
