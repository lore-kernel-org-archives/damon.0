Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986051;
	b=0swTUOU1Tw/KUxv2/hEB1x+c9XsuHFrtmFNMdH7zNRsnWFaU0dEFHd6t5bD9UWwM+aZK
	 pXZYtqNLCw5c/nIy+g3bgGznThTY7Yaf4Jdem76m6MzB7yDjBq6UaEACL1pEm+p6Zlikh
	 HdhZEAdzmF3D1xjEL0jIgioqpSZ+ZqaTHlDtGS0TH1fKzvR/DROCzZ2WbhEFmxnO/GGr2
	 8lWPTLaq68GdncYo2ioXfnxnNwXeu5ZTGBdPUbfSnO7LGK8gYsRpgR/suZfXGMjC2fnlX
	 JdkP6go0IfWiWk6DRopMYNTDCiE/nkb2ueNJG5fyJrXgl1Em9qSc+dpWboprxiFlyqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FKo5VKE5rbJHlgCwj6kQGCGymDVvPNfoPKSUwQ29YT8=;
	b=yeou3otmjnF1H+V6RUjtskxzLpfAuMCaZ2G0MhBX6ZK9A4UhUroxpD50prnCY82l5HmA
	 MOY1/IKanyiNp9YzduEqnobgzQl6IG6BBDC9z/NsaLhm99E1XbUKtful5t+nl9u02/y2F
	 Z4nO/SRf8iHmCLcXjmhRiXosjkBbYs9fw9ZzekXLTXEttHpraGt8K70rq94PScYoJFwW6
	 iiADr91FiXfIT3bYy1v5AldLkMDbUtNfZi3ne0LlZg9ufSnfH9i6aGWr4p+SFSPkqtUJc
	 MvJnLLSJ++Mtd/MxGpMpkiyWu6uNRxYb5pXOQPHXnzNAEfaFb1rJdNv6NzgPvznlOEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HR14us9L;
	arc=none smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F8A606A31A
	for <damon@lists.linux.dev>; Wed, 23 Dec 2026 00:34:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1F8A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HR14us9L
Received: by mail-yx2-f7.google.com with SMTP id 00721157ae682-8b8ff9ba035so5457247b3.0
        for <damon@lists.linux.dev>; Tue, 22 Dec 2026 16:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797986050; x=1798590850; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FKo5VKE5rbJHlgCwj6kQGCGymDVvPNfoPKSUwQ29YT8=;
        b=HR14us9LxMJu3lIoyEbfcY6SHZVRlybFZbhplLB/v7bkguNrbRThoA/BNPNatDBFgx
         NAKVEgeMMdEAFJcJKodQnDTe9v9tiBKiSGWCKGjCNTHqZdPNoBh0oCXMB8LoA1V2xR4L
         6hzKhJ0+SqaySAm1KjTphiVU7CpLMCn9tL/bbcFbhncC0U+JsTmT3d1iyFdB1evUqSRe
         g+DKsamALYAMEtlG4EwSb2uJlELVjzNVl6BglcrWUqlbN44ejfwrG1k7OYRMm7uM1fIk
         yREx3T7NiOC0r5AXC0ROGxK14lGQmflDlhTQPEQh6ebZvWWzwxy3KCE8gVKhdX9M0Gyk
         ewYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797986050; x=1798590850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FKo5VKE5rbJHlgCwj6kQGCGymDVvPNfoPKSUwQ29YT8=;
        b=PCiVWnHTyM+iqIwO7KalzFqPi3CZZ253zsQ2IlvP7mSdM8O4+OY/NY8bJzTDp53wyf
         Ic7avw7K7q8h79O5OMMzOAy+dn/Y/fEHs8wi6L4NtRX1vxTor6cX+6Rk7iemN5lpovl1
         EhmxqCAB7/zn1iNWjB1uArV/cxY3o64Nvf55PkXwSkcpqmke+4+Obq3dcqyErpAKubqQ
         SpfxbMgcm1YY/+oN4qCo4SWdOzqy6zAk0hX43OHwaLxpNqG7AWaIPyc+qF6UWIcz7Vfl
         dpJgmUbl+Y4CcLw+7Oa/bTFWoUKLPUpEBhxdgM2DSThfErUsOl3wTUzMJZCTHiO8adzk
         AXbg==
X-Forwarded-Encrypted: i=1; AL+hErFin4z1WIxb5yOWIfN86BBgsebruzrF8eSdbZuq3APNxR2ljWKQou7FzfvpiZSC1V1g8VNshA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEChZqqPHDNpCLcyuNw2Uyam/VK448EnxeOqXApwYlHGClASozS
	gOsCMsMa/CMP1poL5djdAFm4b5eb/A9bTDUv2HjwKLbJ5hpVPAf3hIE=
X-Gm-Gg: AZFdTZezeQxNMlHseYJ0fiSLpCfDxArG4lN+qiSuWwlHMT1CbnWMKoAYQfb5yF4M3MW
	OgAfdFJSAHFcob7qTzQNV9MLMwdmThNCE+NK+km5ewP56+i8GQxsG6MWd40jTtHEQJPrc2+fIm6
	mcDHyWafMJbcyv76T9z1z6uYef2eRPCli4WmwuTzlTHzv4OjfUIzT2SbOql8N7vK07hcCKX6Hu6
	rkMj/ZSSQhwxstPOllSXF5FrFB2s8ChT0GUiVQsuHfexfUQiUBJxeWehFvnNxhBoYUsu82YLbko
	wz2LzbqupPu0fGj89edrTMwfNWBmYPdOYpD5tCXn3gS06v0BouAVllj0nHlqGn3ChlOKV99pj1s
	4L4VU5wj2XeluLKR5zv4nb3schGlrnlI5eIVpH4a5dU5paeURsg9eIAtzkIjU9xGF1OgmdJsLsv
	p4+7ctLbPey5QeImXITEe/m85qckyrD4rT1l9Y7DFKBVFvbJBC0sPv8rAH/5TkwsHGfqpDhIvJZ
	qT8ogdQtaAyK7CyueRgwIozCQckBDoIfEcvnsUivGr/7H0uPobsbt8k9yY5r4AoGpnuOJgY7Ela
	xSFKikARi+tfLOpHKRIDtTaYSDo+Ls9LBpsUQZI+q5wdQ7MRaab+t36PGeIeX6MFEQLxea2ZKLu
	Kcte57U6fe8cc2B56hQ==
X-Received: by 2002:a05:690c:e198:20b0:8b0:b1dd:c096 with SMTP id 00721157ae682-8b9192bf303mr6926067b3.45.1797986049836;
        Tue, 22 Dec 2026 16:34:09 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:f035:d760:a593:1c71])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2efc9acsm54487267b3.38.2026.12.22.16.34.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 16:34:08 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2] mm/damon/core: apply non-addr/target core filters to node eligibility
Date: Tue, 22 Dec 2026 16:34:06 -0800
Message-ID: <20261223003406.99366-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220223325.111961-1-sj@kernel.org>
References: <20261220193706.65209-1-ravis.opensrc@gmail.com> <20261220223325.111961-1-sj@kernel.org>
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

On Sun, 20 Dec 2026, SJ Park <sj@kernel.org> wrote:

>> An age_ms filter can also describe eligibility when age
>> is expressed outside the access pattern.
>
> Maybe you are trying to explain why you suggest applying core filters except
> target and addr filters.  The intention is unclear.  I'd suggest explain why
> the core filter should be applied except target and addr filters, in more
> depth.

[...]

>> Operations-layer filters are excluded from
>> eligibility.
>
> Please explain why.

[...]

>> Route the shared basis-point ratio and quota-score
>> calculations through overflow-safe helpers in the same
>> patch.
>
> Please don't.  Please keep a patch to make only a single change.

[...]

>>  mm/damon/tests/.kunitconfig       |   3 +
>>  mm/damon/tests/core-kunit.h       | 240 ++++++++++++++++++++++++++++++
>
> Please split out kunit part change to another patch.

[...]

>> +- ``node_eligible_mem_bp``: Ratio of scheme-eligible memory on the specified
>> +  node to scheme-eligible memory on all nodes, in bp (1/10,000).
>> +  Only LRU memory is counted, in both the numerator and the
>> +  denominator. Hugetlb and other non-LRU memory is excluded
>> +  from both. Eligibility follows the access pattern and core
>> +  filters other than ``addr`` and ``target``. Operations-layer
>> +  filters are excluded.
>
> I feel like these are too much detail.  How about simply s/ target access
> patern-eligible/-eligible/ on the original sentence?

Thanks, SJ. I'll keep the eligibility patch focused, move the
arithmetic and KUnit changes into separate patches, explain why
eligibility skips those filters, and shorten the documentation.

Best,
Ravi
