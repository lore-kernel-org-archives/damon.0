Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581454;
	b=RUfLFj+u19iMEJk0wwE/lFubM7F0RrpxWwvCXkzJfoY7ul8wj9JzNGAbnDFlSnQOgam9
	 MFdawXfxmdpvgUh+Jd1g03EYuqFOzjtQLSiGHVbroUYfPt0rWg7pr0Ogmq1/LPWEV+92I
	 lraB+DOUNyNQs/vqaiCPmcVgMbeE+dW6iSXXab2Yf+mSm18D9sozsVZ27ByQGk/noTF6l
	 v/cDShTwWg/6XIxiKF4CyCn1mKNY3rR4+LoYIIlJcjD2pwDtyVLaZl1JZV/F4p71Pjs3q
	 mxADO0WfuFnVs48qAereoPppWRtMvZ3d6M1SeDoecDLdptPAb1KxNCcolWQVk2Tx1QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581454;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ZuMujPpcGnfUNyB2bQDRQuZz89hJSKRRA77N15LQK9M=;
	b=ZekdHxjELJY0FqsPJJ1pu5dVw96ewLGvZOvCr5ynFf9LsiiobzFnfoUK/qOWejYEIHY9
	 G9m8XuA0g8Emkg+2KMzpHoA+cjpRtKILEl8q/aR9iLGU7z8KK4l6Mw68B+fwr+XPj4ls8
	 7V380B8vteGS7SkSd5RBtD2sSlypiyDI1zvacXXotrBQMBfWoQ5l1szxojGQnpY8rfI/E
	 1lo9MjBXxL6DIodCpQfcW40lgW5I0Ryd7gyFOd1C3ufK6fDdB89Mt6bBHVwYfem8VDNps
	 m5n47QXSzGHfa3Fevz0nhS4vhuuYmIXGs2ON0xY8bEbINF+U7zx8hW5FULlnaw6U0tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgjJ8pPb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0217606A321
	for <damon@lists.linux.dev>; Sun,  6 Dec 2026 18:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgjJ8pPb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E30F1F00A15;
	Sun,  6 Dec 2026 18:24:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796581454;
	bh=ZuMujPpcGnfUNyB2bQDRQuZz89hJSKRRA77N15LQK9M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hgjJ8pPbWGlDe+dKoM7p100YZDDKQWLjBOYHJG2w8dIA68gIVjkORUkIfdDfUPfOA
	 PGRwt5BVkoI/BlGcNImiebUO2dHx4M1bAVyYAwdlNIRG61lYxtpkEHxi7styObNtxC
	 9Xxc5+ENRu5DTW9lwmWd19R2T7MTObLLcHTJRvQL0IgS0/kCvnAF4o1tnBKmFBBy3Z
	 gReM0JnyYlhPBxQv1b3cf/BLSHSnBbrxdacf3hvS+zJeUOpjKjwYpUD5Jf2vFQq3DH
	 VyRLprhM+FB3ujhN7RSAFugyoK7Q39lCfUuCcTdSkNsd21iowZjU7y+UR3LD2VLIAp
	 LZ+435pemWtDg==
Message-ID: <sashiko-outbox-252700@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] mm/damon: fixup intervals auto-tune and selftests
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: damon@lists.linux.dev
In-Reply-To: <20261206181216.85373-1-sj@kernel.org>
References: <20261206181216.85373-1-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 18:24:14 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("selftests/damon/sysfs.sh: fix typos in test messages"): 1
  potential issue (1 Low)
- Patch 3 ("selftests/damon/access_memory: disable THP for deter..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206181216.8537=
3-1-sj@kernel.org
