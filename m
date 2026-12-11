Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996605;
	b=vdjwjqy/vYg1OaE7ukhRHHqK3mZIbKP88a3QJyCX6LByncY7/rKh/CiUHwv7laHvneut
	 vo562Gd71tElUUJlnhRqaI0qp9Yny6kZTyyYsKFqZrO2OOvbhU4b84xjqECceTtRTOx5T
	 1pWgAQEMfXEVewbU1sTy5oZkU3snr8YhKOcEErL72ANkeLuOpp0g9KaopnGUfZaOi0tGh
	 +zdUzJZG8fHTgHcgNnZ5U02p3ap9EPBcE2aq0cT7INo1k3xZE/1NSLK2H5Sxbt6A3gQLP
	 1binQczzCuwQHccYXuhkwaYDJV1/23jGmhBElrl+R05BzKRFL4TyKeTUjknnP26dN3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996605;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1yAuRE/gGqKV9hSJU5Bo+fAeUHt6t905DAgoTdkfQ1c=;
	b=uHJL6wGJWz0ajrB1yyd+q9hDxpTzAsUW0RS/w/XQtmPTto4iQRo6g0i5CVi4/LMS1Z7A
	 Kirp74lnU7zaO3Lf53atsbNgwyVXLu7FyCo6EHKQIs1dgcYuNkGChTDFPi3uB7FDaHz0M
	 hvy0mmDc1YOXcIw1YPzAmymZ8zxklXZAOrriWXL7krT+PnahBbGVLqY9gh6FyEny9z2QX
	 U2c9kqfAlv1B9DGcWdcfRD6u3K+sFbKM1LiUr/lL9OZlziqp0Jf/4P2I/deWHkin/kqfk
	 JgZauhuHkDKgsELOD6k2+sq5LjTtA+BSxh1wqRK9MU8g9J938KWriMi+Zf57le8yW2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZZG7Lg4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFFB9606A680
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 13:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZZG7Lg4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F3801F0092B;
	Fri, 11 Dec 2026 13:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996605;
	bh=1yAuRE/gGqKV9hSJU5Bo+fAeUHt6t905DAgoTdkfQ1c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZZZG7Lg4iUL1Z8Gp2/2XFIHo+TaUNqoJGE05oaPORQfsln2s/HMBWFB0pgacAoG3U
	 bJVa70lL/7RtuNmtKiOjm9Yz+pquTXLoxH2WnGfsG8JosVcIHoLR5nv3BwTm0xm5Ai
	 WbXXqYooKwOv4++vXhlwd6NDqdwYtMjaJfDtoWggDhwhbKTFgOqDRcqfN6G5Usei5A
	 l7bpqX14bsK0TazfiRLsulqKnggQ6kQ7TO9t4pB95SQUwG7biKpDfznWb0QRlKCtds
	 i4nrMlTcKUaD9bds+mZWxNW2pQK/b/7r5Jleosfc52FVWTxyKqS8vT+rRtquGFgIRD
	 oe4nK1Xz6SZuQ==
Message-ID: <sashiko-outbox-263546@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/damon/core: add kernel-doc for
 damon_set_target_pid()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Enze Li" <lienze@kylinos.cn>
Cc: damon@lists.linux.dev
In-Reply-To: <20261211133750.62094-1-lienze@kylinos.cn>
References: <20261211133750.62094-1-lienze@kylinos.cn>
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
Date: Fri, 11 Dec 2026 13:43:25 +0000

> damon_set_target_pid() has only a one-line comment that does not
> describe its parameters, its return value, or the ownership of the
> struct pid reference it takes.
>=20
> Convert the comment to kernel-doc and document those.
>=20
> Signed-off-by: Enze Li <lienze@kylinos.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211133750.6209=
4-1-lienze@kylinos.cn?part=3D1
