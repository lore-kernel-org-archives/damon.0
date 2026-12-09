Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814765;
	b=siJ2XRXRLtF+uUU1VhpwGvToc5joFM6GA03vVUOH87ZqYUkVzmQhQlJY/57/yZO+v8pk
	 iR/ohs/CcRY/EO9Yq/27cWttumq3SBgwb02DQys7Kv+I584j4iAjnf9AqgvVoxGcLXL64
	 POWOktSk9J8AVn+39tvdJlu9RqZIMDt8PLFi9Cvsiu00hdfAv6jMWKPlzcb0Zj8UpgkU9
	 WKwSDs6S3Yr1OJqAb4HV4DQbOmqaqddIeaPomjOtqaRqm/FfcxuFD5a0noM10ieIIXGfJ
	 t7+EYyBMgUVnKk+AJKqn36oyUpLa3HFMPz3rbZFRSLiiCaPDy/iyn/0in1QM+BXn7wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:Date:Message-Id:
	 To:Cc:In-Reply-To:References:X-Mailer;
	bh=LXP9LYmq4hKB5B/brQu6tUzSuAdSxEywWZvUv/Dvpa4=;
	b=S0lDH6iF33R9ggWDEw6yCIqPVW5Xb31wSfmBr1DB9C/ku65P/8coalCBgUx0jdWCHtfi
	 fmBk+kdEHg28sG4Ls2I706zJ7T7/JfynEXEf8G8woyCuUHlbG47aw1dTgOo+jwMHeS95A
	 OybqkjN0goLR9iI8kC/NMTpGlDd9lA3Fv4sAKT8sved04t0jdJo0HDFMxbrL0nqRhEXMi
	 Y/W39L9GzRiB1puoLaLlFUtiQAovTD14K4m8ioYzHnn1bBHekyQ69Ir2dLkeXIhnf5ZlK
	 aXxpyvHdG1P1CuWxUqtKZPzw5UgOI1CHtQpBVimpaCM1PrfsfrEbl2OstcyPzoxeViw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxPYcNFR;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60DB7606A31D
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 11:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60DB7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxPYcNFR
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b5aabaaf5cso252050a91.1
        for <damon@lists.linux.dev>; Wed, 09 Dec 2026 03:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814765; x=1797419565; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LXP9LYmq4hKB5B/brQu6tUzSuAdSxEywWZvUv/Dvpa4=;
        b=FxPYcNFRxFXUauZ/t2YnqbNzGfs3XXEBZJQTX+w8LaBcundedxG6Zebl8eL3k0lB3o
         Vz3aEhbIn1ZcHVDEAwPxcTmbBpnMtIv5OZhTqaxAapcdwzQ15BZ8na9cpHRPk5tluJQj
         aA6ua/S+CbJH92BqSG5ZnPYgwpFG41+ygNosTE4dZOOs87BnumPr2ovJsa/j/lyvlf0/
         IGuRPjXsh4RNhvI6QEbhYH/b99/lOyk0YEffRE2lX4XxQDhooWGF8iMf9v9VB2xO/LqP
         VVEps3EzFfMAyuXRWVqLCsktHGSXNiQCKylByyL6M4l4soQNg8jPH5no4GpstDSdclfV
         9lZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814765; x=1797419565;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LXP9LYmq4hKB5B/brQu6tUzSuAdSxEywWZvUv/Dvpa4=;
        b=udt8oNvfOOSJomOydOBpQRDZw29Mspa90BHm6vYgFIDdGVP9p+h4DHwGmcisFgibxg
         4dlC8/uzD8RDD2SHSzcUT4+/Tw0QlBTD8FXRge+EBZHH0jybQMx58WyGgPERSM+UyGLD
         OekOebbNhWhYeIDC8fAR4hZmaepabcMYpCwYjMxJkY4v+dOmMNDUqESOfW3pRDI3Awqk
         g221HUP8tgijIT2teQ86yche8Bp2mEv1DFiQHjwEfjdUw2Yrw8O0L8GEOMWuYTM6KCx1
         px/zv713VRCA4pKCqNW33/Wz6lJlumliN/kihJowtVe1F/B9+1Z4Zm8VwqPSXfkYqunn
         39MA==
X-Gm-Message-State: AB4q+uHfRO/ZT8jwgl8K5sSAp0m/hXpUpCd73Pjl4afiuvZbQAlKlbqe
	Efa9Qc2U6/1ZPC6pVDXJ3z1g2IuaIWGfeirnD2owh25yzwGRcUvSBrsg
X-Gm-Gg: AZFdTZd+Kf3brh9D/WYOdBt2KkAHtU5+wl3Cy5fvrwnHHMPhyCH6E+5OqpuqIbNeXQn
	9pctw4NDGG5mpnb6gmsDTigARg+zWUkkaSOlqVKO772Px1jOp41zE/3M0pfc1ypkzK+/nkoGpkR
	9gTiTlSuQ2g7PBcLxYWlm6+nJ54C6EeyV99fhz3vzBuiQ4VMWKkMLYjSb8pR79D+QoW6JG9v5CV
	8OvxEHCS8vLM/aKLOz3T2SxfzxgBzBwx6NqjQtbeaFVmtzgokossReM+4AZbVwoBcG8yxdFMdzz
	J0RGfXOJHClncbJ3MCFhjy1kBm5IFF38M3x/lX8BOTcAkGRVPXt3rfAkx5PsQF7uR/VLjMca2YB
	EDYtl3wIC54mjTh0JuSa//YdE7diIC3SVInmEYJmBXebNNIe80GDkXQ3eqshqgO6hG5bqWqxrFk
	qyBJ8K2J/kWgP9EJ79C4I66KMlGUmDE4/m8PINd7UCIYyLFHjdQPLftJ0G95G1l9zW5FGW/VKen
	YwsD/Rwt0TlkQ65Tt3SNJXTLeY2tv69Wvc7SJ5fQlPL9FZmj2zuEBGNMQamGZ6wkPtIJnN5Ohme
	1G3VtQ48YQvpMloM059raBSD4NTzPC1jpgZ4WCWQJV9cIZmTvZTzKJ4x7ZDoV8JnM7PYZxsuZQG
	5DS+C4qiNgU9qUBd5OYO/qh+66BTKJgORQO0jr0U0GdVq9+s+FKf7uiGz5XKS5A==
X-Received: by 2002:a17:90b:2d48:b0:3b8:4e7c:ad79 with SMTP id 98e67ed59e1d1-3b86f6db2e3mr2446232a91.37.1796814764565;
        Wed, 09 Dec 2026 03:12:44 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8846927fasm1723306a91.17.2026.12.09.03.12.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:12:44 -0800 (PST)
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
Date: Wed, 09 Dec 2026 22:08:28 +1100
Message-Id: <179681450814.135692.1840946302951004101.b4-reply@b4>
To: Arijit Desai <arijit.desai@crusoe.ai>
Cc: damon@lists.linux.dev, hannes@cmpxchg.org, 
 Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, ryncsn@gmail.com, 
 sj@kernel.org, yuzhao@google.com
In-Reply-To: <CAFb32_CnxpWywxFYmhH5BZqxx1CoYZ9XmJtDWqyyCm5TsN6dUg@mail.gmail.com>
References: <CAFb32_CnxpWywxFYmhH5BZqxx1CoYZ9XmJtDWqyyCm5TsN6dUg@mail.gmail.com>
X-Mailer: b4 0.16.0

Hi Arijit,

The same root cause showed up a few days ago as a broken DAMOS active
filter:
https://lore.kernel.org/all/179649087812.104716.470941636811035781.b4-reply@b4/
https://lore.kernel.org/all/20261206182339.86318-1-sj@kernel.org/

On Tue, 08 Dec 2026 15:16:35 -0800 Arijit Desai wrote:

> From what I can tell, PSI counts a swap-in only if the folio has
> PG_workingset. MADV_PAGEOUT keeps that flag only if
> folio_test_active(), which seems never true on MGLRU. The classic
> LRU activates a folio read back from swap, so the next pageout
> keeps the flag. MGLRU doesn't, so repeated pageout of the same
> memory is never counted.

That matches current mm-new (fb7215802075), which has the MGLRU-FG v8
refs rework; PSI still stays at 0 there.

> Is this known or intended? If not, is there a preferred fix?

I've tried a few approaches, but this seems trickier than it looks...
I'll keep working on it, and any thoughts would be appreciated :)

Thanks,
Aveline Noir
