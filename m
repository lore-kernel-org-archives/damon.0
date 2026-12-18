Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576096;
	b=Xb+TgkrDIQl2ESeVZOkl5IZv5yfuVCH5UqEJVRH89ALvT4GuBlHDNa2K5gKG+KiihB8j
	 4EGDBK4PgmjGXWtr9eau/m5MwLMJ50mnGe8XOyNWwFdsRxFm3z+yX9iGa6mMfsp/uZBcA
	 EpaNn56nTeoB2e37d30QMyg2RtU9PgLpWGQBAus5dyo+SjeivhEDKN4Srwwxfo5lsHyZY
	 E6egj4+CGtsuPHySQ8jASECt0AwOsq4aDVmzEbb2+t36cGgdV8aOneDwA0WZuEFkje3ai
	 t3GhydUpBgYu1pTbFethRDoOZ/lwUUWFxx/bl0sEjqoxPREQmAxEVz0grK8PL+hWYrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4mqf4IAP9H3o3iksBukLHCOaGJy5b3Q156xVUNseO+8=;
	b=vWF2v2ilNaLJUbauL+6Well5x6ekzlRsJabgNvom2JfBlYrqSsSQl7dezA2zKCl2Z5AN
	 fGEjzMomkXxSxJu/iJi23YfaHLzDwCZ1Pe6twJs8HRG3SCcZf3g8dKZWbp4ZGQl9Em8cw
	 ZbmDVKOOxb1YaOcSloLTsBdEz5cOjbxTLh2cokDy01BSwunMG/7j+eb0r7Ml5QzUJxkbB
	 3k8NHj0cCYEtiftxP9+2x7q4O1v0KpSpjhp6VlPwQIbSJMMOmDBY2wuka053aVbgcjOvV
	 k4si/WEOP4Ag1YYiiwQuATIBgAcFhjm3AqOBBr2AqUeg3EWp+NMEUZDWwHLw3q4x9YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z5YanWL+;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83A3606A68A
	for <damon@lists.linux.dev>; Fri, 18 Dec 2026 06:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C83A3606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z5YanWL+
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b7aeda37d0so6468357b3.0
        for <damon@lists.linux.dev>; Thu, 17 Dec 2026 22:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576095; x=1798180895; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4mqf4IAP9H3o3iksBukLHCOaGJy5b3Q156xVUNseO+8=;
        b=z5YanWL+F7cpMj9ncPY/9vmiicsCYb5YfwF3gz+ZBVHYVDG/RbDGl3gTClq5+fNKv5
         hBTjMObXcb3Jv2ODA+VI6+Q/wiYUpgmPAB+07L9KN8ZueYQbKMYNSK191DYAZvGABV9f
         7i1akKl8+gl5wf6JrWv4JZXB3azlPY/AQHna6Pv56P+U9C2Ltfn1wR94NKIk6/QAksMv
         146utm7Y88YG/gosqYG4LxtcL2Zs2+uLzBQvV6UGIchYMQDUibXqVMqU+NhxC7+++1Z5
         dW2I9pAeSa0JdiiPpMzdpylqPUDOAtF22WkrxQvmKXWTHRoxwh/9LI/i9v7Wx2VgFTAj
         QEtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576095; x=1798180895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4mqf4IAP9H3o3iksBukLHCOaGJy5b3Q156xVUNseO+8=;
        b=SmCseMUTd2iEm//IjkgQO4WLL5DZfjyL2dbgByfMgdyI15xbkdRjnESOeHCl2cujol
         dlwyyzDaX6p7MpaUlHFj7sVQ7bUMiONhVGJH29i6r6+Eae9MkKv/6kw21eTr1giSgjeZ
         8do2RFW2d91eQBOC44vrhwIBb/00piVIeXs5I4MXxaikhgJriEH7L8WHDmFB0Y3F2ahB
         DkkPWSI2zn1FyYfow3Fq4SPkcgWspmIR8BFrOg4OlmM/yxzIyQxiHZ+0yKVfbtN6H3SY
         Aw7j+DPJfjKEiGM6+s3Pv/eO/j0KjXskh6XG3xlrRbDOUGMzECQnUItpKjOGqnbXtXNu
         TSZw==
X-Forwarded-Encrypted: i=1; AL+hErFXJfYWW2kT4MVem8qV89nOtybZyODhXxPrqNygSzJnn1zGvwYgbec/n3t124uM9aDcaSE/ww==@lists.linux.dev
X-Gm-Message-State: AB4q+uFTF2lG6xdvXBthhcXlPWdgPXSgo81xl+AdT2vRfJ3DXv0EOV3b
	Zc+QK69O5KtRSNzRnhQKXyk55FVODJkN7cNhvAd488CRqyhZI9SZ8ag=
X-Gm-Gg: AZFdTZcI2/E81ee6wvPpPk0yqpIBSm2MfzxXNTOBDsiNkFhmPch+W8JfrS+MVBQqN8f
	bxsQg0FDH/0V1mhnCsvDhnW8rqezwtql7liiEIlH/bH+Bk3saHRJMGFivQ0mnpR9zb/guawEr9o
	+XZen225kn7VZPC3X0eFRBsfYWYG0HeI3svxjf/od7iYLXsQ1Hao3YUgTzTSHeNldB+qkKsJuGV
	qZzxrQQwn769+fH4DrQZHVV2q7jncOcfu1rRkZsw1kEyPuBKvbJule7BFBLSNVgI8FzNHZ7an+k
	OWcXy4A0MaSkBVxKTusfBo8wy+xIjsV8+S7/+q1/JiRzqV4SPkU2yWhXJ868+P9dVEu4pjxn6gQ
	p0bC1HD85IUvHQgaNIGz0QV9shpW/gJ7oIIwQyzw+g67y2/m1GT5dqhpb65462bxyvmwxmfnlH8
	O01RsKLhqDaSDlV1HRdnipsv30MofOF4AI3eBcrcqWxu+QNQmBh3f+d8sTCOUkfrAD0Dczgmh0U
	bTWWoiYSILLPKyZ9j6MkJlfpzKJ+ihmzRHzX9/ClLsw5PqjMbSGBZ+z63yzmscQBtXLypxihXdg
	SH9VY3D4Bm1bMpoEitjOl1iJbO5eeSDwiwr0mPIr0+3DQ6/4gK3C9gki/zCzWdLf4RCx2LxA7Yh
	Hw2ZHI9VYViRGR/R2Yw8=
X-Received: by 2002:a05:690c:c3a6:b0:8b0:f0cb:80d9 with SMTP id 00721157ae682-8b7d89dc641mr13264037b3.29.1797576094912;
        Thu, 17 Dec 2026 22:41:34 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:3035:1ebf:d76a:711f])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7cc5acdf2sm28142697b3.32.2026.12.17.22.41.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:41:34 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	sj@kernel.org,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	kunwu.chan@gmail.com,
	linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v2] mm/damon/core: add damos_quota_goal tracepoint
Date: Thu, 17 Dec 2026 22:41:32 -0800
Message-ID: <20261218064132.52633-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217160343.4e3ffc35@gandalf.local.home>
References: <20261217205838.42752-1-ravis.opensrc@gmail.com> <20261217160343.4e3ffc35@gandalf.local.home>
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

I will use trace_call__damos_quota_goal() in v3 to avoid the second
static_branch, and also format metric symbolically with
TRACE_DEFINE_ENUM() and __print_symbolic() as suggested by sashiko.

Thanks,
Ravi
