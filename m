Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842685;
	b=rNGDGk5GMUFO3WI7RngBJHyxYJgGbDYNBiRFxIz8Dv3TaaHQzKZ7uMJlMWSwF7Eu4KwB
	 mN+QOiSfOW6afxdIWbze5l9IonhyZitW+KUFsUvNnBLEg96SRu+nUHn5ejEwYiLGLVjmw
	 7Z8axSx09eoOX7dQ/8J0r6vz25Xal2Coo856dDi651zBDCVAentNx7Y1dGSA/ulRY2dQC
	 AkiqBZ1bduwc8o5pUFar+C8zS/+wB5tML2wp0YMyl99xay42lxdf6YUQZuHyvDSvekvA9
	 lrlgpuRmVsaVcI56aHeArF60sdvOES3wu1im+pG1a8egQdfCgbgruU1XV02oH6FjuUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842685;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OvT2wTDg8KSAbKNvmms6U6BrV89V6OUDluC+X4Kr8dM=;
	b=uMjogt3gO0pm5pISQUxtwOCm1Qj9kg8tlSdDN+A8YOiL2lkCiCYwUYJeQ4Glz3MfaCJX
	 cFFGiwPnDX/QWcvKxXC1hl/Drnn4IC6BDCneRZ7vXiypuqPhHAd16ZKnII6n1dKPp7Zut
	 64Kj3iei7wF6+iOWVZFU8cr5hX/oTl4nkavmdxPNFEnJg/Fco06A8WKUmpL/8wiuexP04
	 nQ43Ofs7+zqR9bF3X/eYipmMcXAhD7nyTuEI/VRKnMaIUNSIlm+BdPbY9qs8Ut3AJy5Ol
	 r68pluXKg7fSgHjnZb+GQ479eHUGwoVQ+UZY6ucyKmusOonAeTojk7gU1ho0GHHz/zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuEwch6b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6FB606A31A
	for <damon@lists.linux.dev>; Mon, 21 Dec 2026 08:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuEwch6b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 732831F000DA;
	Mon, 21 Dec 2026 08:44:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842685;
	bh=OvT2wTDg8KSAbKNvmms6U6BrV89V6OUDluC+X4Kr8dM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iuEwch6bxxNyyD4CUBJJk88sikOnekfpZzmJ6Nq0MJB3/ZJb2DUIHO6Tryrsdh0GR
	 CWLYI2EcooNFFfrEMwVme7GFirSi20ZCHI7Wh6WOhbT7vtDmuIxO3+gvNWRPXihUH0
	 ZgmgrZkdgDjt2gLgIHhyevuUC5xLcoWFAWpjMg0KiGsLejoOkqm5MAs+3V+/Clb3yt
	 cXvgKDSTNcYcyO6vwg5AWM9ECAH+w+STyKWcpIHS5ZnlzGYXfzZTwaMe8Rs8naty/Q
	 LpBI/OF14pF7jJq2R3iv6hkRtrXsRhj4WrT1umYkPEpw7dEFY/HZvA6YNmNKpbpyvN
	 9SFqZse2YpOQQ==
Message-ID: <sashiko-outbox-281258@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] selftests/damon: skip drgn-dependent tests when drgn
 dump fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Enze Li" <lienze@kylinos.cn>, sj@kernel.org, shuah@kernel.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261221083400.629876-1-lienze@kylinos.cn>
References: <20261221083400.629876-1-lienze@kylinos.cn>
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
Date: Mon, 21 Dec 2026 08:44:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/damon: unconditional ksft_skip masks post-commit
  and JSON failures
- [Low] selftests/damon: missing Fixes trailers for drgn-skip bug fix
--

commit 4db30e0cef667caeca7126a10d1686cc21ba846f
Author: Enze Li <lienze@kylinos.cn>

> selftests/damon: skip drgn-dependent tests when drgn dump fails
>
> Both sysfs.py and sysfs_no_op_commit_break.py dump DAMON status via
> drgn.  They exit with 1 when drgn is not installed or cannot be
> executed, which the selftest suite reports as a failure.
>
> An unready test environment does not mean DAMON is broken, so these
> tests should skip rather than fail.  Change the dump failure exits to
> ksft_skip in both tests.
>
> Suggested-by: SJ Park <sj@kernel.org>
> Signed-off-by: Enze Li <lienze@kylinos.cn>

[Severity: Low]
This fixes a selftest bug where missing drgn caused test failures instead
of skips.  Should this include:

  Fixes: 4ece01897627 ("selftests/damon: add python and drgn-based DAMON sy=
sfs test")
  Fixes: 10725cd2b09a ("selftests/damon: test no-op commit broke DAMON stat=
us")

> diff --git a/tools/testing/selftests/damon/sysfs.py b/tools/testing/selft=
ests/damon/sysfs.py
> index ce54fa21c09fe..9c52c179f5c58 100755
> --- a/tools/testing/selftests/damon/sysfs.py
> +++ b/tools/testing/selftests/damon/sysfs.py
> @@ -241,7 +241,7 @@ def assert_ctxs_committed(kdamonds):
>      if err is not None:
>          print(err)
>          kdamonds.stop()
> -        exit(1)
> +        exit(_damon_sysfs.ksft_skip)
> =20
>      # resume contexts paused for safe state dumping
>      for ctx in ctxs_paused_for_dump:
> diff --git a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py b/=
tools/testing/selftests/damon/sysfs_no_op_commit_break.py
> index 5664f75186bac..7bcce6f0007d6 100755
> --- a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
> +++ b/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
> @@ -51,7 +51,7 @@ def main():
>              dump_damon_status_dict(kdamonds.kdamonds[0].pid)
>          if err is not None:
>              print('before-commit status dump failed: %s' % err)
> -            exit(1)
> +            exit(_damon_sysfs.ksft_skip)
> =20
>          kdamonds.kdamonds[0].commit()
> =20
> @@ -59,7 +59,7 @@ def main():
>              dump_damon_status_dict(kdamonds.kdamonds[0].pid)
>          if err is not None:
>              print('after-commit status dump failed: %s' % err)
> -            exit(1)
> +            exit(_damon_sysfs.ksft_skip)

[Severity: Medium]
Does unconditionally exiting with _damon_sysfs.ksft_skip mask post-commit
regressions and json.load() errors as skips?

In sysfs_no_op_commit_break.py, reaching the after-commit
dump_damon_status_dict() call means the first dump succeeded, so drgn is
working.  If commit() causes kdamond to exit or corrupts DAMON state,
returning ksft_skip hides the regression as a skip.

The same applies in sysfs.py, where main() calls assert_ctxs_committed()
multiple times after the first dump succeeds.  In both tests,
dump_damon_status_dict() also conflates json.load() failures after drgn
exits 0 with drgn unavailability.

Only the initial drgn execution failure should skip; subsequent
post-commit dumps and json.load() failures should still exit with 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221083400.6298=
76-1-lienze@kylinos.cn?part=3D1
