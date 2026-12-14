Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272859;
	b=NgzmZ+fnGTgc07sXpCWDQP6lGriA3UgAV6W2WUvjDUrXybwbC989j1OIxV6Ns8OaOEd2
	 cYhIFkDjOVVcoHSA+pH2jfqmUkTAquYIuTwx9j72OwNtLj7qKp/Tb8NxS0xh2bhcyrzmn
	 1+lIxgi8CWhh5kdq1hKDss2Ch3Th7gJ3IR6NZrP5Howip1CbP4tCl3E2O7idcZtPqGUKM
	 DjRrDbGp0+8XmrDSDpTtFoy4T+rg1Ysb8FznE3DR0X3U0FyHfA4nOCas75r203CK3Lj5c
	 WajSSsDGaVjWvOgkc9jCuhli/e8hQ8xdGok3xkm5xJi5mXQUj8E1t7XCX+4P+H9H2iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=DWiIscwh8HoiUKNnh0DRG488kz8ooS+ELQMyipWaYE4=;
	b=KXgT/hUSEFZTl7fTqUGbCXoLEQYf4d9pNTcLYXZzJ0Nrg1bXGOgJzKlN23/B1Kblop91
	 fukNM/2A7yXvt8DkOUl6T/Jvkou6OLljmEtK+wsGqxe3XLJ1D9Kl+dNyFdICUHZhvLM/u
	 SqPRwgh+hSR+G7BMMXe6arNRhQ5zfOeDnxQRJnIdHCPZNDrk2cZ7TJEpFSs54okuPy+OX
	 /MsugTRz0zYESp9g9KZyENPZbpzu9gFWlMGjJQbAJQL7sJUD2L/qA9dYeHT16LSdFgz5V
	 2Hx72Eq1XGqbuOJRiMNkyeZHKmfiKQBfdC/4M+YIMZD8Of12iJCwVRG+W4aiqy2zbcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KwzYFj9F;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAE1606A324
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 18:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADAE1606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KwzYFj9F
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2efb7c0225bso7630975ad.1
        for <damon@lists.linux.dev>; Mon, 14 Dec 2026 10:27:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272858; x=1797877658; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DWiIscwh8HoiUKNnh0DRG488kz8ooS+ELQMyipWaYE4=;
        b=KwzYFj9FAaGWeVRXeZFeFMOX7j1PTPT1XLP2UEhywVe+JzyY/hQ0lRFRErkVbpQZrx
         W6eCpDOO/Goi56R+7EN3WR/rJBAzI0CRh/Agm8ygAmU2droqKPOITek5KRqYbMIZCKvk
         vRko3qwUNaPfJ+1wiwcjpNKaPoSxhBt5TxNHX7ua+6r2m2/ikkxHltPRu0ce7U2hBkNh
         QEVmluTmCkvm++w3ZKLUi+NeR+QNO3UaZnsdxrRwtMl60AS6tpBnYYbNleP8pORKHlQe
         z5WYo5wIKYUEqZLF0wUrALYHAV38OVlupPCynX0+Ufawa6T92ugihJxJNyGauzsxJcqv
         aHqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272858; x=1797877658;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DWiIscwh8HoiUKNnh0DRG488kz8ooS+ELQMyipWaYE4=;
        b=iHGsXaM8YRzFWnMa7MmYK+PMU4XPCNW+W/z1AmZbCBWSxR2CLryB8ZtfMCM/c1ceH+
         ygTjf1hXPH2VLaNV29HhbQK7rZIJfjVEaa9HaNkTmMzefuL86B+11MEcEDBVxsCij1DM
         1VOdlPBOQ2AQ4TXqbPfO/U4ubs0UHFu8f+mkLHDxDitdGXPFnRfu7u+c/4yNpX2WmL4D
         xKGZvLIY0UbDFDeuOq7PWeO9Hv03+3YO0ChM6pK+RwgQXRreAvgz6GJBDIKe0OzwEdQj
         9i3LuZIAczOn49LvQcyAAYoGPaFDhvOfpEqSXImBDnLMbZU1As+bMbL/qhGA7Ga95DgY
         pzxA==
X-Forwarded-Encrypted: i=1; AL+hErGukfDEGP3789iC8FwXPtjIqgNXfV83YT8hHJYT78dtLnXMjXZxb5CEbrwETmYbjF41z0tRrg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/OTuwx3OzLPpxOOSKQbllcTC2TZ2vQAlNwnp91TfPJBw+7ic+X
	+b1Ev9KmsXsXgDYQ2l4OTs9zSzL5TBEPXWIILHRH5MEDOkRFi2DdE9aI
X-Gm-Gg: AZFdTZeJer9/SktGtEDyHK+OP2KdspxpEc7w5BYUU+sZKrR27MbbIIl+3Kb0up1MSln
	NWJKRe4T3DiuHOh3DIudOwpCyj7acE13yIxbBNmiq8NmqofMoyr3wsi98uTYLu8UPGi3Eqce3B5
	aZz0FlHJUKLkuenAJMrNht0+RwZBZeGVq91U52qf9vWF72M6EDNFIb8rincwTTRdRUrfjuPCh7k
	KTnz/oAGAX5ZWZU7ouE2rpcXKtTEEUqf1sV8hCNPx/ZOV6zBxdjKGBP++NhJmXR3DeJTI10bqFp
	HMGO0OUD/g45ntrrtoC7NHIzs6CRmKp5lfsxUunEaVbbroNAHD8B0lnFJvK9SpnbjaVD3rGdKg/
	jrDxqLWSD5lVof915h44UHaJXAenYIaV+CJ4rSkLSHhYkDwB7BLb1ANMuQKdJHNkLt+40cHcuUH
	XkX1qm9idNeAdTKIR535JTLFwnI2uH2bAbOvUAegu8x3h5uxc8UlFA0Q8DCcS5a5SucpLVW2gzC
	PoEZn3s0kFqP8aKdIc8bOal3rvWKMaehYKbU9/6SfM1BSAMKYYdtix6KmySNaLpg1pB3oYnUZoh
	Y5yYoR3OjE8ong6/nkBAPn3qSz5whh7eJWwKhBsk060RGhG9jgJd5IIj+0xEfx7UHHdjRMrxmtP
	F+nH24PisQXMo2xTbcZEBPbvJ67twk5KT5uD091KjkBH9Yze8BWbijOiGXdvtIg==
X-Received: by 2002:a05:6a21:2c03:b0:425:6871:4846 with SMTP id adf61e73a8af0-4268b424a07mr674750637.28.1797272857972;
        Mon, 14 Dec 2026 10:27:37 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.27.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:27:37 -0800 (PST)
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v3 3/3] mm/damon/api: clarify node_eligible_mem_bp is
 access pattern-eligible
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:09 +1100
Message-Id: <179727156959.105.12170670520961034462.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Brendan Higgins <brendan.higgins@linux.dev>, damon@lists.linux.dev, 
 David Gow <davidgow@davidgow.net>, kunit-dev@googlegroups.com, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev
In-Reply-To: <20261204234637.93274-4-sj@kernel.org>
References: <20261204234637.93274-1-sj@kernel.org>
 <20261204234637.93274-4-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Fri, 04 Dec 2026 15:46:35 -0800 SJ Park wrote:

> The node_eligible_mem_bp is for memory that is eligible by the
> damos_access_pattern.  It doesn’t count DAMOS core filters.

Thanks for clarifying this.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
