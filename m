Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434266;
	b=PBcBr7+CgFYCgtozPUw/BxuYRC4ArXoArTJ7hRA/MEA5ZOzpkmehCPIjr0LCuC8g6pTe
	 Rxc4fgVjRlRE/nZ1ZUQRTHwm+/d/ZkrIyXRMi7RsxxjiWA6yvPGOl9RRHpCQxwmocLyNp
	 5+7jZ2Tm0GZ2vpHZ5MOkkuPsyITDaIoyHrI7ju2T/t1/dYhPC4fdb8QJI1uGhbkopO4hF
	 Xum1Z/GDqFZqpIYH9YWaKEDXHdD0PiU/Tpg4Itkzuf7bHonS7EsZPNl3xGIhuxW0OTtdC
	 DH76sZztExOBsBz7Wjoe0jVvbIWZLIuPgQMRu+AGm0fJk4lPGZ8KhZmT702i/mU0h8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434266;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YE7yfDD1ywz/ohPRCOd0w+77r3GSlxAi+LCQ14uM0H4=;
	b=qmXnrYZoMHczzIQrNoOTJku57LrDuyPYMw001thSzMgpNm32bg/XK2gexiQrx41i7B1T
	 Ot2reR78IawanKyCPBwae1C2+wgB8/ie98f26+thE5QbPo60v9VWpaP29ypRy8E0xznb/
	 8lRpFTHD9wHzk4tLCOVVk+dnQ8MuwwQha5kHJslWM246MuSJ/jVL6uQQ7NOwgO5EGSd81
	 E8U1QZLoZt/J8KFc3lm2TPhUnTU8EODoQX2amx0RpuQyGnivkzJzMLmo+POAC0eJ0Zbq7
	 7jNrgLtoNsFvvpVtVHiSfKTUIUxoTi9OJMwJLOFKHpu3W51MIyOltygP6ws95XYB7aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eii4CzWo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5424D606A322
	for <damon@lists.linux.dev>; Sat,  5 Dec 2026 01:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eii4CzWo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 227AC1F00A06;
	Sat,  5 Dec 2026 01:31:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796434266;
	bh=YE7yfDD1ywz/ohPRCOd0w+77r3GSlxAi+LCQ14uM0H4=;
	h=From:To:Cc:Subject:Date;
	b=Eii4CzWo9rBIWG7nQ3fgkw21tNUOA3cyfnCnuXtHJYIOzuG7l+zuNZIANHkLgFgli
	 AX21DwdMENko7W+X177LH6lQav2khYSV46+opTP2hy28vUcztYB510pmk5WyzWB4mL
	 wqHTLde4fFhRk1VZeLGCTj4AJW2Lx0SeukofexDugKK7Aikt4seoRlmDzX+OgiV469
	 pWzKJ8qTZPI96k56zN0aPEbRpIVJlTYaMmCU6vcdVWHhrie+4MnbI0BkysJNXdi+Hw
	 30sKYeJb52zRxLLFnRU9FOqbbvR5a119Q0dKzmX+KdPDM9tpm1zXmwcGc+RQou3lO0
	 aX+Ph7YhG8xFg==
From: SJ Park <sj@kernel.org>
To: damon@lists.linux.dev
Cc: SJ Park <sj@kernel.org>,
	linux-mm@kvack.org
Subject: DAMON patches cutoff for 7.5-rc1
Date: Fri,  4 Dec 2026 17:30:58 -0800
Message-ID: <20261205013059.95733-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hello community,


We will have 7.4-rc6 this Sunday.  To help smooth works on 7.5-rc1 pull
requests, I will pause mm.git merge request purpose patches reposting for
unurgent changes, from the Sunday afternoon to 7.5-rc1 release.  That for
urgent fixes will not be paused.

No action from patch submitters is needed.  I will keep reviewing all patches.
If the patch looks good enough to be eventually be landed on the mainline, I
will keep adding those into damon/next tree.  So, please keep posting any
unurgent patch at any time.


Thanks,
SJ
