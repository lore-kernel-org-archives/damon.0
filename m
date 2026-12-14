Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272788;
	b=AXYcjKcnjDRC9+wPHLcqDvjw8JNvymsLaymsG2qr80pvXPA5uMZdpqAimARmDWU6LV5B
	 kaJN99rcORHl6F7BohsYgYi1Pn5OPaA7LsNuJgn5BXZ0T0hqkkS4lkbx/CMXSkEf/Cp06
	 dvKeohm7AvYPyTylKs4rej90gMQG7an6vlIZT+nC++Sk7R+/7DE+QmdrGBJyU+oubqvOK
	 qcRZqITDOB0XS0JiJKRRjsvNAq2vIqAR7C8QvznfomWw4pgNiXyEjUWri5CFe337GJXt6
	 QFC6g/qrDkARN9cpFVuMzW3naymBvWk/cfutQi7Rl+Q1kkf/Gou3wMzRBmHR3HGnofA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=tbzqg6snDRBWvjYiwu+/VJCdcxRkSj4feP1mOYDTt4U=;
	b=yHbId8JrOmdJPiWaXVrE+/ZYUc2Ei0t5lBgKbSnn/59A9MXc6+ZGtQIRT8xFPGjbV9kG
	 u5bskQrZE5RZk2jZmbsusmNLRkOjdMWxVmwBCH3ls2HrPvQuGfZ97XBcbbTwWeSLuBGup
	 7+siD3nkzjvCXT1x5jmnxdsfOa2R7dtYx5TvDlkgqA+oDMOSo7FE05gQQPkwc8W/+A+3A
	 Br1nAxwZg+Xn2f03Oe5kaMI+HS7QjHbcIm4c+Z6R86gZ2JABUbi9jrX0sbhArwPmAt/x4
	 wjsxU0u0bZNi/MvNm7gexa0kTWpetnLd5GXCZm8JKIQONuJQ3BrI4oVDlEJzWUssN9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C97Shjjw;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83598606A31D
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 18:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83598606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C97Shjjw
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f1900fdf04so18583525ad.0
        for <damon@lists.linux.dev>; Mon, 14 Dec 2026 10:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272787; x=1797877587; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tbzqg6snDRBWvjYiwu+/VJCdcxRkSj4feP1mOYDTt4U=;
        b=C97ShjjwR5PEYIvPZa88YHjY1+cK/8yO1MfC5SqvipoYjNuB/+PC5G+RNr0xJyLQ7B
         ji4e24CVN4/CpUH//dC5DNrha+yD+wXqu7ph4ggjgGZS3bLHAXNpgnItMcuwynnXIA/C
         5nsqMmIffJXbj5EpZ223nDdepkjptAeIWUepEDW2Ab3kXg2Dq7SYjqtxQE141EVlqPTz
         fw8Z3abFbit+LzJ/wVkR1/6DEsr7VB25HEJoVH57qSsVUhLC52OLi8PefQVs/FEnG3RF
         8r7ZtO0p+Rt9SeDXBFGxOKmeVGLQ8O7nLrtpAdvljCzg2GY4NzoV7T9q9OZMjXy5B8/S
         9ziw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272787; x=1797877587;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tbzqg6snDRBWvjYiwu+/VJCdcxRkSj4feP1mOYDTt4U=;
        b=SSZYgKGZo2Ak3yhGEniff9F4Iv0KwyA8Os8h7uEKhpv2Rg92DDZLzHv9ZvsNYQtYcC
         vjD90pNUOBH4lb7CD3IivzrrqPsLDroiRMben6CPitttpSaxb5BetGzah8tQIUB4SgM7
         ew79GTmjwGurQG2BRbOOKkVIeOYw7ttN1+1qsn78Ao/tZjeXyRkahCTB2mdB1x9KIxU2
         si9+1XUmpUoghZEhjXMhID6whZg54rirRRbr6kD8imCWi9f+43NfkQMHY2cSJS/2binu
         i45G2I/ZwGkgsvMEnT+AJVC8WOgH48yi+RkA4GqNlvMwH1kLduMgtGTtR8CbguZdTHP2
         oOqw==
X-Forwarded-Encrypted: i=1; AL+hErEczF25nXUFZZJREQi8h/iwRZZH6rRY/tv3qHDwYE8cX5+iTwQnasmZaoUM9OrtAFycaDSJ0w==@lists.linux.dev
X-Gm-Message-State: APuU4Z8LXEUMZYc3V3jwkDtsWhAvCHA3bg2PD3YE7SZrXnJ327OQsUJz
	g1WMYE2WaIfRUUKER5D0NkZ9ljMTm3vdOHh4hwy2pdl/J0qSaolOqW3W
X-Gm-Gg: AZFdTZcDNTBH4HH/rEXMLg2vE67fnPz9XWC+Oo+bVoT1ChFxcJOxeLLBt+cQPIk3sxc
	gH2V+d+Zw+BkTJlxaazSiJax/ILDmpHo/J8mxJAnPWqJiXFBcSNokBoX6i4ycixaM2bM33kl9iv
	cgvCp1zh1zMIgUEjiVfuz1opnMUoWoQOinT8euuB8foBAUpWX/L2p9l58lcMoa6i5LoVt++/YIn
	ukyIgMPClYUvtsRCCcu5pby898ga4DhS2xYBvhJjhn24w5P29sfBvAxiW/tc7En+x1LrknB1rwK
	/4De7GKO0+M8Vl+K1o2Rv7z1o1jVfG1BdpaPd7JQkOgX6C1Js1bw8vjQyfTytCbKcIkecUTeAG8
	QKYo2QJ5Z5liC7X5eHyKDV8mpxvZiQD/N0NKB9K9tP21uw8EjtlMcP20lPJaLLohUd29SUO/dwb
	rblDd5DLjpH7STpFahD6WhPOYfKS96Yti8HAAw/J3Bezh3hk09ccUcU/IzH+T80nlNWoaKliefj
	059SYlJeI27pVE5o2/og+3LCqnQhXZTdbWz6ZUzsdSGvdekOE/ukNWfeaSJwW40BBj2PefKzJbw
	NH8CCYBcCuiRAjuv4wsTQhe5Uef3Fxy2aVIbXVltO0hJYXVxFlyglehd4FERs9wNXCdH+w+PQFH
	DD21PgepgtO0m3RpI9kWnTkgmtZAGjZj18zi8JNWpU5HFAQFKPsATvbbXKTe3Vw==
X-Received: by 2002:a05:6a21:328c:b0:3de:5212:ef4f with SMTP id adf61e73a8af0-4234121d488mr6635317637.28.1797272786696;
        Mon, 14 Dec 2026 10:26:26 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:26:26 -0800 (PST)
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
Subject: Re: [PATCH v4 5/5] mm/damon/core: fix 32-bit overflow in
 probe_hits weighted average
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:08 +1100
Message-Id: <179727156819.85.4106539024755686556.b4-reply@b4>
To: liujinlong176@163.com
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, 
 liujinlong <liujinlong@kylinos.cn>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, SeongJae Park <sj@kernel.org>
In-Reply-To: <20261214081643.3788770-6-liujinlong176@163.com>
References: <20261214081643.3788770-1-liujinlong176@163.com>
 <20261214081643.3788770-6-liujinlong176@163.com>
X-Mailer: b4 0.16.0

Hi liujinlong,

On Mon, 14 Dec 2026 16:16:43 +0800 liujinlong176@163.com wrote:

> Use div64_u64() with u64 intermediates for the calculation.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
