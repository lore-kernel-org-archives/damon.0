Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697499;
	b=RV4IqsKJAh8vm4anweTvp608BAlHuuUIA26/IlHZpIG0FREJITs2D+Ya8y3vH4nBpuIO
	 PV2Tg+Xy5yg2Ng1wnM7Ga5JMo2kO80/VKnBRvaB47igwSP+IeSEdk/m9smIwEElLDqcIS
	 EdrYbYGCcmdV7RSVQ+vOgZaTDQbtj3sm2O3+lyCskTrQ9nujsWIrpI0f44eemaH+ah7le
	 ODvnakvQjoaldCDYX3Ly8toLV5p445eJq9dv+NDV9I2nUtKDF7FmCjsKg9WiWymOZaWwd
	 bzTQM4enQet668Imrwzi7lu5MtG4jDKRnAtK+iCVKX7qEjbLigh2PhU147qAVq2BEQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:Date:Message-Id:
	 To:Cc:In-Reply-To:References:X-Mailer;
	bh=1WhKvMUtr3qDO7Xf9ocu1wzl7Odz5WSZ3bBvzq99Q6Y=;
	b=UGPG06Qz/z9/noP2r5urEjpfwUdc7nY86GLftMYGh3XJm2CaWmZMrqg5/2If27PlijWS
	 1HPcd/1qYb3rnQMJj7FHSIKW3PLRYFIn+3YtlncAHdZaWVgcpXN8E9ZooDcraAz2k1dpf
	 AgyXNjB5izxYkjUqXRdZ+XDuMelxWy6LYtednpjD14B0mVKFF73r2FLvEAqUarXiW+eNz
	 tGJlDZHc8WYpkbUMSqW1GaDibi7RJp2sTfCbZmEQOaHbbtQukKwhikQZZcMzG27KZnsIr
	 IvGVwL23Gcrv56x0PyeSItLfNFQETUY640sr5rmtk5HbEngXvYnfLXwhJ+AHjARvp1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fIOwHGEm;
	arc=none smtp.remote-ip=74.125.227.203
Received: from mail-pi2-f11.google.com (mail-pi2-f11.google.com [74.125.227.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EED5A606A333
	for <damon@lists.linux.dev>; Sat, 19 Dec 2026 16:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EED5A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fIOwHGEm
Received: by mail-pi2-f11.google.com with SMTP id 41be03b00d2f7-ce17beaecd3so879238a12.1
        for <damon@lists.linux.dev>; Sat, 19 Dec 2026 08:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697498; x=1798302298; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1WhKvMUtr3qDO7Xf9ocu1wzl7Odz5WSZ3bBvzq99Q6Y=;
        b=fIOwHGEmzLSK5pSvIGfGcTe4Nat9/1+Qt1R6S9Rg3bfG75VUbEL2g6I4XA8V0o10vx
         5oWLG+Ox/k4sdXh8OBpUN0FeMh1b1TzDXgvKBo7osK2cTPg4EqDk8W6w4N+gHZZ0WmfX
         UNuEygZS14gK+fUBnvZcRfgA8lut7L+6H5jy0ys0m40ZYHg/xLKJYXnYg/RQ+kHIFLLm
         J1fuBqvT2RoEAGeRgUxAJuq1/Yt1WCnsGz+PAll5Vl46eQ5Tad9UmIdAeI944Cb9N1Bt
         zxvZNLtQr9CpCeaTqtUyIa6cXobp4XVeG6EZ7acudpIWeQDZAi38BaboWEH0z9iey3aZ
         G+BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697498; x=1798302298;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1WhKvMUtr3qDO7Xf9ocu1wzl7Odz5WSZ3bBvzq99Q6Y=;
        b=RiAGn+HzbzJAdh8qMa97i23EfBU+nWOWUZvM4swy9F/spZpzIEmuKMZu8gYeMjSxZa
         ur+AjOPOMfdwxs3E6LILvDjFGVR6wpT2XZ7wSE5Ikx9rAxOtNdV6iOzTHbH+vgudpoXT
         tJmR0yBb+W2fYYrgJ12sI8QIb8O05n1l4nnFmSNTKk4K2O5NGNw8ivQXA5G6nTFNpfCt
         rTn54Liyho367eAdEsVE+Si6of9UpL2mXoV2S5F+pbkavZdT3zc9Eh1Oz8+oTA4lNamm
         hMaLvzFug97oCN7vZQSZqimCKmIqYzNre7SdBZcRPx25jN2o7x1OvaENPJ1l+kL9nXWt
         YenQ==
X-Gm-Message-State: AB4q+uEYa58gwm2MQaxWiBsAK9wWXwqsJiI9dgmgzhAtSaIO39Wltm8s
	7q+wpdEkSfwRK2xoccHkCXciw1SFetBNBcRzVi1i27qLPQAZP3/CPGk3
X-Gm-Gg: AZFdTZczzCLT3nbTO/c6Sss93x1ytS7K0bYsOGIi3c3VQSl6K2K5nQL7ke1Z//pHShH
	ARGZKuRSBAXxDS0i3VG5525VL7gef9ZqgFD5lbb45Q/8jSXoFc2gsxUUDW+y1pHUcHa2MCkyxjN
	NNB6Q1ZQa5CBTjl+7wymqYijTjTRxvQu3R6jC0Q53A63/9/4II1dEssjmNwFqtCQ438VwTYdVw0
	i6Ka/J10aHH1ajyhY9CP329UUzb+AF9x1Hfs7WcdFL3SAkJ0Vk86YUJF4sImUy++JQ0HxHJvNKa
	egkwb9HxjBZoLYJsyLiTVPm01iFg5oPfbbmMGe7HRanJLxmsasuWNR8OCeLHO9rusJM4MRyExwm
	KnJHyTiDAwFu3o1Igmr8hIKEHUU0vUIKixuwy1FTtz92ydV+YemYD48PuO3CAHtOcS7cUVSGPr3
	b/F/lfnY6Qn/gXWj99oMi+vsxNM6bdmJzZNtZWJ3S5zYU2GImeg/8/7HsgO5SQ1Bpl6V8iRHFq3
	yZ6x+tvk2FO9+ZFWJ4e+e9AxeUiz8rg9C0LAgoAbjypR555OdQOfF87M9ccdJ0+6cJXulQt6T3w
	XICGYqczzxQrkSuKKz4v2mC0/Ofl0EoYKGeKe7ZMQw/8f8TFEsKPZLwWwZhtOoppxVBpLX5LShO
	LGre5/hMKI/PwOX6vFj8kkMdzKvOJU8dXDu25ZTFC/ZRpfSACxfscF+Dwo6L8JpgSb/kVfy4Cuc
	Ki+4Z7bSxcZrtP7EwH9l4b1vTgGUgcMCc=
X-Received: by 2002:a17:90a:e18d:b0:3b0:9a1b:b708 with SMTP id 98e67ed59e1d1-3b9b6a8ab8fmr1620293a91.62.1797697497812;
        Sat, 19 Dec 2026 08:24:57 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4e290bsm5244901a91.2.2026.12.19.08.24.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:24:57 -0800 (PST)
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
Date: Sun, 20 Dec 2026 03:21:52 +1100
Message-Id: <179769731253.6.16826453572775898066.b4-reply@b4>
To: Arijit Desai <arijit.desai@crusoe.ai>
Cc: damon@lists.linux.dev, hannes@cmpxchg.org, 
 Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, ryncsn@gmail.com, 
 sj@kernel.org, yuzhao@google.com
In-Reply-To: <CAFb32_Ax-zueaN69FuMF26KUnw2sJePDzXaCm1T2LgMP0SoOaA@mail.gmail.com>
References: <CAFb32_CnxpWywxFYmhH5BZqxx1CoYZ9XmJtDWqyyCm5TsN6dUg@mail.gmail.com>
 <179681450814.135692.1840946302951004101.b4-reply@b4>
 <179683307705.459353.15076767731974111661.b4-reply@b4>
 <CAFb32_DRLVQL-nfzvQjWfz+=5XSnvW2WmKM8LG4CKKVujUzAMw@mail.gmail.com>
 <179683654190.630058.17035695178112558014.b4-reply@b4>
 <CAFb32_Ax-zueaN69FuMF26KUnw2sJePDzXaCm1T2LgMP0SoOaA@mail.gmail.com>
X-Mailer: b4 0.16.0

Hi Arijit,

On Fri, 18 Dec 2026 20:24:44 -0800 Arijit Desai wrote:

> If you have time, could you try it on your setup?

I got the same results with MADV_PAGEOUT and DAMOS vaddr. I did notice
a couple of things though.

One aging walk before the first MADV_PAGEOUT gave most folios a ref,
so PSI counted even their first swap-in.

For the readahead test, I read the first four of every eight pages
and used MADV_COLD on just those four. I used DAMOS paddr to reclaim
the swap cache after each MADV_PAGEOUT. On the second pass, only
readahead of the other four pages triggered PSI. With readahead
disabled just for the first pass, PSI stayed at zero on the second.

I also hit the x86_64_defconfig build failure with patch 1 alone.

Thanks,
Aveline Noir
