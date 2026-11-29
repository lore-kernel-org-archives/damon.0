Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795917776;
	b=09VH/H2lLkXJRoBMMz3s/8LRTFdrkOuhuo268pW2iRsz3AA87Cz3Zpxd8PBl7886Y6NB
	 bRrKWAHWNTUa5szhNLBfyqvt/mAm7eCQHfJdfwgiSkpzpUlIeB0Cewun2m1NaXf4eJRLs
	 ni3JQUKrO887Bcd5noqriMabj+MxPC2ewXW+MzwXTBLbxY2hRgJ8GXr3PBdJWN79Ko09z
	 k/lf9q5p9AA6w4VhZHSDclhMK+GvhzL91MTCs2QvigcKmRC4SxFFc0xvamSE0HlWMh9BR
	 6maC9tty4kJcKlYsckzRUNlOmLvk747x3NVjoX/ZuO7h+oMV+kez0GqyRZIiE3qATSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795917776;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=K94W4SKz4an+958KCivHFbPmuUJJ/juOb88f0XxWMFI=;
	b=gAjO8Kze+iE3VAbcyhpaidOk7m1aeO7IKbuyjmnY9kVQ2z2czSRyF/u3dort35wzPix3
	 Y7Jin4m9eAh0GDIAabEqhWl/44Ful1nmSXHE+VhTSy1OGEXT49mU+ykNIH09NgEzd8wqL
	 XX0aIOGyTgtVPaWTzB9vhRTt1VMb0DPNNNeLzL0VqaGhhm7cZoWvmTgfKpnbOnG/puGWf
	 G2btRQOTeyw8dWe0V1E7t6mf7l8ZYUP7tnZ9uj80nd3HQ3UJdfHLslHtq8vZsgQgAEzW/
	 vpk3vbNI0kyGLes4Iye/eqCWUDfKRAUtFHgenZXIjFfe2o6IM2B/c3iaaaYX6F8eLZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2O+KV6x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E64C606A31C
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 02:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2O+KV6x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C34E1F00896;
	Sun, 29 Nov 2026 02:02:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795917776;
	bh=K94W4SKz4an+958KCivHFbPmuUJJ/juOb88f0XxWMFI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g2O+KV6x+pLrVfuJD/uJYpEWHqr8sgRggVFey7zRRF+xEY+RjUQSkhHs5e7ustFbG
	 tYrj67xGmrXxNX9DHc/FKko1tKBC60T4Rvk2e6owqHr0XzupT7hq1r2vMEzhtiNIdF
	 wUH5AdhQtBysw8jk6LwGDi5KAdGRS0ifxoYCRf0V+zL+3a6zKhd09kGzkyK7IhMKrL
	 QkNCbMnQ19WqUOxovqawtHPHb9eUNndfRgO3LpdO/EzOP4vT7f6OsPkbACXAzjVNmf
	 tOlGm2J40ykIcPtFibDcwaO6K2lx8CFT9vkeRnUG4fi2BEsfV3+w7MPzagZ+OLwhdS
	 Wj6O/HaUNY0vw==
Message-ID: <sashiko-outbox-239255@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selftests/damon/sysfs_memcg_path_leak: use common
 check_dependencies()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Enze Li" <enze.li@linux.dev>
Cc: damon@lists.linux.dev
In-Reply-To: <20261129020003.45921-1-enze.li@linux.dev>
References: <20261129020003.45921-1-enze.li@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 02:02:55 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

> From: Enze Li <lienze@kylinos.cn>
>=20
> The sysfs_memcg_path_leak test is the only DAMON selftest shell script
> that does not source _common.sh.  Instead it open-codes the root
> permission check that check_dependencies() already provides.
>=20
> Source _common.sh and call check_dependencies() to drop the duplicate.
>=20
> Signed-off-by: Enze Li <lienze@kylinos.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129020003.4592=
1-1-enze.li@linux.dev?part=3D1
