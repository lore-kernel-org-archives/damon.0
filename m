Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584642;
	b=M1otF3EEzf6++f5ktBLgCjaupydjcxLpLk2Im2l4VF4NRxd4Xs4LbMg8aQKS1XE3WSek
	 0L6K16PUH4aEW0efxt5mP//5rfvCmFol6rl5k9OuQ/774DgSnkfkYJgRtqtekTAmP3gaY
	 qitnJP5v7KxJXO2ScNLEy8d01+SSSnSsKTZ55BkjatCBkI/5KKQKcCYpdZ8fvRKUeb+YB
	 70sjowVf7Cd6MeVDNF2mTFX9kfTYkiHUk0vFqxNMeNOZzLEJx4XvImsJ14hXKUCXmZptH
	 rhqfY7ToM9QaLR4T2PqY5Hza6TrxARp0Dup7fAEUu42IuFHGTPXqYGh32AdKDG+R5kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584642;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Nw3dvqIyqEl3J6yUkQr4bXHE592ym3LoKWoSUehwQX0=;
	b=OtBquIDQch5fJGHvg3YRIGhnF6NLQFO/4cJm7C0rzNar83RsAqucwvalmhPUb7YUyFIn
	 jB0rF++RZ3NvOFtdfwc5n4CQiWyEeftURBKw8wixAdDruCyZzVeWMzfNhsKVGuIrYqrGc
	 4n/tsduhzAMnB5X5s9xeAiN/xZv2O3w6BySfniae8TusDpqLXCjqhM7Jd9gtu7X0V2Gy6
	 hwUGq/W0jGh3x3/4srEQmz94IBZFvXUPLdpX3Da4RSAWAZjL/jh+7j2gJbOwN4X1MvU1l
	 ytvdRehXEzjdaDvxkb5+o49VQJoAh9dJE9C3EES7pHd/7eLN1jjJ47oC4VzrD20aKzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFG5024c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C9E606A31F;
	Sun,  6 Dec 2026 19:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFG5024c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBE5F1F0092B;
	Sun,  6 Dec 2026 19:17:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796584642;
	bh=Nw3dvqIyqEl3J6yUkQr4bXHE592ym3LoKWoSUehwQX0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kFG5024ceoak+lKipUuBRxGD60iPz6ZPG6lwfy9cyeLFTzpciULTrrLaOOjyUsB2Y
	 NoaBdSMh3co3eKZO1ojXk5Z7wvHKBqXyXYjaOBeHBIzuiZ8ExGcmZ8kxSrGdvkBSKN
	 mCSZ0xd4I5ewRopPJPLhQdv3UnhRPlggMXlfnufTsQnqzTHfpD3N/5SpiHeWozTKZs
	 c38XTBU6bj44v9l9N6OupSuM7LbVnFNFblWt1cEkZ7fK+hP0VoqPGfM7ZHcGTwZtTR
	 oHigR/upDE6+ZoorgaIHy0PGhyDqKNpoq3nuKx8QPQeLZmkX2tMoj7Kt5x55cPq+Ay
	 zHebAvom8Mzqw==
From: SJ Park <sj@kernel.org>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Aveline Noir <jm5905938@gmail.com>,
	Enze Li <lienze@kylinos.cn>,
	Lian Wang <lianux.mm@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	damon@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH 0/3] mm/damon: fixup intervals auto-tune and selftests
Date: Sun,  6 Dec 2026 11:17:09 -0800
Message-ID: <20261206191710.88397-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206181216.85373-1-sj@kernel.org>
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

On Sun,  6 Dec 2026 10:12:11 -0800 SJ Park <sj@kernel.org> wrote:

> Avoid unnecessary operation delays from intervals auto-tuning, via
> patch 1 from Aveline Noir.  Fixup selftest typos and make the tests more
> reliable by disabling THP on access pattern generator, via patches 2
> and 3 from Enze Li.

Andrew, please ignore this series.

Apparently I was rushing.  Patch 2 is from zhaozhengzhuo.  Sashiko also found
issues [1] in patches 2 and 3.  Sashiko's findings are quite trivial, but I
think it is better to be cleaned up.  Nothing really need to be rushed to my
understanding.  I will revise these patches, aiming for 7.6-rc1.

[1] https://lore.kernel.org/sashiko-outbox-252700@kernel.org


Thanks,
SJ

[...]
