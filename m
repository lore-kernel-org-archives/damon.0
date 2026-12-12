Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091271;
	b=afwWrCZ0gnnazB0TjDdpFjbve7DXjYR+GdQU7ajwpJaPHebXrx9fogOKuE/+jlc2r3NY
	 XZtUziWgvP6csxXxY6HBhZXSmMNcfoLTVWTO8JJBnWZ7i3etvTlXGZtt2twtCxM8g7PjL
	 VU7W67l6/qR39mH26jjd74Kp6CCzbYAkTe5UpTjBjVYovlaMYaDaM3z/zMeGqI0MPnWuY
	 5L9NzvqKgVRqKwKHz/dOlCS5w6P73oVNE15XxQXogEEBV478Y4pNer6f1an/zDj/NSTjN
	 WMQBXts95YSb7+dnuftg49Af+hGhnKv7rx9+Dfg1/zsfUY6IGiNoGlzL+c3IXjvGBMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=9mzCQh9NyqoBqCiGSyVWjSkk5k5EVUQIWynkaFrTY8w=;
	b=UVb0d14Z5PVZK3q4OV8XGLJlSK9uQ/bbZCSacuz9DlavNIGwCuIqunQfntfX1wzo5hXn
	 FXCluR+Q4Sbw1Rtv7PiNNkpAXkvT0gYkH9EOW3GIo2rMvpjAeQsPnmH1OOwuhaYN5Snz7
	 GE7fUZgWClpivwJMIOhLK7WVG5ymyZX0exG6+Wgd5ndOQaEI2+afjWSEaSM12QdewQWz2
	 XpR6VQt/oxIEwDfr5NpzdDR2mx02i69/5Eg9Y/BOvh/JIRhUscFP0XUKV0P/rqQDyq3Ew
	 ixcnrZ57TQ8NtOBDNEmmY/ibvUxGvwGmlxsQs0iXzuGrr5nezlMPvnQPGO24vIHvbrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D3dNkM/x";
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF9D606A684
	for <damon@lists.linux.dev>; Sat, 12 Dec 2026 16:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EF9D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D3dNkM/x
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b426133d98so652415a91.1
        for <damon@lists.linux.dev>; Sat, 12 Dec 2026 08:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797091270; x=1797696070; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9mzCQh9NyqoBqCiGSyVWjSkk5k5EVUQIWynkaFrTY8w=;
        b=D3dNkM/xBDlrwSC+Ov+XuQ7Pgya7xSe171pZtIycRBaBT3sntU+uGMRExNfnRmDgkZ
         N4Elr9UhBEVr6uTScDHw86Bh2x59U/2hBuDuLKym9jqA7iQcohof2YVyDY+C1Jin0fnv
         EtaNl7OsRYvCcsNPa6XJeXJNwJ2gwJtx7bk/v2v/aOZx5H/XNdJyHdjR1lptFuL6Nzrv
         HoetXOeutRn8LvWoiqUb1pLPl3xBRENnftMHGLy904KwwRpB5/R/Z5/dhEopN2AEJC2a
         QEUtIAy2RDTEOcMZ9L8O2MR7AtCf9kGXdgisYazNyMFrmKzsyZvzCJFxS58XLYVFjQhr
         2sDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797091270; x=1797696070;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9mzCQh9NyqoBqCiGSyVWjSkk5k5EVUQIWynkaFrTY8w=;
        b=Ok/pofFw8pBi9SWvOk1Y5R7ymwlBTH6kq05sF6AJbAcHCrqOU7bbJKaDveRFFeX67k
         z5WHeud7HeY5cclEPLTUAZou0HJ8dm037HKSI0zgusw+fYDVplRxIAIRjCeKi2/tleQ3
         a67l37TSou6C6nr6r46+VDTorfTBIlzJEBeH/Y0+MCslb130e+D6OUGGJMtwLuj7U4dx
         jEX4rLPaGLpTvyu3xUQ48AV8+d6Cczoe9VAkFc8FrIRaihUDDbdPAmy2ASOGAEbhlASu
         3DvNWYuGxtFWmyHJd0JaPnCM8u3curCqTJZ+1JNLAgHnsS5XzqzGWlWTUaiS+/sTQEwn
         k7Kw==
X-Forwarded-Encrypted: i=1; AL+hErFf2bMQY+MLCsCJqUP31Ca7m17kNH4uTzL9FFVzz5a5BJUMpNw1S7kmfPNeJW4/65qXJnCKZg==@lists.linux.dev
X-Gm-Message-State: AB4q+uE0SBU47r//IxUl4OM8D61uwEDWepVl5iHgRdN0y80aUlMyUemf
	hQ3pj4njFLu2o5ehpCmFP5TDe+J6B1Vpk9XBDeF8qzIjEuQqh9n2D9Rn
X-Gm-Gg: AZFdTZd7/UiiqNJFPo05mPL4YbkYzS0ZdvwDYJ0J62Jnh6XLSeMaCX1MDfAtrizP+Qr
	1J0zxfZsk4O6BueZzQ14oli1bscNX8tWmC8i9qIYS+bfGL2VJ5oTBVQTQx5LK6dDIXEvbQvQSlz
	ilT9BaGLWIYkDmfrWG5VWCpioL8+DV7sOKFScOvFoQ9zKqtzzmKnROB8+Od2yJPONQI3ReBKwj6
	bVhUG06D5rFI0+gqCx0zaNwiZZMZvh8HWWWnvKI2BWpDtkjKRYloRf5VDktoKNacEilrOhF4Ccd
	vmowUncLp1FBOQ2cz8hEdlt+2g9dwKUhwyzkdMz4dWgHZrQ9WmEQeCo1YPUCA8ib8fSN59sY2mb
	WYfrEgwJzzeqrnttlmWccUejZKvZadeqygIMexCZnJvDLIZbutV0mp032y/5/wEZ5KzZ0L60n5j
	Is1TGxGAMjfSyem7Jdy1cWuDd+UmcFyL+DKYOpxBmBDNYBbRHahpnBH24v3KosrspC0Gt4hXIaW
	oURo98hyxMh5n7FyYQIpgHwZe4dztKlTz5PPufr70j9G/uoOH+F4YDW9JSL/GkecTyYfoVfGLCJ
	uNkFWFtx2TX6Y9DN0um4KCjyJ/H1UQXI7JaWlO1lL/8gUyzKylSAWOYpp3Q8+ejR9EFicQs8Tae
	XLYwIAMav8fvRXvX+KdPkgDHJt7jDZvO4FqGv7+DreeSjpDP8oIgDfJLuLQCS66Q=
X-Received: by 2002:a17:90b:33c5:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b8ea00fa36mr906589a91.21.1797091270413;
        Sat, 12 Dec 2026 08:01:10 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf00470fsm8843626a91.5.2026.12.12.08.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:01:09 -0800 (PST)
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
Subject: Re: [PATCH mm-hotfixes-unstable 1/2] mm/damon/core: use pfns
 covered physical addresses for eligible_mem_bp
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 13 Dec 2026 02:59:08 +1100
Message-Id: <179709114873.3.11840247103806270126.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-mm@kvack.org, mm-commits@vger.kernel.org, 
 Ravi Jonnalagadda <ravis.opensrc@gmail.com>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org
In-Reply-To: <20261209142639.87202-2-sj@kernel.org>
References: <20261209142639.87202-1-sj@kernel.org>
 <20261209142639.87202-2-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Wed, 09 Dec 2026 06:26:37 -0800 SJ Park wrote:

> Fix the issue by setting an upper limit of the physical addresses.  The
> limit is set to the highest address that pfn-based conversion can be
> done without the information loss.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
