Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517049;
	b=j5pqJ3sdk9UJLay7G4zncTjuf0DRP0GcHg0Pja0BQDHSLKOMZZYWMzkwgW8XsTCxoHUX
	 6hIJ09dSmCvek1r95WHLEjMqbk0LAFa08AbeMs8LclloaJNBhifCNSqRpsZFt/Q9H8Gj5
	 EBJ8/eFH5SHg47u2a0PfRQuHHrNQrfLPRswTJYfSrqj+xpqVA3zsHD4i/3GVQUlATUsPk
	 2C6HKmeKhCR22D5DYDGpK5cTsOUZRLFUUgfcq8sXLMOojEUIHOtTjFR1MYINhnMXM9QZN
	 J4ehaa1zWpoYZ+tMMDR2u1/D3borK1xVjOKUM/fopbFW9R9yyH1FQfUi3RHrfeO+sqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517049;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=f90T8L5Y7pBAzrbLe3zCcE2EP8WTzvxoGRCAJ0T4rR0=;
	b=yeS/g07dnh8xRXNkD/BGFXUo/9nt0mbx6xRYk1CPMW1WX8dBuwxYsu1//zXEW4HOo9LO
	 QRtAzLbUX9MEB3zky16jfuTv3/1EIYA8ioLseI7yK3kvs5lPcRbjfDkqqon6iFgv2a1GG
	 KwQ4xgfaFB4QUuBVk+OaPlKr5bQuvWfdV3JtCDf1AU2y5ucZ9FybtCbL1gwv1X48kONx1
	 Uu/u7pV8r68rt5pLIYKpKSoDsG47e7d0MGXtJJDEcMJDkRW1RfpyGhWTCVouYGcUgSEf7
	 0HRa8KeYxTLB+n7BYcP5/8D4i4JfvcFFUlvq7ZG107Cc/Ptdx1tvGzVQ3RznKqxFXSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlzIiMN+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B92606A31D;
	Thu, 17 Dec 2026 14:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlzIiMN+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E12631F00936;
	Thu, 17 Dec 2026 14:17:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517048;
	bh=f90T8L5Y7pBAzrbLe3zCcE2EP8WTzvxoGRCAJ0T4rR0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jlzIiMN+XKzbMMj40WHYvlTd1P2FVOih+FGmJMmj+DViay7AtwOAn7yuZPI/b8XAx
	 sp0p3WXlMMgkbR04wq9zYm8jAWnszOQcajBowZZbx/PJybrhsiIKMSfia018ZyEkBI
	 wpfEfcDI95arTpteKtSoc2gu027J+OKiexL/ORuzoqwI4ZQQLUuDFdrCZYwyQ4104q
	 IhEoEuoNH4Mesw7cUC5GK59fnAbitMjAinu1clZR9HRyLNnfHgQMoDGjgFlORlO+pl
	 WsvbrotI1is5w/qcPgDHg4PJUAjqkS5EI+u8qMtBq6OR0C0qcMyKMOhC4K0AFryYAy
	 Gi7KBPuoYi5nw==
From: SJ Park <sj@kernel.org>
To: cecwxf@gmail.com
Cc: SJ Park <sj@kernel.org>,
	jm5905938@gmail.com,
	shuah@kernel.org,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v2] selftests/damon/damos_quota_goal: warn about untested scores
Date: Thu, 17 Dec 2026 06:17:20 -0800
Message-ID: <20261217141720.163815-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CALp19veX7GG0mgHnGQfK6La32zxf9qQo_JwL2xkoN6h3a-a-Cw@mail.gmail.com>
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

Hi saiph.wang,

On Thu, 17 Dec 2026 01:39:50 -0800 cecwxf@gmail.com wrote:

> Hi Aveline,
> 
> Thanks for the reminder. I'll make sure to leave more time
> for review before posting future revisions.

Also, don't forget to address comments first, give the time for more comments,
and finally post a new revision.

Also, please don't top-post [1].

[1] https://subspace.kernel.org/etiquette.html#do-not-top-post-when-replying


Thanks,
SJ

[...]
