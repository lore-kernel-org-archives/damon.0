Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827298;
	b=zRfeNCZaD+wBTY0oY8VMNHNvaEKdm47DTJCVZmHGj0GmcbpOVCRCJgDRXayjCwt+NMZw
	 40lEJ0tYmRfgLuKFoVUn0bOPqAhdc4cO5/XF6JfLbAh628dfjnf+/Hvqevgnh4VFgwY/l
	 yPszzORzKSCRW0295kSzQBz5C3QayBvzJaPemXw/dnpuFTqVHAaO5NRRZGFTWktCJP51s
	 nlxG3kAp1W3g3viRH9bpq2kGUQITzYuXhJrvSkCDNUsBpQD87PiWkE++TGk0PL9WoOrOS
	 yGcIq0PBhTZia1ZODQbMqZypcHFPcw4DP1o/TYQDv5WQ439NirXVnuxXp1OKUjD5Z5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827298;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=U2NQA3sS4KxzCReSZFBn8pYfO4voib0cD9Ql5BpSJhA=;
	b=MqXlx9yMnHfUv1LrkM2Rct3EtZFlLmSb+mK3U5J+T3MFu1liod+jPY7MiKGdl4CFJ44v
	 X14LvHFJJ35LatA/0BD+oGX2U/UAjy5WPYAnQYx5DhXQuWQEgE6i6yemAjxlUI7U7bxeM
	 VPZeIhsM6abXGVPZJVAue9X3n6Oc78WF4uxvlBI9ddts+iCz5LQbqxHzRwVSJHEKPzNxM
	 LA6I/r551SnyABJtebcBljnuUUZRI00T0R4rrw8/vhoPw01Py1TDScJalK7MJmVuMAAb3
	 ekK+MhGjr8LVUFEdPBsZ1TrT2g0cOY0iyVOHfkrGsmDByZItGy6oMB+DSBg03XJ/cYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jbtzMNxQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B2E606A68F
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 14:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jbtzMNxQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D8BB1F00A04;
	Wed,  9 Dec 2026 14:41:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827298;
	bh=U2NQA3sS4KxzCReSZFBn8pYfO4voib0cD9Ql5BpSJhA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jbtzMNxQyjF9idsBY14kZZQUWNK6tH7Ut31m0mezSkBfdo7L7n4aafNrosYC0kIYd
	 do7fChvDywJ6u5yKQCQtU9iEg0MnE0IElpBdxpn1Pfp3C57DA6ZFYbLoDAnbO7SRss
	 kVMN3FlJn6SddFhJBoGg+43fRl5efWNjXAoK+i12iaGX7vCdBGKvaOm6TEyMZNM6gZ
	 TZQRn9Dnv7aeaa4Kqva7tApUV/Cxj2e3NbbS5aAY8pSUmpYTMwf5b0R/mk8G+D0eFi
	 q5Vv0YghD17uHr2uRkC0WqAmo66GCnC6YTY7rR1aJxQ26Bz+DlVM+eALyvS3yCJm+B
	 nnVuIpMM+SAqw==
Message-ID: <sashiko-outbox-258948@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/damon/core: fix typo and grammar in
 damos_apply_target() comment
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guilherme Pinto Barros" <bxrrosbusiness@gmail.com>
Cc: damon@lists.linux.dev
In-Reply-To: <20261209-damon-typos-v1-1-af6579947c78@gmail.com>
References: <20261209-damon-typos-v1-1-af6579947c78@gmail.com>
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
Date: Wed, 09 Dec 2026 14:41:38 +0000

> The comment in damos_apply_target() that follows the
> damon_do_apply_schemes() call misspells the function name as
> "damon_do_apply_scheems()". Fix the spelling.
>=20
> The same comment also reads "and not violating", which does not match
> the preceding "doesn't lose". Reword it to "and doesn't violate".
>=20
> No functional change.
>=20
> Signed-off-by: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-damon-typo=
s-v1-1-af6579947c78@gmail.com?part=3D1
