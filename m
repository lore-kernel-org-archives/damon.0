Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697574;
	b=mfs+gG8MIZILxmBYqtw4SX4JkKVhzlo/0V2FJSrFAlc9gypORuR9REI4PDV9YOO1pIi6
	 0uErrsWxYJfWVGR3d8ATX7UmCZmokUdXM1Z34WJpPV/JDi3ECLKg6eDdl1vkf9Z6ufIHY
	 sz3aRhMp3gUjmM6PaCfhXPas/bJSkVzsPbhMfR1R3KZ0XBpAed25nrUC1Yhz7a6bHsxnY
	 t0MLLd1dDV4vQ2D1AyX/YYGkbzgGz2AmyxWwQZTD/uq62NyiwIS8CnU2j7FIhqBU8gMIU
	 HI/X/SMwKJv/G5Ca66/xT3qwKZ9JKKQkdxgoVBgCmJkvUpAPGVoO014TKwzdDJZC6Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697574;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xKbOpKD0CUooieHK7q29rRkYkGYeEa70iwfTZt0Gn7o=;
	b=2Bgyb1KTGUGArU0pH9jGevft9bNjPWWcj/Omhj6s6ccKJR21CMsiOTtJYaGjXYmrraqJ
	 z4kwkNeoECkcGSAjdi+/WdUBlU0SmXxgwrjllcThvh3MGk9A3RxqCx+aeyE2dhNP93jl5
	 JPsJ5z8Ujge7DYUxAEWo+WExEoYiIvQ9kGQ0C8VEj5B2QZQzF5PPytpNBRfEg256IL59j
	 b1ibegOQRb0n1KjhF5Hqc6etbloOXKZ99iUiY4mrRZhQWP3Ip2+XyS7q2ar8DLOB7SMVC
	 GhU500FNDRKUP1DDJy06c7CfpiCCsNuymnESkdBU8s6dssfGT0tX/Nm6ojQQYNPXznA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+iONz4p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC2F606A32F
	for <damon@lists.linux.dev>; Tue,  8 Dec 2026 02:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+iONz4p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4305A1F0092B;
	Tue,  8 Dec 2026 02:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796697574;
	bh=xKbOpKD0CUooieHK7q29rRkYkGYeEa70iwfTZt0Gn7o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N+iONz4pTSl9Ekkt3AKo5HGEJGlfjwK2vs82znNQACkrUIV1P5VEVbEvKrxcgBZbK
	 1XzH2WWAksmUIgxQ4i7UE+UDuqXtvnLbMGIRmEtX6sxkdTzeNTX5cRYLgLSZOqaw/x
	 08RxNJ7GXbouhR9VBk9DmiisbkGczT7jNWKr51Y0RDGh1BHIYQbyLJ6TmbX9GnlXxb
	 Dvl/zgHi4m/Uo4d1lBFlBmCdU4On9Z/zyHixf87GqA+jnCJlLQjXjzcuma9RKBnzJB
	 nZj+KEJAWm3ffhwTNQE7lLrQnl2yk6OYgYfc139qQWde+bhQKx37A42HsbPZ+/39q/
	 a4UNaYv3aWBGQ==
Message-ID: <sashiko-outbox-255649@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] selftests/damon/damos_apply_interval: handle
 early access_memory exit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Enze Li" <lienze@kylinos.cn>, sj@kernel.org, shuah@kernel.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261208022729.135613-3-lienze@kylinos.cn>
References: <20261208022729.135613-1-lienze@kylinos.cn>
 <20261208022729.135613-3-lienze@kylinos.cn>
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
Date: Tue, 08 Dec 2026 02:39:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/damon: missing kdamonds.stop() on skip exit path in
  main()
- [Low] selftests/damon: early exit during sleep bypasses stats None
  skip in main()
--

commit 80977766af7029fa3e3bf29f10e4a8cbb70b5019
Author: Enze Li <lienze@kylinos.cn>

selftests/damon/damos_apply_interval: handle early access_memory exit

This commit skips the damos_apply_interval selftest instead of crashing
with AttributeError when any scheme's stats remain None after
access_memory exits.

> diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tool=
s/testing/selftests/damon/damos_apply_interval.py
> index 0ad110be0fb94..0c8b4b7f9b1ea 100755
> --- a/tools/testing/selftests/damon/damos_apply_interval.py
> +++ b/tools/testing/selftests/damon/damos_apply_interval.py
> @@ -49,6 +49,9 @@ def main():
>              print('stats update failed: %s' % err)
>              exit(1)
>      schemes =3D kdamonds.kdamonds[0].contexts[0].schemes
> +    if any(s.stats is None for s in schemes):
> +        print('scheme stats are not collected; skipping')
> +        exit(_damon_sysfs.ksft_skip)

[Severity: Low]
Should this skip path call kdamonds.stop() before exiting?

Until proc.poll() reaps access_memory, damon_va_target_valid() still sees
the zombie via get_pid_task(), so kdamond can still be sleeping in
kdamond_usleep() when main() exits.  If the next test writes nr_kdamonds
before teardown finishes, damon_sysfs_kdamonds_add_dirs() returns -EBUSY.

Calling kdamonds.stop() synchronously waits for kdamond via
__damon_stop() -> kthread_stop_put() and is a safe no-op if kdamond has
already exited.

>      nr_tried_stats =3D [s.stats.nr_tried for s in schemes]
>      if nr_tried_stats[0] =3D=3D 0 or nr_tried_stats[1] =3D=3D 0:
>          print('scheme(s) are not tried')

[Severity: Low]
Can an early access_memory exit during time.sleep(0.1) still bypass the
s.stats is None check and fail with exit(1)?

If access_memory is alive at the first proc.poll() and exits during the
100 ms sleep, it stays an unreaped zombie until the next iteration.
kdamond remains running and update_schemes_stats() populates s.stats with
nr_tried set to 0, since age=3D[2, 2**64 - 1] needs at least 200 ms.

On the next iteration proc.poll() exits the loop, s.stats is not None, and
the nr_tried =3D=3D 0 check fails the test instead of skipping.  Polling pr=
oc
after time.sleep(0.1) before update_schemes_stats(), or checking
proc.returncode !=3D 0, would catch early exits during the sleep as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208022729.1356=
13-1-lienze@kylinos.cn?part=3D2
