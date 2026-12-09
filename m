Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836740;
	b=GlPMomRBON/mhHANzNKMoGlKgIXm4Hos52DBALNi20b6rsbmAergXl4erI5MfAZ3bD1N
	 4KbNV4vHypGpougPBn9nff5WfWugPowqG3UUjZNjKK57sUr0psxIxsMV+1WanxuyuJmeH
	 nWUHHBiZSTIvbRkKSv4SEoFKRPTY01Jozv+i+L3D0vUhtFOOlVGNEgIQCw2Lat7l7ln6S
	 rD87DQp/aHqGETvcjbx9wgdB9Kr5VHN76QdGdkrB6go3zZxlg9yagRQlSQVkjUdmRH2RX
	 j4fnWofgrCn1u9yeNSH94rMaW0BY9q7csCROUOQe7QRQZ3Am7IeCXirML4kDYuzEsug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:Date:Message-Id:
	 To:Cc:In-Reply-To:References:X-Mailer;
	bh=tb+GxXmf1xpJgKIWLVZ89DX99CR/4a+WEpiq786hj4I=;
	b=cIJXgvzSuKNFlEa2YQrzp4fpmLQ34t9DccuiEDr8xPLM9xNXnhcXACmT8u8smcSB2uC4
	 1a9Yr0VS3+ndmWzvy4ggir6x2Ia8/+Ca8CHvYSL1fSsHQswLApKDbFnsTZjrdaBd5Njnk
	 bMC1/DBb9a2M7whZAyz332gyqkm9SdmWUjYDq6nwT/MQ5dwu/OuDzDrl9GbHBkLOWRI8l
	 sZEPj1P8Mmoml8bncEakgvVmED70p51YOjkmWA42nbmmVS6mDzZ5kTNfBD5igFU1Y4yUG
	 Lv/xywIlhaX/nk9TyN5sdAn94od2SJ0DvvuHpeTASacCocmJOsZ7rVKhNT03WTvSysg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZcmXDjK;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A94E4606A339
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 17:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A94E4606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZcmXDjK
Received: by mail-pj2-f9.google.com with SMTP id 98e67ed59e1d1-3b3bbd46625so346631a91.1
        for <damon@lists.linux.dev>; Wed, 09 Dec 2026 09:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796836739; x=1797441539; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tb+GxXmf1xpJgKIWLVZ89DX99CR/4a+WEpiq786hj4I=;
        b=EZcmXDjKIlNcCOSETqrnweM0t7drqqMo5hqL4p2k8JBGHlzhD3eENkvBCqNDI90QKe
         DMTM0hzG3JDJJw7u0xD2+QKIWB+0xNABrjXjPMiPgJnu7oPxb099BQ7dzOuRaN2hfVjo
         LNmrmgp+cs2ZVNE2eFx2ptC4HBzFEyFkHGTteirfRTXKg2Gdx32W+64Ss40HWGbz2dUs
         URa1YHITrIqStp9iwhmEjD8kTwgbFV4/rr74LVbUpgo9TwMrjnxolh1zUMhyF0p36hrQ
         h35ycI0ULqHDUWMQ00AzeaYMNCjzPCoWTpdT87SBqRgo6DplBfhpD8DexxU98nn/Hf3B
         HFzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836739; x=1797441539;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tb+GxXmf1xpJgKIWLVZ89DX99CR/4a+WEpiq786hj4I=;
        b=SnPVTbQaG5Vr3GM32/KNs3PYEh7IFOIOBfv7ngfXSDdJNzuMUndH+LHm/aHUFHa3Cr
         tRymPQlCTfZdmlHZdpaI48sMwmnykkwOvz0fZ6ZIDmGyQVKTcMf7HhgrmmKUCdFr2Qud
         H+YTcAXdmllHjVT1cv3wzwZp+kVEJR9DbMAAqZ9Y9b4qMCOwZUbeDwIc9epiN4PlTGyb
         xYKjMS1pvpwaweywH6dOxh1YTKssC/i4/YNr7gILs+EpSEGQYIKIs/HJKRkRvMHK0h6k
         hXANtWlojNojFwCtuOPE6T4vR2kSqo3BZqaW2hpHGoEa8mxmyjNjNqP8cswayHgTByCS
         1Sbg==
X-Gm-Message-State: AB4q+uE5MYpt5qxsg+wofZTCCxNEIh6DVPkyPgkumwNYvmh9yNjqpXKf
	pCGh4yoDcg0ZTDkWKJidV/oW40P/XlqUPx6F0at0giUbZtTiwuhw9ggu
X-Gm-Gg: AZFdTZfssfd+bk5OPhO+iihmMN/GM3U0w9BPMGw6d56+/nlqqQ8a7IDR/9FJytSC6uq
	H0P9Wo8cMkvrhvlOHLsMJHKda8hChr8AJLgnYY4a2oMrUky5vdvRbetDzisH6a6NXVCTbTs/yf6
	lhxrdxE5HJjCk6VLEE2M6G1Fs+VKGd2Z1wn5xnUhaN3EvUxPqqvYKAP/sYAULqkLg1sJvqSAm6t
	hrgxxtEkv0oUr9v2roFjf0ynU6Im9Vdupd3nM226Xd+Qhs6rD9QDg7w+P1IMRXtBJgYZxFPLZPM
	bOlXiAN6I6yO01rNO+MHx/zMp2sUAp0uM+FbP9Up4EgqUZlcW24KNkH1azT7ZStpElp6RRoKqZR
	Eq6oHNd8KV1VwOyIr4t+OuYiutij4R0+lyN6ifHY8LpTKLi4rC8WaJWTEke3zEyhajj6yT8gtRk
	p8skJWazMQCM251dzFzvxDuI0cTIH/tQq0H3nVOcLawApAsLYeit3rsviVOvOdhm8ChZTNkeQER
	gCPnYazo45yASSt2Kuj27MubdwJVXdHOj97ectz9CIPtBrueuiEO31P8zGzWFvdn+9ZVOvtHURV
	qMyiO5Qu7JPD83LPmpvIdjC6klUGlKvCCk1gGGenR/gEq3UXaWDX3inbNG7ZFX2POyaeYtjCP8G
	1ffTzhjX9oZheiDwwArDxniv+NDH9VA2ZxBKLcIkaJGl1ErIg1cI93zeVGGWK6dhdrXeSdHTXGj
	4INXSeU7I=
X-Received: by 2002:a17:90b:3c02:b0:3b4:fcba:8c57 with SMTP id 98e67ed59e1d1-3b86f6ce7f2mr3868888a91.20.1796836738984;
        Wed, 09 Dec 2026 09:18:58 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89ce3a96csm168019a91.0.2026.12.09.09.18.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:18:58 -0800 (PST)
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
Date: Thu, 10 Dec 2026 04:15:41 +1100
Message-Id: <179683654190.630058.17035695178112558014.b4-reply@b4>
To: Arijit Desai <arijit.desai@crusoe.ai>
Cc: damon@lists.linux.dev, hannes@cmpxchg.org, 
 Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, ryncsn@gmail.com, 
 sj@kernel.org, yuzhao@google.com
In-Reply-To: <CAFb32_DRLVQL-nfzvQjWfz+=5XSnvW2WmKM8LG4CKKVujUzAMw@mail.gmail.com>
References: <CAFb32_CnxpWywxFYmhH5BZqxx1CoYZ9XmJtDWqyyCm5TsN6dUg@mail.gmail.com>
 <179681450814.135692.1840946302951004101.b4-reply@b4>
 <179683307705.459353.15076767731974111661.b4-reply@b4>
 <CAFb32_DRLVQL-nfzvQjWfz+=5XSnvW2WmKM8LG4CKKVujUzAMw@mail.gmail.com>
X-Mailer: b4 0.16.0

Hi Arijit,

On Wed, 09 Dec 2026 08:32:39 -0800 Arijit Desai wrote:

> Happy to turn it into a patch, and to share the diff and test.

Sounds good, go for it :) One thing: FG v9 is in mm-unstable now and
it drops lru_gen_is_active() (active is refs-based there), so you may
want to base it on that.

I'll do the DAMON active filter part, and happy to test your patch
when it's ready.

Thanks,
Aveline Noir
