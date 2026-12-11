Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996978;
	b=1NlhhoLbUApYhVY82UR7eiHQ4q+VTvNFOOyjrHgDIdYI/mckrRBlFCwTjjCFaUyFEMN7
	 iBI+vj+VuhjtvDOC0dyaStdbytYAx17SjVTe/T3Qy9xwLbd16K1bKbgbgTBXmF7I6pSzl
	 0esc5lCkruh4IgH+cJ/vb1l8yggQdl+Bbr5uKE7/eclT3WNt0cHl2Fsf3jz+KTYtrKqrv
	 fPvChy+BSPOD75pAQOeXPxIc96q9L6w1ROSVWciBEslcoQbJabs5tUuUoQTVifWFf8bEF
	 dj40NLSVbh2KGHaxoMB6oHNK7bLXpYy5J5eqkX2PyXnjDfvuy0VPqjXUYLUN1gJF82g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=h48sAa4O0u3P+OmVkPZDFGwX4kA5CF9O8IKyy8OFnzM=;
	b=2gxeeH7nj0JAXarD6KDjlAroHvPwavW+VxHQvD3LUqRnkiKdLML6k4BSBCVBH0GJVkDg
	 gQqaGWM5emvDYdZTHQ/0HnMTINA4wUljDFa29oNc7g442qdPnVFzAtg2KBg+NgCQoc0Bz
	 NRcz1IjDLF4m4VUX8KmSwLkbURN+g+1jFwr9fuP9VMUopT59dbEecXYOWuwINFHrsw8h0
	 RZIKaDpPzRWR6vWExyeAvakWEem7mPK5IjTQ9K9u2ULq4HNJGshVId3LVbxcxmR0FWNWl
	 MLlCT4frKsXiAGpxbTXyO54brAl4v6vskXAgIp/Kg5y/SYMWDDTI/3n8rUPan7ryGSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R4n6h04C;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B65606A32E
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 13:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50B65606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R4n6h04C
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b542ebfbf1so247902a91.0
        for <damon@lists.linux.dev>; Fri, 11 Dec 2026 05:49:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996978; x=1797601778; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h48sAa4O0u3P+OmVkPZDFGwX4kA5CF9O8IKyy8OFnzM=;
        b=R4n6h04CR7yzCmVQOHvlcKQxP+a2IEswBsu4zEK8u2ourUg4fDToBsNsWksJ3ejXec
         MJKjt7kIlxNjOwdWTy1d73sADSBSkh+1qqNpRjyBYeWtOwS5pl4G1XGsd+3MRKWpWJdi
         6DyuLer4fST5bMK7YvPlkm80XznHMfGYvD/NwOEJZumuVON+TTiJF7mFX8x5T6O91t0M
         CFTcpoHtDl7abnTyqTBd9CpSJJ6pQBpH1ubbcBuy/xHPhI0jiQ2Q6j/AeANq4VQkI94+
         AstQQR+myY+ap+yGRb4odKXT3JK6ji7wWzoalxQ2iC1brlwil6oRjd8br91HoCMS9LQ0
         V5Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996978; x=1797601778;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h48sAa4O0u3P+OmVkPZDFGwX4kA5CF9O8IKyy8OFnzM=;
        b=NOSqI1H2kZGU+AuEgK1xUuKxDe4qbe3Bb8ENBUnL8rzl8udv/adrwdGqYLeohgUFPB
         cwBVzNAf4DMdjyNhkVAEGXCAhSGWu1T0mMh5gkfGG6o5X+1q51AyZ+sEsBokSbV853zV
         dO2WV9vUSffzPL8DEjOcUr13DTuSh7ZIi36wobRO/S6Vswkrqhay5ZNumjpkXvzcQ/Tr
         gkN+WR5HK26tf7A/inmrhAKlD7gaJLab7rpe2ihs42XOmAf1ibUAUOJ64oo++BFnIyMW
         HEi3CTdky15Gfu1QDiSfJDiDUDuKmhqonz4drsolln/YPrtvTWs6T4pqI/Eqj3NkrPQP
         WzFw==
X-Forwarded-Encrypted: i=1; AL+hErFdesVblrozbhyCqSy6FZB2OhwImxQ2WC/+1ohUuNnbdoC5HMLqZYFfZorjgaMBGHwmbNkIjw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGFOfwOKPzLt3FktUuiSfRRf59cEXXGas0arKvR/K/NJSZtfSb+
	Igp94b1szYvQGNpDg+v2VdL3TuNVfw/tvwLaw8H3N55vw6dQ7apqa3b1
X-Gm-Gg: AZFdTZeqWkHzeFj6AFKdYk3i5DNEXqE3oFqVCmmIyZAgP9gPaUiPTWdXVGlxZD5D4oz
	ANc/8AS2ibms/LbyvuwmkDHgC9o9JWJRCAr/lhIdpQ0O+CAoxSjVyk2Hx+NIHAaBUidmnSszGt9
	+zJyur/mmIzNGcRcYnzpFO7N5SlMUTXd6Tzbu9ul/e4+ZVsLVeX7MmRLLSRLCdFKpwj07m1SJae
	Us3Pf+IKhLF/Ny6vVOToB3Oz5148G3R73KmvXv5qdM+XZqApJbt7XqNsHvzvkR09kGSccauW2Bj
	I94vD1XKnTNxzZduZhqyJtLRSdSVeUbZ83UllmTTXzHSHTfquZlaAYBS+uhjUTv9cXvyR1eY3nI
	vlRuHYQ0/2TdEgD/HiX4vKOqqXnMIBriVohf9APqflAIjLVDr3Zz/Ax3JFPFA41FPnkgeruPvnf
	IOMDxzuCcw6UGdwx24cRcg/+H2nygPcThxbUqK0HwBbc77N9cV+B5J5sFE2VltwKf++xFcax6ex
	pwhI9sM2ksN/T/3plWEnuXX/0xyquOoi+/Oa05a6ArVWjV8SZu23TdhawRSIyYFjbfFPN7iD3h4
	D7C5/VSJu/DHG8ddqVlSef0V15DJqlVmmr1Kfwy1f3IUYoCjcSHLTM6HjjT03c036oxgegUxMjZ
	P8kOsxXdSNCPjf5Db4vwl+1nfgaKTFSELSAIT8hPWlfdLdJYxc3zULYnYrWjgUg==
X-Received: by 2002:a17:90b:57cf:b0:3b8:adaf:261f with SMTP id 98e67ed59e1d1-3b8ba41b469mr2209534a91.2.1796996977606;
        Fri, 11 Dec 2026 05:49:37 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d577csm3837636a91.9.2026.12.11.05.49.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:49:37 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 5/5] mm/damon/core: fix 32-bit overflow in
 probe_hits weighted average
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 20:22:22 +1100
Message-Id: <179698094295.14.261436659408459634.b4-reply@b4>
To: liujinlong176@163.com
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, 
 liujinlong <liujinlong@kylinos.cn>, SeongJae Park <sj@kernel.org>
In-Reply-To: <20261211030914.2026084-6-liujinlong176@163.com>
References: <20261211030914.2026084-1-liujinlong176@163.com>
 <20261211030914.2026084-6-liujinlong176@163.com>
X-Mailer: b4 0.16.0

Hi liujinlong,

On Fri, 11 Dec 2026 11:09:14 +0800 liujinlong176@163.com wrote:

> Use div64_u64() with u64 intermediates for the calculation.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
