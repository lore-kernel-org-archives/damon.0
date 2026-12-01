Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157914;
	b=aGzD9HfrDLDReFlCQSwA7EM0ffPhb6qAhzyjrVEEPIr9nmSXGpGWfyjbcfcLanqZBwUd
	 w8QRpxy3bABMONwIhJPnry93AFA+KSoZqNu6wg6GC6/d7SPhIrNVIfNYW84HJhAcjFeqA
	 daAgEUvhQDah56sG1yhDt/BoB0eCvSpRf9F7d3TLGPlxGzcm95VgXUmSoCz8cqmD3prCv
	 T9lhz+E+7jS517Ad9twtZMa3SoRRvtyV8wJInbpvUzA0KstErjMGJh8XxYJN/xdm76nSc
	 sZxX31vCFooFKxQvT1TI1n5j+Kp+jnMEx0L0JGk8yCQEmotV6WgSMHigXLb028JFK9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157914;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=raeOq+8cUu/Lbng2PhHzh/KQ9nJNU6+SqeY8RPDjkAE=;
	b=FUgy1M6bXSXxfRpfXi/+Yobmcgg7b0HIKXXqga2qAcqfQQ+LcdFU1B1ObWT4sht7Cpms
	 tRaKv8zzAT4nZW5AdbPB5WJtyRleBvlLYbR8nI0zLC3pHERtxM8WCp3n4auZUBlLXVjpD
	 46eFw8e1tMFIhsBN0VUAbJRSt8A9QuGxb5KksUfBrPnS9EC8QAKYcIynEGHm3G0Ttf5If
	 YwkxZDbNDpgyYvFDO8ku9gnc0R37rpDABmx2jxukietr9ECvzgBFAHQkMkec6WWA2cBga
	 iOIC21VsnWBdTuJBGG8TDzeaGoDdX23PqIQ961lWP0BzUhZfdX9YLU00ujKyM3vHx1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0Nc4+0v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9045E60A2608
	for <damon@lists.linux.dev>; Tue,  1 Dec 2026 20:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0Nc4+0v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 067661F0092A;
	Tue,  1 Dec 2026 20:45:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796157914;
	bh=raeOq+8cUu/Lbng2PhHzh/KQ9nJNU6+SqeY8RPDjkAE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l0Nc4+0vY80QVDhC3l5KwuB6GwANvgA5RNFYIYfA6xumsQUAE10+GgGwjunrzxi8j
	 IkX+hYQyYgzxe8Oi5QgLew8Nc185FK0TUd8LEygx2UK0Yp3LPbz9ukqXn7ZmbnKMSJ
	 g5l+59yxvKxX1jBfyK+Bu8bWlRmwOf/mhq7uozGTPtR6Ckkzd01zudpsvXECayoyhg
	 H6LnjyLB9tHkINIE+ucV9YnEeKedJfKIcz0DcvFDJsjNjh3hRQrfEAEQQL+6Slzmmk
	 jDy1RC5ykfHWi89le/sWe9nhisysPVZ8gxpdFRzIqLxGs2BkT74zZoNpGTPcV4T54d
	 bTF11lmQceSoA==
Message-ID: <sashiko-outbox-244239@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 00/19] mm/mglru: frequency guided promotion
 (MGLRU-FG) and flag cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kairui Song" <kasong@tencent.com>
Cc: damon@lists.linux.dev
In-Reply-To: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 20:45:13 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 19-patch series:

- Patches 1-13, 15, 16, 18, and 19: no issues found.
- Patch 14 ("mm/madvise: adapt for LRU refs based operations for..."): 1
  potential issue (1 Low)
- Patch 17 ("mm/mglru: make PG_workingset helpers work based on f..."):
  1 potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 14 and
17.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-mglru-fg-v=
7-0-5965a96d86d0@tencent.com
