Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576102;
	b=4VuazcpVL/ll9EKTg3Ap8/ZUuA76+bMrA8QMkOdCYiKBtixPgHIwXrj/x7ObVaBMIM3T
	 Air9IUaAd8BGxwBwIfJ20+9W6uGlBcR7HsqNYLkkDm94hWRT1tAwAMV2CkgHTb0RESi05
	 FSn6TCe67/jMo9Gki9PaKJncd/NLRBfMEPXLf4eGij/BGlDwLpYMbjWZ92f4NQnUiAq7r
	 jPXP4hedgWAU0XDHWy37jOUdIdJJakgiXCEjB4uCjjL3pJGIxneZPs0FDBSAx3m9I75KZ
	 dQfAOFifoiPLKYXPtXAUK3dDPbkdeZRFqlrJUBCLevfhg2cIil22Dbv0cdzvAc0Q7Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J4kCS6PUTKT6xfEYQcSCMjuaLif506B6d+IyEDf1b44=;
	b=DWwhaT1b7Dgi5Twg50WqZOv3Pkr3MtYCrdvRG78cYqojXHBDzq3f2slG2RwCEwBYcvde
	 Qhmq2xf4JbLghh9VVszovRrJ8Ogs2itFYZigoqO/ZJprXZ8+g7TzqymiXuecxwMqHdffQ
	 C4Y+BtFrRBGm5TqxmuMZypEbEbfandmbJJoboegsbbeEkrMaPKn0mh5eMQ89xLT1jmR2M
	 YjxDK7aPuqTATGKUT6PKgaXodLcFNYiZR6XaCjU+2XjRT95Ut6bgQt3vuraar9zig9/hH
	 RxBJn2YEmWFLA7XwbMLhwewfaFJ5w3TbEBv3c3BREcx1S0fTopp5Vv2S1EikK2wKSEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YlemDi93;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB9C606A32D
	for <damon@lists.linux.dev>; Fri, 18 Dec 2026 06:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBB9C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YlemDi93
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b72a042330so4838497b3.1
        for <damon@lists.linux.dev>; Thu, 17 Dec 2026 22:41:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576101; x=1798180901; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J4kCS6PUTKT6xfEYQcSCMjuaLif506B6d+IyEDf1b44=;
        b=YlemDi9319Yd64nwrKYaqBULMIAEn4y510NeYci6l05Mu0Y92T1EWTrDVF8t0cBO9c
         KniUacXem1k16z3VFvGXnERdocTYziH9yNURr/HlOKIVcTmsKpQa1izzvCmEX4nVvr4x
         Ahd0ySsDLXfZg2Tpy4SwZJdmsDivmHUve+CUVgrc6LuVzqezd4lyXZmtRLb30I0pkdRn
         Wxi/YWyhcKyuuIheVQXxQIsUePQa/JcRDsU/7zF+rrovfAQ7Mu6Fq3lca+H4EA0bG4uB
         uzdIwNGjvXDJRiPgbMKn05gZGkhlWkfLZ8xStWBVkM5alJmxMsHmSb2+3S0L/PEVvnV9
         iq5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576101; x=1798180901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J4kCS6PUTKT6xfEYQcSCMjuaLif506B6d+IyEDf1b44=;
        b=KlNFLQhPobcLiXDBuEXe4g6xi9p2b/pXmzqGiINLwOaIM+CLSks9JruUbOTKlfGT/N
         j0nsnou3GGitN58reUCr8IHZknDNveIK/pRFjfbFcYDx4sRGlVN3JuNV6QksKJAhjrQJ
         qK8M+byVWxSzdZf2sNBI1m8WA6tTsp1FYeePDXW9g/0TA5vBMeZp0AvZRckd8HZK47jK
         TMJNpqgesTR8Q2hmASB9SYtqpQY0Un6wFjFB5NcE+/dtcqIzuXOseRB70r4xoZs+SD0s
         fHZeQYm+k9dyP5koXfYb5UqJKyIMsY32MGfAh+4ZBZLZ4WVr8aWBwZAY7iENwMud+cMl
         j4dA==
X-Forwarded-Encrypted: i=1; AL+hErF0v2eSC63keOpOMz7gIpIsEuV9/lxc+eapA9RMXu9eDKUjg7qT9Evbp3Xa2qEW6AAwWfbNhQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uG0EgwMs0vGq5V9a3iqqJ1V27qLU3VD+3AMCDuGqLk2qeJmY5X6
	hy6+jJzZpMn5R4V2qGRDH/5ix82gZF67pqfhKlmqUcslEI0Zbs42NPDK4V+MOErcqw==
X-Gm-Gg: AZFdTZesWo/ayEorhmlAior1jnD7GDvHN5PiV9olPaR74nRXgDhO5AYxuY19Uzomv5c
	0agHbIDZSFdCw9OGSPIxdqEupnru6xIFMLywDtT7CA3gGWEVKRHgySb9DYqEFOMzg9+WagSovlA
	VWunxkI7Qp4Yg0PRQ0lUdve6/kB5+L8rRh7E+X5LUGs1rtQ3ry1oGQ+iauU4VgvOi0LBy2B53m4
	mPcEQqvNkVfiJg4bCHDtD1EIVgy6LbLhYTmNdcjGJHnQeK0miKOQrTDr/abcwzQVK8UB4WH32+N
	XBmhui46GTnJjxZJYp50cLoTyOQwOMIcyJlgXMeA4BrQFAcwH1PRw9h+jahNFSEbzPdWlss7LlS
	YLZCBzF7NgBzOYBkw1x1K1Zi6Y1n0UrE4GvIwvfGSEoAGLjAT9dVc+W2txeMK/dKwG5okUpXqsx
	wfgmJYMeAiMffLIpVNaxGRsqhbJ+WlxiPKOm/a/yBLAQhmV0AWAs+WpMC4TTj67T4dUMckCSlfw
	yrmTt43q6KMWxs/hxMDUYfbn1kg4icwrYC/dnpYWLbZY2ycxFp+a9faOsz9E2qsXp3cgqHVECAD
	ycY2RT9Aelu+bjZ6ds5Tml+nxntplUBB3Y39vT3xSkBvkRVm7QTpaK3QbuGLTy+StyKwtfKY3Q0
	bzvmDlWijt1ERo6IQGniqaM/Hoa2qeIprcAYGK7o=
X-Received: by 2002:a05:690c:388:b0:8b4:e2dc:3f2e with SMTP id 00721157ae682-8b7d88cdfa1mr21995697b3.8.1797576100850;
        Thu, 17 Dec 2026 22:41:40 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:3035:1ebf:d76a:711f])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7c7b3dd97sm30364727b3.37.2026.12.17.22.41.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:41:40 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 2/4] mm/damon: reject empty and inverted report ranges
Date: Thu, 17 Dec 2026 22:41:37 -0800
Message-ID: <20261218064137.52665-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218021620.182725-1-sj@kernel.org>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com> <20261217205845.42772-3-ravis.opensrc@gmail.com> <20261218021620.182725-1-sj@kernel.org>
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

The intention was defensive, to avoid accepting a report with an
empty or inverted range that does not describe a meaningful
interval, yet still consumes queue capacity, can match lookups it
should not, and may overwrite a valid report, with no indication
to the submitter.

I agree sane producers will not submit such ranges, and validating
their inputs is the producer's responsibility rather than something
the queue needs to enforce as ABI. I will drop this patch in v2.

Thanks,
Ravi
