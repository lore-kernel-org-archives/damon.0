Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325923;
	b=d3QVkpMmTr6KeGPb22PFulwFBSW65kU/NGW8eYTSf3kUzSEpeVW4cle8I4Jzbh+9jmZj
	 myy77CGnX4rfVS0luqpdexfckZyNxh54C6HUwxmA2DKB/5Sx9x92HQ08yeJszz/knWdTL
	 /Rb+mLWE1lxFOVMMWcUaSLXlDoWT5a7sdiQQu+u4jAx514C+Nm82TNqrE9XkTbi4VUjSh
	 FFB7BsjicXCPO0DEjusDgvPwFZncpEatMyjvPhHr9EBs7lesVL/ZBEp/IU73469K2XKAk
	 0O98oSZ6511wLRtYN0BHALmhSx4VRNSAnu9mmMyUyscqculdwgyT5CWWko0jYx1d7HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325923;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q6zDXdq66bVSPaffDBlMFbnP3OmOm7KyyoXRGRTmxqs=;
	b=N8ElfdRdMCigF4mGJ76jfMI6qAIjj9XawMat9++26PokyyiA3ros9A/cPpVOns0sko3U
	 5ff/vUyxZqoKBZuJKg2k7Oq1G0v/FzAL93jzQ4fxeExTHrFpevg7x0msbd4f+U/rOX51i
	 VpVfzCe/L9Y67oyxm6bLp4ZS/VMdvjGb6VeFMk2tG2ECtRk551mf80VSNiw0Dh25OG19W
	 /ZYVC/sD11lgcK5nxSiTEVlpmEz5U1fFmyOzzk7tXhy16/+RKbD8Iyje9idUjyHHpw+hW
	 6IBqwLE1ZdEwfMCNd6Heiu8J1v6hApe2A8PShRA75zeF3TADX0Zg94t3K7hRMHiQA7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrWKFbJf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01FB7606A32E
	for <damon@lists.linux.dev>; Tue, 15 Dec 2026 09:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrWKFbJf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99B441F00936;
	Tue, 15 Dec 2026 09:12:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797325922;
	bh=Q6zDXdq66bVSPaffDBlMFbnP3OmOm7KyyoXRGRTmxqs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OrWKFbJfO6VMAdwg1hQv0Um2Rb3dg0S8S9f3N+KiboEWIO4lDfbg1mPwcWaJE27M0
	 H0b+E71h2UwcUKEVikR7k6OwZdjumOrI9W5FX7nVgsimpKVHyCd1Bc77ywBlSDUWVD
	 QxhwMKt4v8EESmgvm8tLE75vS4I/bzjEn/s5Wl3HryHvUdLNuEz48Lru2LWueqr17B
	 cGhYoCqEJlYJMiULBv+UwSp9yr5iBtCQZ7RFzzN9v0BEIlFdyle9IMqfC/UcWJ3pAB
	 9ZUa2HRtsgD7GjvdYIAsYQl6fk5/AlAPucoKSwQp7Lt1YJfhc3/ogxZiwLcGRgiSvk
	 JGm/AeIEyxHoA==
Message-ID: <sashiko-outbox-270278@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selftests/damon: skip drgn-dependent tests when drgn is
 missing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Enze Li" <lienze@kylinos.cn>, sj@kernel.org, shuah@kernel.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261215090246.686895-1-lienze@kylinos.cn>
References: <20261215090246.686895-1-lienze@kylinos.cn>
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
Date: Tue, 15 Dec 2026 09:12:02 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] selftests/damon: drgn_available() uses external which and bare
  except
- [Low] selftests/damon: drgn_available() checked after starting kdamond
- [Low] selftests/damon: missing Fixes trailers for drgn-skip bug fix
--

commit a92f6b94b4ea8ca61e6a3422701a67509d3bab03
Author: Enze Li <lienze@kylinos.cn>

> selftests/damon: skip drgn-dependent tests when drgn is missing
>
> Both sysfs.py and sysfs_no_op_commit_break.py call drgn to dump DAMON
> status.  When drgn is not installed, they exit with 1, making the
> selftest suite report a failure for a missing dependency.
>
> An unready test environment does not mean DAMON is broken, so these
> tests should skip rather than fail.
>
> Move the 'which drgn' check open-coded in both dump_damon_status_dict()
> helpers into drgn_available() in _damon_sysfs.py, and call it from both
> tests before the dump.
>
> Signed-off-by: Enze Li <lienze@kylinos.cn>

[Severity: Low]
This fixes a bug where both selftests fail instead of skipping when drgn
is absent.  Should this include:

  Fixes: 4ece01897627 ("selftests/damon: add python and drgn-based DAMON sy=
sfs test")
  Fixes: 10725cd2b09a ("selftests/damon: test no-op commit broke DAMON stat=
us")

> diff --git a/tools/testing/selftests/damon/_damon_sysfs.py b/tools/testin=
g/selftests/damon/_damon_sysfs.py
> index e7095c3365245..432c8c8823f0f 100644
> --- a/tools/testing/selftests/damon/_damon_sysfs.py
> +++ b/tools/testing/selftests/damon/_damon_sysfs.py

[ ... ]

> @@ -19,6 +20,13 @@ if not os.path.exists(sysfs_root):
>      print('Seems DAMON disabled?')
>      exit(ksft_skip)
> =20
> +def drgn_available():
> +    try:
> +        subprocess.check_output(['which', 'drgn'], stderr=3Dsubprocess.D=
EVNULL)
> +    except:
> +        return False
> +    return True

[Severity: Low]
Can drgn_available() silently skip tests even when drgn is installed, if
the which binary is missing (as in minimal containers or initramfs
images)?

When which is absent, subprocess.check_output() raises FileNotFoundError,
and the bare except turns that (or a KeyboardInterrupt) into False.
Using shutil.which('drgn') is not None avoids the external which binary,
the subprocess, and the bare except.

> diff --git a/tools/testing/selftests/damon/sysfs.py b/tools/testing/selft=
ests/damon/sysfs.py
> index ce54fa21c09fe..1e68f0e193f42 100755
> --- a/tools/testing/selftests/damon/sysfs.py
> +++ b/tools/testing/selftests/damon/sysfs.py

[ ... ]

> @@ -237,6 +233,11 @@ def assert_ctxs_committed(kdamonds):
>                  kdamonds.stop()
>                  exit(1)
> =20
> +    if _damon_sysfs.drgn_available() =3D=3D False:
> +        print('drgn not found')
> +        kdamonds.stop()
> +        exit(_damon_sysfs.ksft_skip)
> +
>      status, err =3D dump_damon_status_dict(kdamonds.kdamonds[0].pid)

[Severity: Low]
Should drgn_available() be checked before starting kdamond rather than
inside assert_ctxs_committed() (and after kdamonds.start() in
sysfs_no_op_commit_break.py:main())?

Right now both tests write sysfs and start kdamond before checking for
drgn, so if kdamonds.start() or kd.commit() fails (for example without
root privileges or when another kdamond is running), they exit with 1
instead of skipping.

In sysfs.py, placing the check inside assert_ctxs_committed() also
repeats it on all four calls and exits before reaching the non-drgn
test_memcg_filter_memcg_path_staging() subtest.

Checking drgn_available() once upfront in
sysfs_no_op_commit_break.py:main(), and in sysfs.py:main() after
test_memcg_filter_memcg_path_staging(), avoids mutating sysfs just to
skip and preserves non-drgn coverage.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215090246.6868=
95-1-lienze@kylinos.cn?part=3D1
