Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988597;
	b=0/BlovJAOUW80Clogup/IDiXC8sbuX0MUg3L2WPHv8Ca71RUa+qdsM/vPiLwe6Uei7X2
	 ClQSqYZLpBXg1Q5WQa7cyi4nfkPAH9DoqVjZxj2A6im5A3AfFBTmb8+ANBMRmtzwz2bIF
	 U0w5mKQVXQP4WA17+i7uQ+5GBfJc4klBMJ0aoUyBXyIVjfK6A9vT89mci5NZKwq3cPT+3
	 PQXRn3bbbAYWfm+yZqod2zrbzBaT8Oo7J8lm8kRyKHZ+2ESZmYoIx36t6RpKSADZIPh9E
	 N7haOyzFL5vBd0ROeTzJ/vGPw3gEfcSF9G0zq4/IF9o8lhodZ4MsbBEu6u0RdxvUziA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988597;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ozMYr0mwXKbfEul113ltWP81tDY2qoFsUyczc9exE58=;
	b=0b5+512R2Kmt8xY6+OfqFo5Pb2BeRcC9BLpRdFyS9mWJIQiJcxyDu2ZxuEVnJ3poxdYf
	 uEZkKBx2OSryHH1ZVC3ukz/DGkrB/fxdOY727qpw+XoGyT570X6MktVbJ5tj1qcvFms3S
	 TD5vm+kOhA9scgD+wHhSef0UoqTNdQnqULa1Taws2Gxw0HeWYWsJVL4hTnKYuefGKPk+F
	 B3NVM06SmPd5Gc5YLeYzDWzLvzdQKwEao3tEboKKFNLChjbODg4hvtfCgpU9xgoJJGM3N
	 AYW7p+Ibi1pgIZOFvPh3Lp1Ce5q+W6lgjf5bWauNifsrMsdI77gwCV+iLjy0XZd5jlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nB64obGZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97421606A31A
	for <damon@lists.linux.dev>; Wed, 23 Dec 2026 01:16:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nB64obGZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 244711F000D9;
	Wed, 23 Dec 2026 01:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988597;
	bh=ozMYr0mwXKbfEul113ltWP81tDY2qoFsUyczc9exE58=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nB64obGZ/m4h/66hLFBBhr/qx6twetABPYEeHT3V4grQ/nFuqkVAPlU6TFe4Nbgzs
	 ++ElqOjsFqrpMltCB8BgLOtEMLyfOUW69ZAuijStUo1RRRgRqsQXzX/p7bJPOdm2a1
	 dba32Z6ujpbGaemx3aevk/QTmMeKUadpMT9xVGBI2BpPoBiMgdguDKw5/n+byuQo9B
	 xE4U+Kryhqoi8yECeTOPeAG9lKvLSVhn33+sT5GsxpOrG78J6Yecz4TCTcSn58BIpU
	 O2zNMbQ11wxVG5u45aiUdZxqiJAzpYjtTa6ErgrkHxfwjbo4nH9g5IJtqTdQY8syWo
	 C17f0E4ip2JEw==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2] mm/damon/core: apply non-addr/target core filters to node eligibility
Date: Tue, 22 Dec 2026 17:16:29 -0800
Message-ID: <20261223011630.30712-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223003406.99366-1-ravis.opensrc@gmail.com>
References: 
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

On Tue, 22 Dec 2026 16:34:06 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

[...]
> Thanks, SJ. I'll keep the eligibility patch focused, move the
> arithmetic and KUnit changes into separate patches, explain why
> eligibility skips those filters, and shorten the documentation.

Thank you for accepting my humblee suggestions, Ravi.  Looking forward to the
next version!


Thanks,
SJ

[...]
