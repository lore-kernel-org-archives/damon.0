Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064692;
	b=kjBNYb29Nom7xAI2pW5J3tmcoX+E7p0Jmk4G1yoWInvegRwDnrOb/1NTZh5cK9BbCGER
	 i2m2AQ+y9blhGIaEbFPvUBatgoxbvC5Qa76jR6cWnAxq5xc1JKiIDCbwhcr/XGa4lLQy/
	 4c5oMmcH5TfPh6sY9cQ0zF+/5x8l+V2+s9/U6h2O2NjjMM+W6Q4XMYOmzEwbA7EFKivLt
	 k57eZsk76kTvr2R5Cw7SA1F0/GD8cxvQ4rg1RKSAFs4s9BQLxdPhG8IAvE5aeDSY+nRZt
	 OEep0aAeofI/SK39KCX/2X7XER5+VJK5SmT0+4qDwUy0efIshRuRTPDQHkkU1Vz2Qpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064692;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gCQtkix8skIbBDxWUtGsGKTgZ4SQRqxCt7v45i+AcmE=;
	b=HLqqNFE3SM0XgNrcZDQf/ZFsIz6YltOcB0Crn/sdZC6McfkTOeEFBwnK4Ys1rm90Rso+
	 Y15oB0odLqZokyf6yxucBpWOYKCAb3QDV90CCRWvmO9d2IZmdPlXedWpkOZzUzXf7XSGY
	 AQr7EKMDjqLWoqteKXcBcgiLkC+I/KBGTGaC+0Td+/TWuOHjIbkSEvJR7O1e/milHaCux
	 c+GfEyrRBXwiKKfmhBdduAFBLyhL1i+tr0K4VF4qEY8oaWptX3t0pKscWRr/yedrHv2FI
	 SH+wmQe6g96utRy6K0FDXIuPHDOlRjoJLkLb9iWWjteLDkIpjlYWcli058OclhsPFPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oHscZZM/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA338606A31A
	for <damon@lists.linux.dev>; Sat, 12 Dec 2026 08:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oHscZZM/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3745B1F00936;
	Sat, 12 Dec 2026 08:38:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797064692;
	bh=gCQtkix8skIbBDxWUtGsGKTgZ4SQRqxCt7v45i+AcmE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oHscZZM/rYgJK1LSl2Z59vQXZ7CCOeQg2gu5Htxw5iAXDYIEr2kabphR+UaQCYMpP
	 d2SP1GFsLV0j1OlOP99cjV5vaXrIXg/oIDHZvGtMO8mY0HjVfY7wDygp/wFv23aswL
	 AbfB6caZUjvfjL8Mq28LbE2jSb4llrrOFEEAe02bsYyUXKsVwTWUOtOrQSOMlO8Ekw
	 Snm3S7fb7Ke8RhZUkiREQsL9MCtGVS+RZpD6uLW5te8Byn2xsM2Eatt59FBuCplgeF
	 vJ5jNPDO1kMLDUOKdgrQiwf77zv9kZNv4DbxV1EEkplFCJB/EFCXyabQ/mh0Umimkg
	 bsUUN9Xmo6y+w==
Message-ID: <sashiko-outbox-265229@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] selftests/damon/_damon_sysfs: support 32-bit
 systems for size range
Reply-To: sashiko-reviews@lists.linux.dev
To: "Enze Li" <lienze@kylinos.cn>, sj@kernel.org, shuah@kernel.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261212083126.596414-2-lienze@kylinos.cn>
References: <20261212083126.596414-1-lienze@kylinos.cn>
 <20261212083126.596414-2-lienze@kylinos.cn>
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
Date: Sat, 12 Dec 2026 08:38:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/damon: missing Fixes tag for 32-bit size range fix
--

commit 20c3fbba2e697e781a3e0f282d36b1af9db9c193
Author: Enze Li <lienze@kylinos.cn>

> selftests/damon/_damon_sysfs: support 32-bit systems for size range
>
> The default maximum size of the DAMOS access pattern is 2**64 - 1.
> DAMON sysfs stores the value in an unsigned long, so kstrtoul() rejects
> it with -ERANGE on 32-bit systems and a default Damos() cannot start a
> kdamond.
>
> Set the default to 2**native_bit_width - 1 instead.  This keeps the old
> behavior on 64-bit systems and lets the tests run on 32-bit systems.
>
> Signed-off-by: Enze Li <lienze@kylinos.cn>

[Severity: Low]
This fixes a bug where DamosAccessPattern.__init__() defaults self.size
to [0, 2**64 - 1] on 32-bit systems.  Should this include:

  Fixes: 306abb63a8ca ("selftests/damon: implement a python module for test=
-purpose DAMON sysfs controls")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212083126.5964=
14-1-lienze@kylinos.cn?part=3D1
