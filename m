Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015103;
	b=h3E4z9R9Y1UyBcN6AsYVHc/xOcZbs1Sk3JqdegC0rHmcwxBrFZQIB7P9OzjdvTD0WAIS
	 1Fn2fyUJdNnBkbXVr9919IquMcG3CsjhhDTrZ0rw8I5iyDnwvkHcyVLL5tioxKHhVWhJL
	 y4TjHAoBrnN8AKoeVhRxlW71a/n2gdfq0rqN6hfHA3QQroeShIdDx/uVNCw2Ht1PmoyV3
	 p/qIaJaMdxUAwJIhP/h2tQByaurPoBh6sFKqLcYF6fyEO8fPtUPwzD4FiI0MJcI9cAMIQ
	 8pmsxAO96mN8NqANQOj2hVAPTJyXj9jvipI+EeiqZ1ftkcsiERKUlXVH3ruWjovdNyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bAAumjJnXz0bf81L5fvu7v9lRjlsdRD5BkUEtJUMT7E=;
	b=MMEu+zzUfcBuHItFV3SpYawRxzDRBNuuy5Ddnf7whwXSnLs9KxnlCh32+gzcgn9CwBog
	 8Ios1olBcps9Ic3HdFtugbbEDiTsm+edVaJXhhs1btBsw80XIQCzPq9djCvrGc4HKZHUq
	 7/Gxq7awwIMzyApS0s2fQmYQmKfSnUEiB9auVylcqYEoTvCwwcwK3OxXJBJFRI6Tl6rEc
	 MMLyojMFtJFPm6mi50ID5/S+0keXx36sWnez1MxayBI6mfdgXBLXho/ABlC/724izWl2y
	 y79/rWgU4N5sFki1UO6tnN4hOmzvTFTbYLFq8qj88N9BUI22MHDB28Zy2slUnLgMsQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZWriO9X;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C4BD606A31A
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 18:51:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C4BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZWriO9X
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso622641f8f.1
        for <damon@lists.linux.dev>; Fri, 11 Dec 2026 10:51:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797015102; x=1797619902; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bAAumjJnXz0bf81L5fvu7v9lRjlsdRD5BkUEtJUMT7E=;
        b=MZWriO9XpRWKXdnDR9zvL0H2OmUCTvhRdG+qbpCRF5zu7/CwCjV6RWhbN0yTOa1spa
         8UXGB2iGbSKRCI2rRSnhLL/BqC9EXgCoahMN7vMysH27wRKz1dhSJD76qXCRxGPnKPmt
         lWi2qrmiiyfItJmg7N4/VjLZKMQsEae5yxxwzT9SbxRdtUrZ7ppwvW6z87cvnekOBop7
         Dx2AQB70lhLTfIkvXqko2xv6H1UB4t0+/zmCpljIccHPSEc7ijmA+ToktWtHzDCjUx8l
         FrFHtMpf95GSca7woN8tLktFgKH1i942sx1/wYbs35zfMLjG+v64ccYI6IZjfbH5ylG1
         BEYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015102; x=1797619902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bAAumjJnXz0bf81L5fvu7v9lRjlsdRD5BkUEtJUMT7E=;
        b=AcughQivlqLDYpEDUmFiUpQmqwnNB+u40hQoft0mjmbQhTnasdjo2zKRPagIfk+T9P
         dfZixDtjkHf/0KdMhlGBibctu/Qy8xLv8CcUfY28sc3LYfXIGBL32e5Ru7jFZ1xczf5H
         5dGw/1rAPv3MaI23K5QNlzBT/kjecr0byD7ev0dUSn5GY/MBwPJHePgAb7+BzPGCqmuR
         CNWJHQqbR7QgWpxTSqWrMOlH5HniJJFAjp+FnQFDPrFucQP5/84n0uaX5zSMmIhtCJTD
         0QGTxu5e0XX2/ENkBkzV62wwy9kCMejhIiSSoHfPOyFrsa/tP2w5Ow6OsSKPVR4JQIFo
         1cQw==
X-Forwarded-Encrypted: i=1; AL+hErF1tW02oUn1CwPaKB6GLze5t8spiFFbd76LHvaZZhkugr/7fNJ3fEzknC2XR9A7Hr+JtEQEQw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/8GblBmCxK1Iv0BKUqPslTu/A9zJgmFJ0M2XYFF6SI9JmM4ejk
	G/gIF+RGhzogIFcMeOjgrF665CT57haXecZp55gyMpqPLmA8Rd+fXNHr
X-Gm-Gg: AZFdTZdn7sBODOU123SRTrOtP559fea6vQ5tlAXX/9RrZYHgGdIQnz7hOd0aF3zISDN
	grEHfTf0o7qakyxrR2puNeuJ9KRY4VVo8T5396/7SUueKxH1DbSCz43wgMrt/nqgvFJJJshjsZL
	rFMDOTvjIZMkkQTG0m0ntH/2GSZGsj33d73pIKywTQ4p2fqfODfTRdvAD71SlOKIfiSACevajD5
	puZMA2oN3akSMbC5QvHXitiK6v6jOblnfsr6oiJCGUx/+wP6IoglXnH7GwWFWVrWGh40KwM8IYU
	ujX0Cmjrt1apjUktdAF0kRPDpzltdJoMiQQDqbtohH2NHdvJ4iJgB/q3fYj8FdaLAJL/2V7oWzL
	jtSYHgqxxTykBrXSfaLUBajFGh+tuEjCjM65eF3msUvYt9CmW0BmiChw2BT6+Gid2kCMmJFciAw
	i27kGjQYhRvBUzJ4KNhi95vvXRAl0qkU2ahFLV1SGbQC1mx7tGaIyR4v1x8sOSmYkOjLfeTw1iy
	pXZAUEy7mleWfQKGD1ipMkqe3hybTSe6WgRAXCbpZ7mIAFXHmCbl8PEmHWM/5O73WT6z2GFEMDE
	/GPiZld4qrVPO6dKimwLJ5HHUcYPj3Ot+conJyfBx+nL4WzkeNVLcA28LyfOlw==
X-Received: by 2002:a05:600c:3b2a:b0:4bb:6752:8400 with SMTP id 5b1f17b1804b1-4bc27a10e15mr72870095e9.17.1797015101672;
        Fri, 11 Dec 2026 10:51:41 -0800 (PST)
Received: from barros-lenovo-ideapadloq.lan ([2001:818:ea89:7900:5e73:4c2e:6c44:5c72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm7498080f8f.28.2026.12.11.10.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:51:41 -0800 (PST)
From: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Krishna Iyer <kiyer@crusoe.ai>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: mm/damon: CPU TLB hides THP accesses (damon-tests THP 'always' case)
Date: Fri, 11 Dec 2026 18:51:36 +0000
Message-ID: <20261211185137.142553-1-bxrrosbusiness@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211161549.95682-1-sj@kernel.org>
References: <20261209192616.314864-1-bxrrosbusiness@gmail.com> <20261210021341.94285-1-sj@kernel.org> <20261210161528.13158-1-bxrrosbusiness@gmail.com> <20261211014919.93383-1-sj@kernel.org> <20261211072250.206907-1-bxrrosbusiness@gmail.com> <20261211161549.95682-1-sj@kernel.org>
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

On Fri, 11 Dec 2026 08:15:48 -0800 SJ Park <sj@kernel.org> wrote:

[...]
> What is the real problem that you want to fix?  Just DAMON selftest reliance?
> Or, do you have some real issues?

Honestly, the selftest led me here.

But the blind spot also hits actions that need to find hot memory.
With vaddr migrate_hot (256b0c7faa84) in a 2-node VM, 512 MiB of hot
THP was never migrated in 40 s (DAMON saw 0/20).  With
set_flush_pgidle, all 512 MiB moved within 8 s.  paddr is likely
affected too, but I have not tested it.

Since it is a prep, only users who enable it pay the flush cost.

Thanks,
Guilherme
