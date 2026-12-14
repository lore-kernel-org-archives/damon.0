Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272845;
	b=pPhJKUdrAgPlV8C+SDrbwQFniSXVuoE9Ta3kEnB/265abWwjSeIj/9X5zrMro9IRukEI
	 9u2Byw922v58del6Whzny7VrGxVJabdLSX69Dsu2Z++Eqa6DPOQwvu2F4vTNXxcXoGgY1
	 Gn1+Mnh71fbXZKQ9HGBeigvgDgj6E2t2qmQoLlT8225uDGe7UoQX65MgsYcXEuxTYwIj/
	 9ePTnP/SyB0mhiI76PAhvS7/lCW+8t1VAcz8D1ah398qCn3nDpEdtAQAmQpgs4tNsrREH
	 4hItz7Qj1ChWbdZlPD2ZnSEGOQVC7kLQL8qYia8Gk4D0NEaaFmFpG2K87IPC2efpSRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=1fhn0t45m1uP5zGpiogvuK//4sCal3Ec6S5/ABkDKiY=;
	b=HNsjdBv+xsixn3ITJEeacWw4X0Jw4IcQhIulvoDzYF0lDSZSCQKbIUsp/fyVe4DbaZEX
	 RLUxySFCWUlyqqe/IJUKk8/tPI17qNRCgK2SbJPbqJhrm+H/v3Z0xtvm8rNyWS0qcL6vw
	 P72tApJKs6QNOzREmupwWnxfSx9+mLTWqg9UVOYxTXv/16NJE/GbAL7z+SkqDqX2SUKqT
	 LdoTA9e+/BI499E6k4klF404Aq9iurgg6aSYV+rFQ59ixUqxZroeLjxxxSy1mqUFleR22
	 BfWUwk2oV48XgI8FVzJ4HiDtdgrT4e7rTxFSs/Fb7bYCUhpYEQCuvuIY5WQuBg2L4+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jpVU7yKi;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC82B606A321
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 18:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC82B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jpVU7yKi
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f19728fa01so28941235ad.0
        for <damon@lists.linux.dev>; Mon, 14 Dec 2026 10:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272844; x=1797877644; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1fhn0t45m1uP5zGpiogvuK//4sCal3Ec6S5/ABkDKiY=;
        b=jpVU7yKijf548IhvCGenejVEhuhj3e8O9WAcGJeq5KClhUuZ8IHouTQe0VTqXXh85I
         azuvF98bx6YK+wsgCGAEb+llMaJelvH2AdHbIULBBKhiL8KXSIG4f+mgObvFsX+JsPFZ
         F6vhJtlst7LBSAcl2o76W4P8iOpKbUJ1NePRFHt3jU8sCOf65rB4ALB6GrTF+G2RQNiY
         UfFr245tmSJHYKeJzFj2kEcGGeZRuYU1ozrKZ1LtfUiR73SeJKG9QAktFNMf2AVgTx0x
         3D2dLXFcHQHqqFK+NsnLQqLtlj6o7Jy8YgF7ZohfJJyOB8iKlfra75ffde2rtU3vLJM9
         IysQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272844; x=1797877644;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1fhn0t45m1uP5zGpiogvuK//4sCal3Ec6S5/ABkDKiY=;
        b=XM16hpS20fxLjltHwnEBcEzFNC1f0HLFg0xtIB0DbHXN1kOkhvTByaW3Yr+gcJSzQE
         WA4+SBy//IQ7zjyI/YRP22tl6UI1ijLnry0uT2+NGINgLgFBMpE4Og2BtZoEsf6nroiI
         cXlA2zRGkM5npi8Yz+JXJghTyqB2M+ECzmM6xHL/mWCQvT5E/EF5dxdnszoxxZgcBi6z
         O4j+SADxQCRiaD35UlG7BkBzQrEjsm/w29Z/zjsreTny1BV7gUMXIMAKcbpz4eaaKNt+
         OOtQ38hGQXFqnY9qNzyjmjy5Lx7IfnSJZ3QIukbeH+1Tp06iXl991vu01Rfl4ARj0Ob4
         tLTA==
X-Forwarded-Encrypted: i=1; AL+hErGAt2+VyyPym/r3ET8XTokOJgXAz3jY7hRwfJa4oi6aZu0FFh3jABKkhpoSYPBOlmMeO8u8qQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z87TYnsArvkVBUrDLs33nONpo6Y3xrO5ke5QCr6t6qXVAblvhG2
	AKjuYvHJhhddaE9VsfxxNjLsXrpEjxXUTqizkckdZRrmasM6gJaOHKJi
X-Gm-Gg: AZFdTZfI2todkLz49iVAHmHb+Fq4Z1a1xOAOOcrNeou/so1NgLA6Plpl7pKwogK8HP0
	B4pzVVlvq5V9NF3LAvS3dGTPAL2pJQa2yaV48OORpH0Enam11EplG4nHAEJzduYPh51bOHfS2Un
	IMHgxu6Ur08/5qSBfyw2b0Y0+LwIh5+4hffzWIQ33Frhdp+DjwRYugAY73WlJvSVAWLGOrmessS
	BooGedOTPnqHXeapMmLzLyKFrdzkcNy507IQT0iK5Fw/9OCe14VDv6JEdvIcjAx2eLWPF/KWi66
	nJtMJe47pHXHamgtYRGSwbBtgIMeMpseJ7fhK6WLIUFHVEelFdTuARxvLZ/j43MdIRpChcUG7xr
	ATOKHyA5V0yzh0IjwbcqTVJ++Z6gnNwltMzRtiUl7MHkI9kOzrSNJ02OarLsoqQnccIVmPG7e25
	lgSV366HX7ufaazYQFO/Q6FDlc/ZvK8JEPBwTVaEuxPTP7GCR0v1UITPDACk9H/N1BCV9WQ/vIr
	cNRObnAkpNCZakR7LsqrH4D2hgSDCDPWlH41vmydsfN4K4AYr4pO1V+QMaXRq/Sr75AcRp7FmuM
	WTcAF3AwH6kTpSsPjRRE8pUJEWJMOF/GetwiV5t4B8KerwHNbqUyv5b1InyfE/G+nUHlBAPwqaL
	i2UZ9KnG1SCkxjmS6CrgZsrG/exgRlq7ka6vUPEw2Ba0vOI9iyP5TiIFSHj77EIQN9f8DJZM9g6
	wxMWODbjk=
X-Received: by 2002:a05:6a20:431c:b0:41d:bb2:654 with SMTP id adf61e73a8af0-4234181518amr6165535637.43.1797272844141;
        Mon, 14 Dec 2026 10:27:24 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.27.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:27:23 -0800 (PST)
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
Subject: Re: [PATCH v3 2/3] mm/damon/core: apply damos core filter in
 __damos_valid_target()
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:09 +1100
Message-Id: <179727156930.101.11108558616599302603.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Brendan Higgins <brendan.higgins@linux.dev>, damon@lists.linux.dev, 
 David Gow <davidgow@davidgow.net>, kunit-dev@googlegroups.com, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev
In-Reply-To: <20261204234637.93274-3-sj@kernel.org>
References: <20261204234637.93274-1-sj@kernel.org>
 <20261204234637.93274-3-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Fri, 04 Dec 2026 15:46:34 -0800 SJ Park wrote:

> Handle core filters and damos_access_pattern together in the central
> region selection function, __damos_valid_target().

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
