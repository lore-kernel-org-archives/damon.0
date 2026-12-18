Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598403;
	b=mHvHNJuT7xnYyZ47KCKE7r5GLoZgbZblGnIZ9TS7ZhyVjLUSQfbiJWq8BzAwue9AnSM9
	 filAANNAzVPH0aDqLax6og+KkVg0691trxVoBBAkcNpRSUS27o7YeFn0mX7LdKcoCeFHY
	 /cWvM5DlGInUXe6yT9N9pCt1hkvMt6aOGqShuJkKjnVTaxuAcKOlBPZd8XbAKL1tuUOk4
	 UCGg07F/bpkrgkqDvGudh5Ucw78mri5X1gNPi++M6zhKaCLMWGfk1q/JMWegYiN7mX71w
	 FoNXH79P5q4p2eo7FT9CI2NtKolVmFZnFMFeDr7kJOKAzAFnSywq9c/UU8rBmqKGvYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598403;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ryWlpdTNfJSRtxPqlS4SYjeV43VatPtOj590QH0tKNo=;
	b=PatnNiroh+mQxXEba9x8GoNRMNd0T3oppBS+6eZUVgACt6gdYudjDPtYwZIWART/fT6y
	 QOSx8nfNC/XpscIaQZCkBkFIDh6fEGEY/IpdDWBRoYGlBJRDda4fof03dLo6epu0DOmrs
	 ozSBNh4+dazwhec8NA+ocm4xczVs3nV0gFpmjlduwDMuhe7BxPUgfLWHWVomIbjoNyL/O
	 zXOlgX7h1a0SYxMnqo8OMv18HvBCvgIethEPA5KvbVGsRTV4OdIUMCdZgHgTtTO5NxLmd
	 9HmLR9tZkc8nZpyut47uGOg0y+oJiqUgt43qvxq7yt2nARl2hejUIPGDcnsBscBeQSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GcHY44so;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E0DE606A6BE;
	Fri, 18 Dec 2026 12:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GcHY44so
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5283E1F000DA;
	Fri, 18 Dec 2026 12:53:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598403;
	bh=ryWlpdTNfJSRtxPqlS4SYjeV43VatPtOj590QH0tKNo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GcHY44soT2N710iLoC0+93I6BMmrv9ZlXr6SnEUSc26Ab/ycCH6y7dPGQALCcEqfO
	 XIUMN8uxnQ3lXqeutbtY+A2tCp79k5m49f9cO4MVjMHT94VWhyLte0qbt7OJvNLprf
	 Itrd3Jmnd4BeR04ZJpzGAyfXFuwzBGcPlR94iGahzfGwe1Lb2a/Inra5xrStw7DxwW
	 BwFOK3XKKTxA3E8qPCjAXiv3xco73O4G4v2acYhFRLvPVv4ypeFyGWtlyZFGbdyh9r
	 qXggjkev4SNgG8VN6rnI9gpbRFruwOKe5DH4grLlK3kALJ74IEWF4znVcZGGGSfQsa
	 g11X09wVR6Tkg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH 6.18.y] mm/damon/core: do not update stat for core filter rejecting region
Date: Fri, 18 Dec 2026 07:52:38 -0500
Message-ID: <2026-12-17-1-daily-reply-0020@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216150457.96628-1-sj@kernel.org>
References: <20261216150457.96628-1-sj@kernel.org>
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

> [PATCH 6.18.y] mm/damon/core: do not update stat for core filter rejecting region

Queued for 6.18, thanks. I added the upstream commit line; the mail only
carries the cherry-pick line.

-- 
Thanks,
Sasha
