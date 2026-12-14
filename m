Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272873;
	b=JKbK6v4iR9dMdzzDWF8Sch2JGIuu8kAkBnAznIANFKPUFU2wU+HErQEJ/IqAifhCtbPS
	 BClr0oPCm8o9185oxsZEV8P4vWRn4eRA+6tB+7TL6r/eJRNjncHaB6cjYgZbLfQSQB0PE
	 yZU7q1LR6FHUBB+jH9tH4+or+5P384Epu5SNYIcCt+9GnbELS2oEn9CepZGFzC3xwZSiE
	 hmtC58oNDE4EToFrZyVaU3eeqRdWch8jSW9O2Ed/71QfMcpuqWkwMNQKNE6MxJvnSmBP8
	 C/KdTFuwQczpyuP60rhaORbWYY0jSmQQEENGFddQAvBhS5oyqSAaIz5XzCsk6OUuzvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=5TSnoq8DSml/+TvjQqgQrWDq/hU6W4vktJahSGFIl1Y=;
	b=t/tMUZP0lCZ2Y1cJFeJUAxtrst7Y146Z9C9sO9dcABfc9IzOcKVodTYGQtK7PUgDio0O
	 ZOkBo6Sy/zDUl51ye/xzwMr7+KKNBymjv48Qccw0BV5sqJFJWiaKf8pcRpU69qnXW+Rs8
	 ZifFuXREDIHtKXhKwlnHSku2BiNcvS0fGyCQkWem1wroHwpiw1WbkOPbZbsCYlXkYdUQr
	 7pO5qdTCKcZKw4tNBw1f6EtsJAt5yxWpt3x50/m+r+qT+5P7+EkFEDfjOfKS0h4Chv9er
	 ihw6WWYbyFmfGsreIHlh2NP2bFID7WBLZkxJlvSJw2znd58+WvTFiRNHeqodIwaWYOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvuhzTKN;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E5C606A31D
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 18:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45E5C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvuhzTKN
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f0c72f9a1fso25941275ad.1
        for <damon@lists.linux.dev>; Mon, 14 Dec 2026 10:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272873; x=1797877673; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5TSnoq8DSml/+TvjQqgQrWDq/hU6W4vktJahSGFIl1Y=;
        b=SvuhzTKNhbCkfqhaD174yFaNhuxpJ7m2QtqpKU2nUYEcLwtO5WjjoyFEBdCBk6y/dT
         YTDcW7OZezWGx2dsm++8xPa4j2Ag+hZ2U/tczVuLS9mzGor8mMjWqZXbAQfTsQrZ3FE6
         PYyiAEYOXkLZF0BTm6QhvjVFIuuj4zaYVZZBjTeIA9ZRgZdXqHyBhbaUym2hCdD+fwy3
         Z/IApFYDjSl9SDjDB08JpSnecqJqF+aJFe4bpQw3VOB9eAqvTaDbPmAkJRYmuv3ovGpw
         Y6cPUlUcpVgedkHixq68yv5/MF5X1Tymf6Y+2+lYwVmdn1pJQ10VMoEjahbamfQ/5kKG
         yL1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272873; x=1797877673;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5TSnoq8DSml/+TvjQqgQrWDq/hU6W4vktJahSGFIl1Y=;
        b=cstZ9nuvZ7IHqcXJkMuE8CySWgVeXajG3r1tCQn1LRKxHU2mvhr5XRSlui6hmFNzXq
         LKw2xOMQL+j973seihN7i0XBtAS5iDRMcfYmCfchyiaaDlLnyAzH9ZVeaD6qcRNos+7F
         cPbG9A/VLJZpST9vx2kBAvrhNM8JtCAeHc3/EIaeD+oOo+RX1lOFn9b9HyZocWRbfjTe
         F34ghthYuC6G7xIkZZ5PcnFsCyCZdhaYV41SAQfr8TwKEhFdWofD//pk5Z11f5HGbA6G
         QaoVEW0fCGOFF6ySDDvUz+yVRxSrUBEBMdAqpp0WYOjW1GbaBE+Ri1S+LFUMgy8lDhgs
         ZHnQ==
X-Forwarded-Encrypted: i=1; AL+hErEtC1qxLv1Cey2qiKJ/T0V9qg1d1Odu4YOCo6kFdxpCYIKuGSnQzVgvGTFBriV3nyUe8+eUhQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z96G2sKXGEW942FzbNqucD8el2bs3OGgIkt2OJO7XjRO0k6UYjL
	vi6WwL2Rj298flVnpRUvkA9X1NpDnalzi7NhhEM7FYqiwsDE3icU3AlY
X-Gm-Gg: AZFdTZdeV2OyZw/hnS3Zlgd1QsPnezabCePfLryE0xRz6TsGhpwyL+1h4L/p5dXxhPN
	0zxvBWVzyQq9PcW6Cz7U8isW9Utmm48bwpNNcaofJtLA19PkAyPOxc3QtEkfWHyOTslZj1IBQ1j
	K3VqQhUyMbi6jXONm3rvuZRGBvaNgAZTDFRZ5hnJp6TCxbRhmtDGvYXNFb2W3ImkBilntWbB+s1
	1DqFsBXbUvVUldunsHBMre8B3KcRQKCBorbUpY2efV81K1jbwQCD+CWHv/XgnVsPTcFbMHkPjf7
	xjv9YZj43/DPm6hcYI7bkiRWo4saowUpi/lNW1UNfDzC9u3OaXPt1dCebSfb6Rz6kY4dUh56LqW
	isV8k7xlAqfs+CsiA5QorSOa6IwKm7FkYlaSqHLBPLDY+uqRKn0ym6EMCu3dCEy1GfB2Og6UgJv
	yk/wBLR66XJaD7F7zQYZF38FYP7POclVePToEBbDAr1FzOcrnPdPsQ0f9YdpQBXKdOX6VSWuVTo
	EODSn5VsOSn3KzWa6XtI2vI+64rDDtLBAl3DGLyUX/32yOOq8jaUMM/k5xB4zHotDDWinZuemew
	iZQ9wYtxNAZrbPShBSUseeL+xHKqkeS2EOBl4MtjZEjFwQs2yyGnWgyX2zbmr3R+jj87OmN3KB2
	3hjIq7xytdZV6Vs2oQYrYcnxwu9W53tP+IYdTtyHx6+QgIINla5aU3EJiQlFQRGI=
X-Received: by 2002:a05:6a20:4305:b0:414:2f28:b381 with SMTP id adf61e73a8af0-422f3531eb9mr7302091637.12.1797272872494;
        Mon, 14 Dec 2026 10:27:52 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.27.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:27:52 -0800 (PST)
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
Subject: Re: [PATCH 1/2] selftests/damon/sysfs_memcg_path_leak: use common
 check_dependencies()
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:09 +1100
Message-Id: <179727156988.109.16599159984299142050.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Arijit Desai <arijit.desai@crusoe.ai>, damon@lists.linux.dev, 
 Enze Li <lienze@kylinos.cn>, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shuah Khan <shuah@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261203153215.733163-2-sj@kernel.org>
References: <20261203153215.733163-1-sj@kernel.org>
 <20261203153215.733163-2-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Enze,

On Thu, 03 Dec 2026 07:32:13 -0800 SJ Park wrote:

> Source _common.sh and call check_dependencies() to drop the duplicate.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
