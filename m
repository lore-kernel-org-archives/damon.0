Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.202
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795932514;
	b=bpTfA+G/jkmxSRb2+pCIs5oJWltWaDFRxmznSrP0T7CZz69NadxE4xfJyS6cCUYbqsWI
	 /Vg1rjQRjB6hAcOB6wKPzv4wuiQY8F7GlheylvphMiFGAICO5aPhkdrWvSVcKUYEvEEAb
	 PY4UZa8AZv91Jbe/q5pocz12npsDsburw1+Th+vKd4EksGPGT3mEzJ/wR3c79wBnIu8i3
	 aFfAcuNnCYNUgGvHvHN/LWaqw+1MYLXuKEHXcWlCSqTXbwm+L/rQ+a9QqaP2AgbZsnO5r
	 3dvlufhDjac0jEujgfiodFy6MeSNUDp6qCX+VcYtp8UItgbtI/kJ8tdT4Rn46DghF+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795932514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FMSGRQh/MHfZKoCkFZQznb9H3LD6wNh3hSZnNSJyyCE=;
	b=Yoqz2rO84ws3uNMPClmx7x/Wbb2/nYgvZgENqq2CKFQcr2fpSFPmUqS6EbJxJuQfvp2T
	 UIcmcwFyBqtE5PtTnEucnpvjR4M73l0sbH6zVM7V+wv6O06LaqHiDO/PVD8huY25AcRS8
	 K24NYg0Vc8MTzmWMgNtj6pFwYUZNr0bo8gy49AC7PCwl+BhY+pY4y5ixtIwfi3EcmoAF3
	 iA5itLpmLxPpU4LP0rE6hvPutJXJCkb/edcm6DYynFN4k3piveOyxUdysWBSQOZ1LBLpm
	 i5Q1UG1Y8zV9mlGH/3VxxgMKXOS3OL8aKxS2x1ftdP41zYAPXFhEf/uKnyEvlBvbBuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJMC6qpA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.202
Received: from mail-oi2-f10.google.com (mail-oi2-f10.google.com [74.125.231.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FA77606A31C
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 06:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FA77606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJMC6qpA
Received: by mail-oi2-f10.google.com with SMTP id 5614622812f47-4b94bb43008so1162614b6e.0
        for <damon@lists.linux.dev>; Sat, 28 Nov 2026 22:08:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795932513; cv=none;
        d=google.com; s=arc-20260327;
        b=B9yPjsb7sbllA6RcPwl+HxBF8CwdS7wVJkSgfSZjCQExnAhSAGIiDz+Wj4lORgLjRf
         ao+52uPg+UfYE8V3fH7mFdRaL1fbAj7LQf/MkHpNDFskqolhX1hGkxebX55Uk/yU3CZq
         j1tXdq9dDd8XMqOSgUUsriNRkgSWWPempMiXdtxu3VeeI+kRIWGzZ8FZ/F6HjHNv/cXU
         K+Z4bzLdbD56IRUfbuOfDwufDEphwRFZYD+Md9n7APqHJoD3nqtn6LHEXIt9yPKZxNH1
         Xxj9VFq0VeE3V9BNMPEo2y8wXJaoig00VtnMFTgQV40tC0/xlEynxHD+OiCUW8Nl4k0d
         MqyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FMSGRQh/MHfZKoCkFZQznb9H3LD6wNh3hSZnNSJyyCE=;
        fh=FV9nvAJ8SDq5E7zw92+BTTiWi06XfsbLKiNLNHqavd8=;
        b=SXDJhwZa4TipUkrs61BLVPHbHL8M790hFaG2vmg7DqLZKrYJ0hHb06ibINp2ZcQvWG
         EZKIjifbMYhuz0YqndqAZfnnz8mv5fZTCrNADTnkNuXKLsm4vUCvMqX65EQ36yBl8Jt7
         89SIWdgvQDrulYfXREI9wxTbq8RsQsVBHEb503Y2QC23Vbs8YAgvM5/G4/+QtzjNICEy
         H4XQpvMl80G5MbJBmMylXRqMzw4aIJqVOFAlSkmygQJFs8LgGsfae1QzEHjb+4C3pHdU
         7vKqth5v84fcQihbccfyjZlkSZ+fYbDm6+Ma1643JseKS1iPYziKWd2DNWavheh2vHB5
         15MQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795932513; x=1796537313; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FMSGRQh/MHfZKoCkFZQznb9H3LD6wNh3hSZnNSJyyCE=;
        b=NJMC6qpAx6V6haZTssWbTD15j9/Pyi+4z3lKSE0ikqPU7sp8/SK4lZwt/vGgYshddq
         a4gBygg4WO2mH2w0k8jLelnuSKc8031c1BXb/37pbBa9R18OGvRQgqc0MZ2QgR0uTxZj
         qm8MVWkBtLIpYpwY7zsYiymM0ZvXzMO7vOzSfRCr6ACXOFWw5F0n41dQLc6CtOd8YmiC
         LyUsWWKxgtNHZsdjaIXKkMx7grhc1zdYFEJ9QF0ZU36YpYuULUpOqByfALYUBB6tFk8W
         ltXFEG65KkWnNOC82RcEyMjGhxpmN5LfsXWUbRayrEQSRydY6vlDLv8X8pqk9K92dke/
         7Shg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795932513; x=1796537313;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FMSGRQh/MHfZKoCkFZQznb9H3LD6wNh3hSZnNSJyyCE=;
        b=tA6ywBA4M0XQkDRtQdC0dRhLFSkYeJAxihMcx2+p+jZJEM/j1nwBUx4fFW0/5HvPfD
         K5R43ai/R5IuU/kC5z/bUPAO901mZuGJ1fJGFyHpff8Jng1JSnVqyI3TKGYBjD0NtrKH
         cGBlx3rFawfKWdmFL141flurvQYz/yLhAw4AVfJwk0rZ8k9IiOrJUyZyJkMyY8WIQy0F
         z1d6y8wqL8HzzzQQkdjegre5I67Bxt9OC1ZJan1cdQYgmk6lfbmwnqC29MICJKLFS/ZT
         FHTOw28nKfr72LP52ygSfYCt66ywY5wA7/nhqN5iVvrVle27+OXU2VKcEYXMqiyDy7gp
         aUQw==
X-Forwarded-Encrypted: i=1; AL+hErFkASvWv9+Mxgjd8TwFIwQ0hyOd2YBgcQ6WP4e2b4eAAbNYOPuci+DwrSRZNgl/SfTYTOycGQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9LLCP9RezRMVgCLRDouDLzmlOyM7ev9Q7O0j+HrejktHKURJaQ
	Y1q0UhRu5HgYsyi1rFmgs9aHoUbKJXjy9vV0jqKcv1lQQjO+3EpepcsbX1OM+VyZLPeSrVUtLDL
	J2icbISh6bwrT5iB4/+jfrJ0rj1K4TG8=
X-Gm-Gg: AZFdTZceITVe1V5QNbQoHDndc2x3Wzib5/hsrGA9SdKvpZB7ypKtBAWNYtCZ00CD4oF
	wThWCt6pOPwq9CB2mHRrenYhuE6nzmPLN7/1bAF4pUHMwQ3u9QnrNavX8d6JD3aQdZNrpTKFRrr
	I00a4F8YtpnCPVf+2hjrOPDKwm6QGhM+eX6JpjDS6oIv365HpTvQ+KkiDU6kyQLY+EjCkRpjYFr
	643wnTr9gsR9dkCA8F9S5ahVCwMeHCJEg14elR6ra5V6+oQEo35CpeN1ZDMjzNHs1rYrjU7cC/e
	FenfCxvlxUjqghw48Iu7tM//em7gbL/T5NLtQWrcAvw1zpPpFjdVLwVuY1bOYZvqIwzu5bDgxYu
	RgCc/eKvIedp7+/dZovJ2e63uHNLFNkOva3rInu7P28DCC2GgPindPLTNnl9FxIjpTx/zcstOax
	8vupvkgQesBi3gVRkdbl1Xf+CSx7X60ZQ=
X-Received: by 2002:a05:6808:190a:b0:573:5cd9:3111 with SMTP id
 5614622812f47-57a06b1eb3cmr30543792b6e.9.1795932513216; Sat, 28 Nov 2026
 22:08:33 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <91ff543c-613a-4416-9f34-c9efbfc40bd0@linux.dev> <20261129021912.158977-1-sj@kernel.org>
In-Reply-To: <20261129021912.158977-1-sj@kernel.org>
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 29 Nov 2026 17:08:21 +1100
X-Gm-Features: Aa3M54rQrlsp4AwiXxQ_DCNdn5sO9hUwC-669cQUy0q-tN9qy663YCzdyjNEU-s
Message-ID: <CANOyQmGqdxUNgPQ7reEZ7DCVRGnJP9MtVp0RKacpsKS92hKfhw@mail.gmail.com>
Subject: Re: [RFC PATCH v2 1/4] mm/damon/sysfs: define damon_sysfs_cmd_name
 type and array
To: SJ Park <sj@kernel.org>
Cc: Enze Li <enze.li@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
	linux-mm@kvack.org, Lian Wang <lianux.mm@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi SJ,

LGTM :)

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline
