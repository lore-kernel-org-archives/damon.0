Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272688;
	b=5Ng2pKbkyAQe6SWBQSqbzbcYNeo6KPgmWQ8geWx0uk7fri57+BbFDTCtdCWO+43620xx
	 2Ej2drRgpep8v2po0jIAWkkkkc1T9E+PDdlO3undijUMYRoyJ1Yv3Vbh2HaYGUOc6ZMaw
	 Oq1iROnDRtG8q3SI0ZDQ8WJCmn4c+QCmjpMvZ/wga+/9+pu5Ku7po5l6SwJ4Wb9UpA+8t
	 Cx0Xr5HJOLVtdqioanSd495LL1U9/Sd8tjnbtY5peUVzwBfxHQ+yOLkB82/PH+RQpxS7N
	 RLBcLrVaLGqDFV3RjRTk8K+vJn7Qp6BUYs3Nq6eV0nUmgLHsNMkizKinZh+9GDsZ3xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=Hi8ItEm5rSll854PpF7YNcQoQzyEbbIH5hkKycCDDo4=;
	b=ChMfk3Fw5fUzzabL0O775fbTUkCedTHyheW5tYaQ1RHWl4F1/WBQyES0yAEGWsDpg7Ce
	 FR+HaLNIVQH50WhngOHkxFqzp0aXfINn0eZ3fnlKCX1OuPJJnDhNDqSiFjru/GBGhuD8+
	 fSTlyB6Y+5K2uhS5nCB7WSy5eC5WtmMb7lBCPhsxitJH7qfxLrGVkcxwq4hCaGD1AKsOh
	 09fT9A19vLwiimAuGuA86LM6qiac7bf933Xm7Blq20Qjw4nlXm02uUFzga5yF5f0AdwWD
	 A4ib4Bvrf0xlyXRnZZoHw+VXFfR0uKxqFyA//mNuAmbCyZHF1ahCTx+d0LDaS42kWHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eg6D6ORA;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC726606A321
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 18:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC726606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eg6D6ORA
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f47db694b9so14905505ad.0
        for <damon@lists.linux.dev>; Mon, 14 Dec 2026 10:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272687; x=1797877487; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Hi8ItEm5rSll854PpF7YNcQoQzyEbbIH5hkKycCDDo4=;
        b=eg6D6ORAHdVBkQzlVDk7T8KPEqXssieLVE/rJ5kqgCzMRWjb3Js+gqcTD5vhqeFHBv
         HNf2FElwPgHkkEsGKQdqclub0xVSlnX2XRJC/S8lCOV/RoqjKzbCfD6Yuw/xS4yy7l1c
         qRbAVJgamjwRAeIrk93N1mMyDMGfBN/iHSMrb5AnRmT2gJcF/62spz+DX2zjjPoJ7w7k
         7aK74wXO7/ENXx7vMX3QbpIRduhDNCSU52b0YHk1t3kfAxQ1sqMYk1wM68qd2y6wHHA6
         lkgOnJk6yQyd9HJZ503nZgo3BF2pYtPI6EXZ/kiewCFxWUE7V/Ii5mpAQt/QOOlgEByx
         n/Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272687; x=1797877487;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hi8ItEm5rSll854PpF7YNcQoQzyEbbIH5hkKycCDDo4=;
        b=lOjX7sQR7dqSClavE3uVVT3CIdM5TY+UUckeHxA8A9Ss3QTcLfOHO1jYGwEzYa8f1H
         LJBFntwARQ+7zJJ98in3iILxLEd7NU4tXCJ3DyCkI9+QTRfXJDTlbuk50+fFZyyzfTT3
         SmZ0BCCzUSmtuGAO9sJx6wMBCziHvmJdpoJDyZz49XNY1KzVbzp0Zr3BWZKBxwzp6d/q
         ie1ESdh4NwqULLozYJJ9ZW/MC2O4AtdicaM+U6A533YPQDDj5m16uKG8wZOmJIkIONlr
         qowKBiZShroHQl/it7zAXvGwysLYdzkjPoJEHBsr71RoQAsgUJhGnKW19JCt0ttT2ywq
         uzmg==
X-Forwarded-Encrypted: i=1; AL+hErE5y+hNADs118uXYZlEpC3W9qeOqBkRE9T3WesskGF/ZhP4HINLkLXJDr7DSZZflOPTVymvRg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8o4osi5M3zR9DYSS7dHMLEZwmNAgfKFudbiPW4wwEn/G8fCveW
	K841763O/qslTKhnGVHrB/zNkdIobo//as5bN9a6cgZJQu/JfIY07xbD
X-Gm-Gg: AZFdTZedoXYJV3XPRTN/H3YzfW2iYE8A/RIg+eJ5vI7BvhOlf/aWcLovYD/DjZujg+Z
	FEmBvlcMKy0frSMM17BRQnvVtJ0usYU/mFAe5b1hWKJYvGYfNZ0X+HrnySS3P+CSr2t7t7dYGtz
	YTolKOg7JzjkSfbmHlSZADfuX5Cx+eBLOMisMJE1bcBreu/8VD2/ABJWM0L2oEDzi+cSALsmkwv
	LUKlZz5c2PN0VNCrKVOxza5aJtu5nZZf2GXgCwaYPyBc3iMWAQh0Jli3lQtPu2rOTtziVF1COVJ
	zLQuhsxaAVIiFRhV1HNkPYlds3BgtLZSAAjp6lVFFOsZ2M6eyHiOS3ECzQ8aXfROxcT7oRelEYy
	rtF4pGw62rbxJL6Ikz+oNUbyYX9T5iTL5xwmlJYnH5DXKXP2AGLvrmQkrsefGKse53e24DBqRV7
	Ljq8nFCh3Yl5qbaHPak/vjLW9LuFof6dlJGwsTVnY491vm6lX7K4HIuCHviTZrefGBPuz9+oE9I
	BhjnhiESC7BeBv0Ycs2KS0WRgaNUQCMbCo62jlIzUGRlcFHq68RjOSVv3ez4vDO5+KhAOxXec8K
	612vfOB1qJ50v8eTH7ASmEN4+AqTjrKL2GhBKzzSMYqdjwz78cvtnUYB+WG/2/KVQ6csk2TWndV
	8unGDsD65xvI3GT3GDX1bXTBoPOmuFrZijQC7mCpza7qJLuHEudxjCkynF8rPgw==
X-Received: by 2002:a05:6a20:748d:b0:40a:50b4:2a4e with SMTP id adf61e73a8af0-422f467581amr6246450637.34.1797272687147;
        Mon, 14 Dec 2026 10:24:47 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.24.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:24:46 -0800 (PST)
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
Subject: Re: [PATCH v3 2/2] selftests/damon/damos_apply_interval: handle
 early access_memory exit
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:06 +1100
Message-Id: <179727156615.57.16967254910521103137.b4-reply@b4>
To: Enze Li <lienze@kylinos.cn>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, shuah@kernel.org, sj@kernel.org, 
 Shuah Khan <skhan@linuxfoundation.org>, stable@vger.kernel.org
In-Reply-To: <20261210021206.112209-3-lienze@kylinos.cn>
References: <20261210021206.112209-1-lienze@kylinos.cn>
 <20261210021206.112209-3-lienze@kylinos.cn>
X-Mailer: b4 0.16.0

Hi Enze,

On Thu, 10 Dec 2026 10:12:06 +0800 Enze Li wrote:

> Skip instead of fail when any scheme has no stats collected.  An early
> exit of the target does not mean DAMON is broken.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
