Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833423;
	b=DBnp3xzKBkg+hw12k69OOlq/raRC8TADU3o1bmEGpiBTJQ3TRVa7U48NA3EMVGH9Wxq1
	 1vyya2JoM9znRSxn+3PmuJA89BrZITdMz0FyxXKqd4ol+Vq31HILUyCqA0Epk8uQ/o69k
	 jCeWt21FFNsNfgc+JnLMHaVCnHFGT2mwjpggeB07kJou3ibDVp+0jC61CnhCHU/oA2OnD
	 CFQTPc6cByRAJCMEoKzcKmGaxDiWiFIRu2Aw0KqCHPPCRxgfbx4YWCBJnC3jJdCOOu6M0
	 JbHpp4K306wiPTSwp80HLV2am8uRpIJhLlUpIdwvZ+gSl+LaDcL7Yk+/3OKuZvWRXzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:Date:Message-Id:
	 To:Cc:In-Reply-To:References:X-Mailer;
	bh=ksLdRnedDCtza5MlMBGZnJodjSIxINdYy2Hq19VZQkw=;
	b=LToCEQ3FgFeFkfEBSsFrbcAIX0XToppF0YSqKYzNHGT8vJDVujyiCbIhHTbFr1zZNO6D
	 xOskbtAMvEfMiGSe53OxCjxDqCPiQbFzVC6tbdIkIo9JDmIlE3vXc4jcY3jBLFLpTaA7K
	 HIqS5pRmWyewrr2Gf1WUM7CxtwPAN8Pj/Li4lHCy46JX+fRwVB/v+8VP+YT0ulf81T6qL
	 M5f897SCz21u4kc0DWTgX0yIcBDkWeylY2N1yrQlGf4ASfDBtyLNVT+T+TfIfpaO7zJPx
	 xagBSI/rneO5OKFWLLCvRcDuMcja0wLDfM2f0fdmpCo3ZqOW/BB286dKrImjFC0UzvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zkxalqeG;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B77E1606A335
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 16:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B77E1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zkxalqeG
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f1ae9cd0a2so7651635ad.1
        for <damon@lists.linux.dev>; Wed, 09 Dec 2026 08:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796833422; x=1797438222; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ksLdRnedDCtza5MlMBGZnJodjSIxINdYy2Hq19VZQkw=;
        b=zkxalqeGPhYeAjVjoNlftCu/a0/keO+SJKi59n9Ko3u+YteV/8+ypRZNgKCAR85Bvj
         fDTpZY0K+oYqt1/+j58AekTPQCnVrJOt+cZofCZThh8IWsNSld/nLxqt2y+/nX0E8Aji
         hiMZs4Yjc4HdhoWBXQtB+4uAvoqALCND4NPZW9JhypCUeK1fAUPNkcu6KZPGbkezrQMA
         RLAY4M3WCT2p9Mp8XZj7/FhTvyWY0AYgNxlPqujnTQ0VmBaqFD219Se7OdI1A2Ejh5OY
         jMoKgMAxzvpoY7Tqvoa7wArcF28lY9NwwWKlEQWDWEQKZXwbp7KENQQCKa0L72HrfB5J
         qehg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833422; x=1797438222;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ksLdRnedDCtza5MlMBGZnJodjSIxINdYy2Hq19VZQkw=;
        b=nBNeuntvV9O6n5AxkJ74NDvnvMIdPDNWtXowtxhh8WV0+pXb9X4/quIDjy8EZoYllI
         8dKJPsnAYkkaw5+B37aqzgNSbfYTrKD96sgrk6MfPzg9lPsoCGqu9XEdEne/RkoQPz9P
         WIpp7ZY5t9vhCbE0ZCZ5mOqvwDffDFwnSg/V9dgSqh641ENEq+lLT0W3bgrkSodQEqHJ
         N+8kBgdpNAl9UbyJq5QeNPB/bZyzmSMqPJPXxuZ3RjQE2xD2Ns9myewZX6b8uA8BgqMy
         gfdNqnBizi38R2B7kQ8AZbzXtUdOLv+5XgV1dmaKasVTsEt1JtNTRa3Knze2cN5OvDUg
         e/uA==
X-Gm-Message-State: AB4q+uEDiUYfuS5cwp4K1MWpyBouzLowNcYHeKzqKJHMDZiLudAyQmkL
	FbwWtvz0G17sVxJCG7XDQwtl5knakSc4SRM6RPb+X4pvH0gUkI5mG67U
X-Gm-Gg: AZFdTZffkLixunstDdD9NAJAE1c04CNBGNUKhuuhl0FMv1k8ceeXZsZWNJtNb+gutBU
	s74XXCBrYxs6jn0s0aLrR/Xzib+GJMs1aAHypOJyBmwMZgcTgQ0pUl6fM7GT1XaYxnC0zy/CzAf
	faVCyTRCxkYbIv2gTR8PiwtO1I2iYMSgVxpB8oARIwSRDnPeQ7XEJRLM1NMQzHKs1VbLOV7LDRG
	NH32YHOnP6TCjmcYunmXdkJQIqxaj2huHxhKvzc6j7e9dPfFHKCY+BAp4HC7aRtICOQhwJDRt/v
	BwJ52223PrtCWxKXnU9GOl8ypWPhN38/Gl5xwQ39hLsFljz1KwMdIWwZL0yx4/eFaRiB7wCATPX
	UI/V+J5wjHZGKgyjjIHy/sKPnDoflmGItH1HWyMrTu7bwTqPhApYgaoTNSy/s5goCXhLFjKOBrx
	QyzpSv6eRUjD2IfDhTnoK91nywq8rGIvQnH8ka0mZPkNsH3Q0pSFSR1ZZhvx/a6TDidpYW+gqpf
	YEodyRxFJ6YoKrIwKIBDsZL6Quv37nn0aS3u0ysQ0e67neeTtGZETPmNXq7bKOyYy8aeNw39mnT
	SWT1lpIIfXh/5jiF6/Bad1aogNuTz93xeIVqhRvHxAya0NKsw7nyxt4IY3B9Ftm82sUYB+xnRX4
	gVlmeK5G0faHbTT/9pXliwOwZ64Vsn2OYRhzTQCkgbkSLv/lRs7rOYXwjVOsLFkc=
X-Received: by 2002:a17:903:350f:b0:2e9:6333:fbb7 with SMTP id d9443c01a7336-2f42c539183mr34095505ad.51.1796833421999;
        Wed, 09 Dec 2026 08:23:41 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c33472dsm20505155ad.3.2026.12.09.08.23.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:23:41 -0800 (PST)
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
Subject: Re: MGLRU: memory PSI misses swap-ins of repeatedly paged-out
 memory
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 10 Dec 2026 03:17:57 +1100
Message-Id: <179683307705.459353.15076767731974111661.b4-reply@b4>
To: Arijit Desai <arijit.desai@crusoe.ai>
Cc: damon@lists.linux.dev, hannes@cmpxchg.org, 
 Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, ryncsn@gmail.com, 
 sj@kernel.org, yuzhao@google.com
In-Reply-To: <179681450814.135692.1840946302951004101.b4-reply@b4>
References: <CAFb32_CnxpWywxFYmhH5BZqxx1CoYZ9XmJtDWqyyCm5TsN6dUg@mail.gmail.com>
 <179681450814.135692.1840946302951004101.b4-reply@b4>
X-Mailer: b4 0.16.0

Hi all,

I looked into this a bit more.

On Wed, 09 Dec 2026 22:08:28 +1100 Aveline Noir wrote:

> That matches current mm-new (fb7215802075), which has the MGLRU-FG v8
> refs rework; PSI still stays at 0 there.

This also happens without DAMON. On mainline and on mm-unstable with
FG v9, repeated MADV_PAGEOUT and process_madvise() on MGLRU leave PSI
at 0 on readback. memory.reclaim doesn't have this problem.

> I've tried a few approaches, but this seems trickier than it looks...

Without a scan between two pageouts, a page read back once and a page
used heavily after readback look the same to the kernel. So I see two
options:

1) Count the next swap-in after one recent refault, like the classic
   LRU does. This also counts some read-once pages.
2) Add a separate access check between the two pageouts.

Which one would you prefer? Looking forward to your thoughts.

Thanks,
Aveline Noir
