Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272812;
	b=MgxZOTteAIqVJaRGZGVUhbZzmYYYA9MiJ/v7Gxp3JebmZBvoLI6NUPa1f2hXaENhaLog
	 BHDZkOhQHSJKSQxrFdZ0sHw5WrmYlfcdxZxNTb+vJDxg0G80bOWpFI8KMMxW8b9MICJAl
	 UXZcdVrbtC6TWzpZVIsUjh1KnQtxLvYUyy4Gt8KDXHsh87hIqCF0mTBKaGDDn5Psov6PV
	 If92I+AMXVtys1wQDY8LaSB9dbDCZTiBz+6ZiglC/eolknz89AqoQDKo92DPsikvc/jRl
	 vmRGvsgAW0yf6Xdahp7llFqZ+tbdVh+1MUwZA8KwM2XYYLK0yodWU26t9j7jbQtovkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=ckjW7hYRzHawxhp02ZUNhu/Yliv08FXYBKXjXgVEusA=;
	b=2PIaXL2YEsYqPuSDZUlBRQXpqQP3uNyO2o2OudUHgSpMow0IgbFbGhaVpNc4DaBw/kyn
	 ERT/IP3ZuuYSDPzwLQuhLBAQl0mqn3wOx6iik7nyG/RCIrGSSgo4EMzIS6nYtnK7g0lO2
	 xd/VW1mqlpnAtopBQNjkYKp4Twkl5sQ5pj1F9OiyT3QiPpYLNa0UYJx4oo8GemXqS6hn7
	 ImO0sQDljEmQ8/eVUJCuZTZoD8eZKSdKngMDxfzrR0pmITQz/DdL0cb9ydWcWlkR5ODzn
	 TP++48ubLLJyp5BICeYXVN2YptMxQ11lKGH0BH7GYB6gq8v/U6JGDaoINQwFU+UmA8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tbqmFsd;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C864606A321
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 18:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C864606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tbqmFsd
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f19728fa01so28937585ad.0
        for <damon@lists.linux.dev>; Mon, 14 Dec 2026 10:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272812; x=1797877612; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ckjW7hYRzHawxhp02ZUNhu/Yliv08FXYBKXjXgVEusA=;
        b=0tbqmFsd2JPqjI32kL42g6Ljm6Cc1IpGGmcUDFZYnL/IZ0TXOtmacduRZ0SDiL5Lm8
         ZUuEVLiBsO4QZ2OyAu/89Ni4eQAO/DCk/Yn5F8umrCyijbkUUilnPkPsdigPvMkC6Itk
         XeKpK21uR96PkdnmFR9RFR4qasc8e6KrV2gzvGvEmvnFEqGf70NAxXT00jgonaPXH1yk
         DXgNBt20Rty/rbqiVqSDSSs+GNSQ18bADa99MsMx6hHvJfGeB9PE9h5ICmu9iOhlkb14
         kfeq89P3oUhijiWP2+bmXF1GIoRaEXV9eHhOQCP17TuSRi6KMAMZhrlWXQHoJW1ZvNRM
         4yBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272812; x=1797877612;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ckjW7hYRzHawxhp02ZUNhu/Yliv08FXYBKXjXgVEusA=;
        b=MmMoQ2pyiNcFviw9ERtOE+C3Lr40KOwY7zpZdF4Uzew9xMYlJxQdunu0b03IZgwJpL
         jKQw+VCLs/Hd3ukpkkhxNQc0c+cjOh7VwPeWDl169huF8XalUZEvfMFqKaUif6FdDL80
         F6l7rPg4ZoIArmFnONl8XHHdrykmN3u+YkSUg3oPngEQ2D6OyNbGcd5VkKeVUIHZeP10
         D5NH6Et86D8DtuWrwpIgkGO1HrOLs1aVOHtP9Ozx1LwqpbXTQyMbHOrz+SvRYk9ma6PC
         UrZbaz8aehblPr/lu8UNjvsT2rHqcBTdphOD+x+mlGY2SvZm5UQqISupZKg2UP6rUKEM
         pMLw==
X-Forwarded-Encrypted: i=1; AL+hErGj0vGFRJmxnVepFGFU2Aa143vUFCh2e89TRswfKHzZv7no/VDTyFtOXZHFy/jyPrJ4Jb3J5w==@lists.linux.dev
X-Gm-Message-State: APuU4Z+UNZgP6OhhLZb7x/B6K73XWePZQ1ANiz7gzO3ekdSh6MCQlCnQ
	2rIyYmNO/mV0b7eCmeFVzi8zYj0FdY+/XT7Lg84Jl5cB7YBanjEnzq5v
X-Gm-Gg: AZFdTZfWkjNuqVS1wHDBVzUD/yCIe2kC4Ve1D0B1+oaFRt4tbzuiOGzg24ZY89gwFBi
	viSKuFv98PK7vTnlVi97EImHkAJVgurqD5yHhL2sExcUbA56voy5dy9iovltqGDFsOHO2iR8s0l
	nBYUDnqc5gjMBBLWN/vpI9wHAKrN37yDyKUwHy4hh8Jvkh+fwS+JT8DO3oourq9Bu+BjrGnvmQH
	l3gqRZG5uVG50F3uuV1tuH8gSQlg6O4a3v7Qq2QVyo2xKiZTqONXbi4FY05ljxLoXzA7H4z9onB
	lcRsNOtJgzk5ff5FZdfFDYRKsCaifczEvMrHv5+UnYaVQ7DCMs5iiw+8u5ZcHVgcbqjzIJScCFx
	2g6IDeRGCZQqBRlWjvcqMdj7OPgLclm5tQaVEqurYxTj5FCaAR9rKW1GX2mBQ1iC71nrwKxiGav
	rbCId161Xf0B4O5tBkfhQEDcqdH16xQnl9djBczdOJqrZtiPlcjvAJ2N9EXzkTAdR0hxTtDKj2p
	y7Tkg3VnnHYC4MwsDjBunQCNi552MZv3ju6Loa9jLNUZ6czkAZaXGswBE0QnAt0ZUZBz7VaI1FP
	JvEFSOlVbZs7g6zLi2Hc3bBtVuKikD7dj4czVgNkoCoP760TlqoRfI2kEh93Po3yyFu730YthjR
	BgfuXIxVjZTnPZl2nIcXn19FfdszQ9DJWO5kCGJnypMko9/IqhHpiHI1djYvgul8=
X-Received: by 2002:a05:6a21:2c04:b0:41e:f90a:16d6 with SMTP id adf61e73a8af0-42341d1b25fmr6551248637.55.1797272811496;
        Mon, 14 Dec 2026 10:26:51 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.26.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:26:51 -0800 (PST)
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
Subject: Re: [PATCH v2 2/2] selftests/damon: support 32-bit systems for
 access pattern age
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:08 +1100
Message-Id: <179727156873.93.13303082590960872007.b4-reply@b4>
To: Enze Li <lienze@kylinos.cn>
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, shuah@kernel.org, sj@kernel.org, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261214081531.501398-3-lienze@kylinos.cn>
References: <20261214081531.501398-1-lienze@kylinos.cn>
 <20261214081531.501398-3-lienze@kylinos.cn>
X-Mailer: b4 0.16.0

Hi Enze,

On Mon, 14 Dec 2026 16:15:31 +0800 Enze Li wrote:

> Use _damon_sysfs.ulong_max for the age maximum, as done for the size
> maximum.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
