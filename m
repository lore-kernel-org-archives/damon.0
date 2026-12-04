Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401238;
	b=cNbq46oSPNu379rD9U4OeLLgOScf29fbX1h1KLrpsaqE2qFNNYSMaKEvVs9GNoXw4Ohj
	 qYtOahNM7oL6Pygs/70GHLGW5vNR6IvOJjHSfZEwcJ7Q5pbw5jAIty7OPE1KXTUnLrQtj
	 rUT+z5HcBmRwBSKLjahXJ/F9H+AGZKmlWxT3GzTTq84QK28FrXIAcKbGN9FWaTVcuIlNo
	 FJSvoQVGtnyL4t6VzpAAFptBCudMB+ujsUp7F9ssZ7XnCNOXCmtmbtK/WVeXpco2j9TZj
	 qtfbZLDg80jDwCtitrGTZp2Yfn5tSFA3m0UnYL/Yj7USuSPEJWTYz8wFSIJqp3VBE/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401238;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:Date:
	 X-Works-Smtp-Source:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=MHltp9qeAKbKYGBGJt5L9LgMZbiVX4ahKPjwFsT8Agk=;
	b=PEj4fNfPb4P7TgXVUhAZEk7XFTaGaoD34VMXIoIszJbY/Z5zpZiEf0/AbJIBmbGEJ6Em
	 HBfjeKfM786+zNp2jvKHgQHWdvTV/Tq9Lpfz6xzLkS6osLeYHBGvXBblgFc4nKolFV69b
	 3XTMmr2pdnc0xFkqvbGX8gxbWgtNDAvCqDi3VKjfnjS1wv2PmRXn/BuXOvQyjgFVi6EJr
	 8DflbPmgBjiyhbohlD9mxF2q0HrfsDdLMcpRwxcwzpQknhydSXdEMxfwRxk4fSHDWVjAM
	 OU64yi1mPLlb8KEQ5WYve/wZHVS3NHwe5U780yOhgLGeqsEeeI6hOzQSrTj/On0CIcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=dYHqSSwv;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=EEwhdJr8;
	arc=none smtp.remote-ip=125.209.209.18
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A22606A322
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 16:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98A22606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=dYHqSSwv;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=EEwhdJr8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796401235;
	bh=ZDt5w3wovnXYroxERdxRJaxuklngCXDN9JSat4S67gU=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=dYHqSSwv8ssSFAmdeF35tcd/cBpWw8sJSgTX0HOBsqU88GqSXlcd7pWCh4xlJZ3ue
	 8Y7AwWrEMfM5+l+jYuItgfA+EMK02hGVMb9QPxuFBQF1cjJUGp6tYlirK1LRjDphdf
	 7s3+PiWrnmZIxbD74i0/SDc1N50BRNYB96ue9218kxUiaCenz1fgy5LjPMl4gOGsW5
	 5NZhuHz6efCOCiB3PSLUMuIFX29kKkXUeG2mIk9swwKZUxHL+ewTyQhqjixYDSsg2r
	 5EgaVa+vYnyu1tVYu1tbcUHPBKOrXqxHip5GP/nnPI5xbcuPd5JYSS8J9NlXo0BSW5
	 K15tRQ/KG3j1g==
Received: from kr1-hmac-real-8 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id oYlg7buZSCKxonQZhEHQGg
  for <damon@lists.linux.dev>;
  Fri, 04 Dec 2026 16:20:35 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796401235; bh=ZDt5w3wovnXYroxERdxRJaxuklngCXDN9JSat4S67gU=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=EEwhdJr8pNxT8mmmzVmlW5L6OT9GTAkbYFot4yTwLHR24Zs0lX3rWi8KsoGzNwj3e
	 tWwua3U9DFuH13Y0S2f611Nf2tRqBbKKH8vyuupUZWNOOYsKefVQW7xPB3D4kQLdZ7
	 u/Z2MEgGq5fPJs1Ol28RH4KAodivCmfpK/e1H3aNeE0kXupmtCFcslvAVhw7rXg68R
	 7HrQy2/Z58dqcjHur6nJ65Osjjx5JSuztuFw0lxZt37f+76yT/IxTPdoqRS4PM+yYg
	 k2Da/u6VZYorX7OEYb3EZ2lcT8LA+xpLXSKMTidecKwkfcBmT1TuRWaaS2E4yEDS32
	 UpNktjvRqv+mA==
X-Session-ID: wIqUhKx7TH24-HkbZPma1A
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
Date: Sat, 05 Dec 2026 01:20:35 +0900
X-Works-Smtp-Source: g9KrKqMlFqJZ+Hm9Kq2/+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id wIqUhKx7TH24-HkbZPma1A
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 16:20:35 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Aveline Noir <jm5905938@gmail.com>
Cc: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 damon@lists.linux.dev, linux-mm@kvack.org, sashiko-bot@kernel.org,
 sashiko-reviews@lists.linux.dev, Quanmin Yan <yanquanmin1@huawei.com>
Subject:
 Re: [PATCH v2 1/4] mm/damon/paddr: prevent address wrap in pageout walks
In-Reply-To: <179639861328.2.7469336170758098705.b4-reply@b4>
References: <179639861328.2.7469336170758098705.b4-reply@b4>
Message-ID: <179640027316.1616251.1957224361713597076@skku.edu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi Aveline,

> Fixes: 57223ac29584 ("mm/damon/paddr: support the pageout scheme")
>
> The original pageout loop already advanced an unsigned long cursor by
> PAGE_SIZE. v5.16's debugfs init_regions kept the supplied end address
> as is, so the cursor could wrap even before addr_unit support.

Agreed.  Thank you for checking this.  SJ is right that the previous tag
was too new, and 57223ac29584 matches what we found for patch 1/4.

For the other patches, the origins are:

- 8cdcc532268d ("mm/damon/schemes: add 'LRU_PRIO' DAMOS action")
  introduced the earliest affected LRU loop in the shared walk's
  lineage.
- b51820ebea65 ("mm/damon/paddr: introduce DAMOS_MIGRATE_COLD action for
  demotion") introduced the migration loop with a PAGE_SIZE advance.
- c0cb9d91bf29 ("mm/damon/paddr: report filter-passed bytes back for
  DAMOS_STAT action") introduced the stat loop with a PAGE_SIZE advance.

I will use those four origins in v3.

Thanks,
Kyuwon
