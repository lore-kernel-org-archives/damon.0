Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795905450;
	b=QGVj6uiFH5TXyLIDweHJpS2Ar+a6rBKc+9XqlOIWGmJAEfnUZqrYVwSa95imrI7zIbul
	 /sDjigtkDJ2UyxavIVlu+Q2lJesD+e5sbksbBSRWliWFI8Sh1qdpFUZaTtG5s2ctFo/v7
	 ddEo6BwWUaUsDOkaVsgMYDgvkdV/isRezeGOdyx1Xf8ZFZh7iDuZDhfcV1ZEW75JBgqby
	 ZpxfxqISPmmY2voG5UaDmpeOZN2NjP1tblaZXWcKqUczkICJkjMpz+KxGKELKVbeOr8G5
	 HodLjMWRe/prIUE2ZsIk8Enbmjy+Zm2rJiyyeyatEP3KJoIupxpr6yxH2YT8yFsw6cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795905450;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=joaHaYH1fHLOh47ARxCx1vyaFr2fkbrlN/dc5C0OMmE=;
	b=VkbFoiWhKx1qQ+vBlS6cCMMj2To6BDvndS9wBQYdDfKmg6e2dHBMPKjOfFxEq+bzZV1f
	 kqegHwhBnTkDHInb89Yfs3/cF5q70yO0xHKs0YWDbTg/CSkmFszAbM8DOIVTXblz4wyWo
	 oMBaBek9tLCf571eYJ7//Z4LeEMKf7VnJtEcOYu8DZ1sDW8D5giLETI42QZPgSWduegkf
	 B5iNn2hBligCAiorPTbYwM3lrG/8NloMi+GMZ0c9tzeH3T6bdf/HYykHCkp1eu1Eg9q+s
	 x0125e+Y+XTYMOQZAPtti3ajMo/ihB8rQALJtYe+e24WqM860xbQ9wt7FmgzQlygGLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mu5eW62U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9DB606A31C
	for <damon@lists.linux.dev>; Sat, 28 Nov 2026 22:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mu5eW62U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 348631F000C1;
	Sat, 28 Nov 2026 22:37:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795905450;
	bh=joaHaYH1fHLOh47ARxCx1vyaFr2fkbrlN/dc5C0OMmE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mu5eW62Us6+6nkfKBqO4GvYPqY7zV3gQkLYbreZ0Yy+WxjLx1Hc1Mbs8bsb5O+xCR
	 0ogLgFcWODI/BP9T9PTM8DHxB4Yn58eRZVZIDnfXHai6ispdwls+rNVsVlLAwCVNC2
	 BEiVaJywTGZ7xreYjldPBBYFhZFHW/fV+rESraEcjLW0XmvKppBi2w25gkNrVHqSMa
	 q9Q7SpDiA6dz2EE4/gPRTEG4ofJuWoPDYRTF9+IfvSNvLUXaS9YWF0VK3o7c5smieG
	 YPydDb0ivhVUs0TpgzJdoEK6A0iVUkMxzM5FtNPCeSbkMXkoJ+eAKaWT2qy1xH1yNB
	 PxMMfdniioRfg==
Message-ID: <sashiko-outbox-239110@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 0/4] mm/damon/sysfs: refactor state input
 matching
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: damon@lists.linux.dev
In-Reply-To: <20261128222959.585723-1-sj@kernel.org>
References: <20261128222959.585723-1-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 22:37:29 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128222959.5857=
23-1-sj@kernel.org
