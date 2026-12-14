Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272831;
	b=1jJiSNIpIvXLMTvP4YhqtdJ/eZCw/7Nh1bt0SdIk+fRVAlUHQJhlUqsnDOK/0NdPnXH3
	 Qh9r34Wkb32RcpVSUnovXTCqC0aEBkazcJYr/67MynoOb+Mg55HtAp5VSatiHkDGSrW46
	 QEALZ9dwuuH6wHuUscsZkUaMQpicNadxlHKo6QUuRr/OQF5RSNhYLDTNWS5B8zmy/Pkis
	 8yTlx0xe/h6bmncb40SNRL0AFn/39FAomcNOONrCA3jiD1Vx1WiApak7rtSDSVOha/Heh
	 /qWLV+PHRwyG9hxJFlx1bQ4F3hzGFeirUPlVn13Jy3hVn6apLj2sYHCNSGDhE64Fg5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=GAaVvGsrz6JhXL/aWmQv/7kvAtOgTEEu6IuX7gtGZq4=;
	b=YrwA6YfXMbmuGBG/05YPsNerXyAgbcQQawsYdvL1HVInI3znuelWAsRsDaywBBmBKi6S
	 pVyOzOrh2erox9JlHCP3q+wGl0uphJ/T76irUUicie2j5WhnQUsuJ3kjJV7fkHeTxv72x
	 GVToCn51guazipJHOztd4S5cnkzL+x0+X0sYxDl86jyjb1qQ9gecEYlKwaVD0pIs5M3B3
	 f4E1asFHYH/QrxZrJbW+L5eRhsx9/V/Rvg23er1qPWKTzhg5oRaRKdj0aMud16fBZAdid
	 qh3iBPbdTYFdrcicRvF+x2nA2pTjeF9Nj+i587VK8NhGyOP6+Ux8UqpoyWWkK/bHx2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P6+VhJAw;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73087606A321
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 18:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73087606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P6+VhJAw
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce1b9caefc1so536567a12.1
        for <damon@lists.linux.dev>; Mon, 14 Dec 2026 10:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272831; x=1797877631; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GAaVvGsrz6JhXL/aWmQv/7kvAtOgTEEu6IuX7gtGZq4=;
        b=P6+VhJAwxyJrXMMQUfLuxEddwRa3SYNqUtZXo92UhKfYqTuz7qQ474csoDq0Avj5yG
         e4i3yXWHfncfAREEXXQFe1LghYkFkiPYASHcaJPgaw8mcN1q1TQMCBZe3H1/WhBbZD8r
         qK/MFJUNvTSa14kA7jiXFN5oziQGelIEq7rl/hE+P5ksn8R62abNLIH6U4GJdgNYzJSu
         ug8CeKycOoYGitR+Kw+ttIgUVwCEhW8xyMjb2Q5nPQ0yxXYJXKc6d1PP5QVBztDyyD+3
         J5eZ+ivfzgb4dn4kReCzvxaKGeVwJVjiEfYBIbMiWXL7LDx+yTfXBGYxl2TAGODgf/np
         Tgbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272831; x=1797877631;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GAaVvGsrz6JhXL/aWmQv/7kvAtOgTEEu6IuX7gtGZq4=;
        b=BTq5OlkKuoKySXjysiE4jeHsQtWaNgsKgngY0nLXyRBctnuP8meDXN3IhJ2sqVDqs+
         6C2pM6CKSNJkUx5plLN1z2H1EhRdphroma2WyBuaax/rdTbojEYrGtbmj6KVT4HH35wX
         XvFKX3gEoF1BMONLezmWyynDOi5yyCvHemseGvC8p3SHQwQJTdbmRaqxuvb9hbxSox3j
         6ycH4MicUk3MizcOjqCfcAvHeal5HUAFuWqF/erGYHPT7uoPJER6FRq8hL9S3CPidMfS
         G1WshZsfyv2JF6AYAQTR6d90YXKtsP3j//E3opP0l/ktQNm1FzaAZYOK3Gql1LFDstJr
         8fkA==
X-Forwarded-Encrypted: i=1; AL+hErHAPXVtS94eKm8Clj7a44Jl6lGL4MP33epkMmhrb7EMx6Eu7Oo33m7nqB/XEcMzIVgyEQk0ng==@lists.linux.dev
X-Gm-Message-State: APuU4Z8MIPt2MNs83JjE6MJgJex1jEyWJ2JADTYPSqrtSzs2pFfy7vtH
	VveWCiGqaWRRD/qjEU0w8MRr4YM76Uw6ERHd0Jw4F9BU3V4abwrk6dvB
X-Gm-Gg: AZFdTZfxWF6SgrAMbva4qXGk4ti/+1DSjeq1cWE2HyHvdtNE2iv5iA+TMoxKjq+WnFC
	OjDzF/M470jjXtmjQu2w09Q84O7WC5gIrihAisjzECWPTLAK7XLyLuRJsiRhCYmPWpUKfFGg7LP
	WUEEnn+MWwxBG1OrnThaV/BlBTIJQuJdNcJIRWxUtc61TX2+ugQeX5b7OcdiDn+s3UGYCzuruF6
	toqr5FerClWKWmRj9Wce1ZWhdrfPMeIDiKgDmZsXNxFVWFmfCYLh5H6aRCejY2qfY/jNNj2hw/q
	Yvc8/bJYoDt91VqUuQPj4iW1yitLQH39KNvbMlnEbCjWqGQ208LVJK3XyPqJSZ7hIWFd5XzgdS1
	Bq2IfvcvJ3pbnseeAAWOKKLFnDeKhXjeKHsRNVvjKBmOPHtj5wcCrCf66QhEyMLDL03M3kyTLyV
	pLSwmWp+R2AKsPUt3e9mIm1lsp/3jCtHl3V+sSzkXGSuxhrYme6duRSuRW0WGy4nISoaUUFcIx2
	gTvkICZGO4w/YW19Rui7fSpxhbX+Vx8ikx7mUmdIyaS1cz4bDDVLUHP64yB81FoQaONolNOfhgs
	Wi2nDjgU+BSs0GVZYTjWvWvWmdijT6knU+Mno+KFkirmBGmzKyTcIhZPEDXoAs8r59UQzYDyMkV
	lHKOIHeblrndVk4exMf9oQ8uB90VPstuT+QUfnDC4+O1YtNA15DsBOMAtGZaYhA==
X-Received: by 2002:a05:6a21:8216:b0:425:f153:f9f4 with SMTP id adf61e73a8af0-425f1540ae0mr2150867637.92.1797272830855;
        Mon, 14 Dec 2026 10:27:10 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:27:10 -0800 (PST)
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
Subject: Re: [PATCH v3 1/3] mm/damon/tests/core-kunit: drop
 apply_scheme()-internal filter tests
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:21:35 +1100
Message-Id: <179727249513.36.14550889476002583128.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Brendan Higgins <brendan.higgins@linux.dev>, damon@lists.linux.dev, 
 David Gow <davidgow@davidgow.net>, 
 Donggeun Yoo <donggeunyoo.kernel@gmail.com>, 
 Jaeyeon Lee <jaeyeon.lee.dev@gmail.com>, 
 Jason Angelov <jasonangelov@ucla.edu>, 
 Jiayuan Chen <jiayuan.chen@shopee.com>, 
 Karl Mehltretter <kmehltretter@gmail.com>, kunit-dev@googlegroups.com, 
 Kunwu Chan <kunwu.chan@gmail.com>, Lian Wang <lianux.mm@gmail.com>, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 Mattathias Pinchover <mattathias.pinchover@uber.com>, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shu Anzai <shu17az@gmail.com>
In-Reply-To: <20261204234637.93274-2-sj@kernel.org>
References: <20261204234637.93274-1-sj@kernel.org>
 <20261204234637.93274-2-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Fri, 04 Dec 2026 15:46:33 -0800 SJ Park wrote:

> Those are testing core filter functionality in damos_apply_scheme(),
> only because the filters are applied in damos_apply_scheme().

Makes sense to me. Glad to add more cases :)

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
