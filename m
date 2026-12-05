Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796488642;
	b=m/Gx4cRE0HFq6Ow8iMQ6PMPI09ze/2O+UiImqMo3tbBH2RDgTPbMXUaZvfEsiLnwyzmD
	 LoY0UgTLq5qv6FiOuoeIlU5p3T6qZ4qNjfJE1EasOcGaqwvWzZ1w5kuYT5NZVCsx4rmKA
	 75+ngUlRLGafpjDsjQ4f+TuVL3NWAjHrQgFCFQyreYwXDHKqbLZYtXHrGhHT1+UZsHAaJ
	 Hqa7niIF5fkBGoi/S0wB+cDFcDVopjhFYx8NN/wdC/+KfjMavEyD1SwlygPYUWRVoaa06
	 vnbuul8+kBdMb+ECWEnDqdKVAtZitcp1iIu2L26YEB5iLjIGK0ZgizwZwugp0zOF89Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488642;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=s6XIOTK3kuduvvG9wJduBLVgW75zJeak8vAoem+odKA=;
	b=0L9cVf9eTlZxTw7G/Mq8I/GLFUX3HrCNvCUB5JgpkE9Mwvw4SAr/OpAAa/UiAURAMAX9
	 6W+M3dwHQrH4sDpi8aiMR87wGd7R/ok8YGGB5rqPBcKZP+NpxMb1mYTOWUbiwQVlGA2Q9
	 QMBgW9mawyFhHsNkzIPPXp88opANbLnf5RE21AWP3j7nQTqJzbn5OPEPeax6UnQZxTSTY
	 iGgrzD6HI8HPmw3fofcvbHrksFpOMo9zvFWW2Iwbc44sgI0gbjSuXCVw0XvWBx4xAwe89
	 C8FExioaxgZaNOUCJC3SPsnLja8pVQ8efCTBa8Cukhahxi3vIETWYghh6NfI3p1AfGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BnzVlc/J";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDFE7606A31F;
	Sat,  5 Dec 2026 16:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnzVlc/J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31BA71F0092B;
	Sat,  5 Dec 2026 16:37:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796488641;
	bh=s6XIOTK3kuduvvG9wJduBLVgW75zJeak8vAoem+odKA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BnzVlc/JFsO2vaaHC4NZL+XB6FUDkxnwCTaljvTzPYYEr6TeGJ6gS0uA1Q0ar5F6P
	 1XpioLesJ58l4GE7HYSVhLXSNlys1I2EyW2C2XQQrQEP7aqfxcwNjACW09BpIbvu57
	 m06gem3DxrcvizCVFQ/4COUuQcRu4wyM4u1Nz8MHDeUVPRNPoed0gAq49uVtVu+X0e
	 jhJg7U+xmhUmH6KVd3woYOhzN41sXYUKXikRk+89DjLvRaAyFV5lGC6L6W5BHLe9CW
	 Vuh8oGA/LBpa/DlvjpJP9J5L/l4fRZ0OQ61XDgl/y1YSuM7Ue8amnAlUoK7kUlxCj6
	 MhnXpOf8NiGiQ==
From: SJ Park <sj@kernel.org>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Honggyu Kim <honggyu.kim@sk.com>,
	Hyeongtak Ji <hyeongtak.ji@sk.com>
Subject: Re: [PATCH v3 3/4] mm/damon/paddr: prevent address wrap in migration walks
Date: Sat,  5 Dec 2026 08:37:13 -0800
Message-ID: <20261205163714.91505-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <c0989169a19319f175e23c51ece906d0de3231ca.1796405525.git.kyuwon.cho@skku.edu>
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

Hello Kyuwon,


'get_maintainer.pl --nogit --nogit-fallback' says you forgot Cc-ing below
people who are recommended by get_maintainer.pl.  I Cc-ed them.  Please Cc all
recipients who 'get_maitnainer.pl --nogit --nogit-fallback' is recommending,
from the next time.  'hkml patch format' [1] could also help you doing so.

- Honggyu Kim <honggyu.kim@sk.com>
- Hyeongtak Ji <hyeongtak.ji@sk.com>

[1] https://github.com/sjp38/hackermail/blob/master/USAGE.md#formatting-patches


Thanks,
SJ

[...]
