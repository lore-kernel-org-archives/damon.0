Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793196;
	b=UhGjDmCts8+Rbqz70iMy/DETZ1zEonB8RM9k6VEdHI87KfYy7Ku7uvYaRO6flgZhRZGm
	 ZpOAl9KsjBBu94ZZ7Wr8HgCXWcC2gnP585JoTOjTLqHHdEaDkhTEdfDXBlr3nywQ9ZyMN
	 l8O/1FZAq6WwNdzPx/mBp03vohtLQFgrCsSW7yOxqaloBQrn//3e0oQ4LvaYFTe3diUIL
	 +VT931IPhFFSgWwPXi9d3qI1o1BFAM6TownJtVOwzOQGKMCjvtp0ql3BKP3hmcCxStx4s
	 Zr6Qka82WJuwYLOk621q6J8MD6kDZnxbSuzrKfpeTK/P8r2E2LX8x0gEE7ewhQ1hy3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Al23sk2DbNEE/P7tWSvlE73+9iCs+OCRUzaNHHKlyps=;
	b=zJRQwp0e65vn9U+1fwPUrQ3zfkByBW6sf9iq9Aop7oB73apwtpMrwRBYQI/r+7ff75PV
	 yARRYpr6ZFG2k99NOFmySlBVTXG2tD1fdvpHVJL4ksStLF7e03n8kGBy4q7BaGsS7siW/
	 SA/zwGKfyrOP9aVnZc8qwjR1GGIPAUt7KJPGt8Z2qUpBV+KCsZF71Wh1goeg1Pmy4I8e7
	 FtMJDFHGPSOXMKvD3Ct6dCdmBlFxvn6rrjoFwXnPdVhiQFMPNlDvEgQ+Dgvu8oCcANEk9
	 aDQWNuRUSwJV6N7B5xmpzbE3MCa0+1Vj+ahr/3SBOCaRQgKeDlQ22yQXJNtEmnWx16Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NO3UmlXX;
	arc=none smtp.remote-ip=74.125.224.128
Received: from mail-yx2-f0.google.com (mail-yx2-f0.google.com [74.125.224.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72FA2606A32F
	for <damon@lists.linux.dev>; Sun, 20 Dec 2026 18:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72FA2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NO3UmlXX
Received: by mail-yx2-f0.google.com with SMTP id 00721157ae682-8b4cc095c0bso4156557b3.1
        for <damon@lists.linux.dev>; Sun, 20 Dec 2026 10:59:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797793195; x=1798397995; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Al23sk2DbNEE/P7tWSvlE73+9iCs+OCRUzaNHHKlyps=;
        b=NO3UmlXXP2d2MDBAu/NZ/clHIUJ/nKZQ4tm6dD/BOJ1fF3BYNlBm6DPRwEocHmkfdt
         tjEBvF/s9nC3ro9HiJAoKc9yJIa+l+Nz5v155M6cjNC1UVAd8+Ijaqhsh6oG41XS/29u
         NAx3J7geOSgbB89U8wMODkHDPAX/+GQ5qL5L/L8H7816H12xyqG383GY34CZL4VEy+EO
         zZVEnRV2bxU9K8Oqc4e+V3KhNvcRZKlWH7p+jO35xj+TeTmaauuCLCEkpCcIfbC76JQX
         /G68KrRwKJwSqFkiHbwAj8AyjKkLqKj76nqJs6mXFy7HxD9ngzvrx2IkMhqCCELzw0D7
         X7TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797793195; x=1798397995;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Al23sk2DbNEE/P7tWSvlE73+9iCs+OCRUzaNHHKlyps=;
        b=gst9Vabl9nwZQE5ghjU7PgJseVY8Qah9EImfpqc+gpP4B2Al1CEJaaaB5op9tIVsIv
         8q7Dgq3gTMj+CrwO5tWweFg9Rg1cLJHLD9+kffrNZM5pHUmtudj0Cls4A4aNwZWZaHCu
         LGLjBA2y32qnUWOB7tLPzoPrjtSHWCsbcIbrJEDDhssD6NHCMGgkzQpLO0rscc2yEDzv
         TVVOa0GC0hmedkmC0plOPLL/1tRXGK2bUj0zKd1Voj/bSGxsAXLA3emWJx9xaNitAM4s
         QIikhNr1EcuuM9Ae5Nz5hPZaZaFo/c0umQEioD5uOzwRTkak/bsmD6iN+Ws6Y4VpPr1N
         GvYg==
X-Forwarded-Encrypted: i=1; AL+hErEAx7ShPs9W1TxOVFEpkp0n+o5rdF9+vKb9gLuFanEGmmF6pQkIon79cMneCwbWBz5riwXGzw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEqiItnhFA4LFpwdmdIdLiHRPyf0yT8DRudr1cVBQiH4vlbjRfl
	xvV/erGPTvhczWg+nhULkVuFbUH17bzHAKhdf6zkmiwxgL/5AGLBLfp/TLMTnJnwJB/A
X-Gm-Gg: AZFdTZduKnj9oi76JO1xmeAp583e1ceWsb2pw5fcT3dhahhyOGiy4ehshhqz/i+DDDB
	QP6ftCCqKYLDX+5outdeHYbomVX5IWE6S7Q4hFm8EvuPmwwFiHBzr1C7Jv001rlKt9aPeCk8A+4
	+dPAH1gV+i6WXwHx0NlzR5wtltsikggLG0Wh8wNvZN/rZ5aI5hTzwaetT5Fu+QirzEM+IT9bk0e
	z2qR7SXJgFkYV9p+A3PR3U6UQeDZtewWCJN2alyBi+NNY2gGNKPgiRcLk60zZN1IOcBvBORl4Wr
	HVosUbAAvWoCESwwWdd7vglX7+Ce7WISWrVtJ2gV7Une4DBCWjjXQLiDWt/t8F7RE3HZtN/sKJ6
	Q3vi0pNiEJwMM5qs1ODan5qzNsAjxbPG93ynvzLUI5Vn102SLIIIktQE5FxDCrCiWw1+L1mt7vo
	gq8nBivderKkAy3kwTr/oEvsgZrKK/QlsogsnWeWY3OXUKefeQgiCj/XUw4jPG1JtiU+nzax7+E
	CzqZGP/R9uP2fte3x7GS16lyHRdvdvrHa1mUScD8Mq8I4JX824dOCMn1dRFBiaqWpkQWuW9wPZ4
	OBNHHpFc8+66BSHYnuQ+tfNrXchfmo6ENUUK91CNz5TGite+qtqHmhrvnCIA6NBh7X12p2EDLbo
	HhWxMcfNIxVrZWnVYgQ==
X-Received: by 2002:a05:690c:686:b0:8b0:a37a:b1d with SMTP id 00721157ae682-8b8e338502cmr14736937b3.24.1797793195418;
        Sun, 20 Dec 2026 10:59:55 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8ebf518e4sm17911887b3.9.2026.12.20.10.59.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 10:59:54 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	rostedt@goodmis.org,
	kunwu.chan@gmail.com,
	linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v2] mm/damon/core: add damos_quota_goal tracepoint
Date: Sun, 20 Dec 2026 10:59:52 -0800
Message-ID: <20261220185952.63398-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218052624.184380-1-sj@kernel.org>
References: <20261217205838.42752-1-ravis.opensrc@gmail.com> <20261218052624.184380-1-sj@kernel.org>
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

Thanks. I will make these changes in the next version, which I
will share soon.

Best,
Ravi
