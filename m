Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401343;
	b=CBkmYXWsRdpBnswyXPtgE6p7qkO+ZFnS1W6Z4jQsPlMZSnJxLoIN0VINmTplGaoopxcH
	 NNoXwqomv5Z5AbCnC0PEJsm7eJwhvlsh3Inw3AjlQulecwVlfv4Pv/RabqFHjBcrhmfpY
	 J2jBaAgjEP9rGbKpTM/Mq7u0N9W9VWAjuOPhXmuVfAw0rVyCFEcXhqRFFsQL6ABMQesOP
	 blj1+M3Z30oLK9gi1Z97zb+rlXuj3JuWFPODRy1CLUtnbXGfVxvwGTUAtpInFEtwyDXV0
	 2KgzBU8Obv0NKnrmrCkIxhw52EZ7YyanRpiyHZyjncliY2heYPUI3PrlA5L/32QXMjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401343;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:Date:
	 X-Works-Smtp-Source:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=00VTiXQsl6Wlw6BPWtZPNDRE6ET7aFG+alsPR5COJtE=;
	b=x+Qr3eHJvMaoIRqImo/gDZkutHeVRSAGxgHmohpBT7+5Pry/Ij0gU/iBOl1ybwQZq5Dp
	 3ctNOYvEYHkfef4DW46gVHDRWSmdXMiZHO4yyi9VIZaKTmRAVX2ev57AaDyBc07G3+bNL
	 FI4xw8XoESGYf/IhjBxORzXItZzLt7Qb3xB5JigULMcUPBkpxn2qtQqCLc8bQVXwi0hSX
	 NlLQNiSK6XJFtYgHvw0t9PAQQEiQWKMkqXJVEkR1GDu9YVYLkgMyQdDsLgnqJshnqJIV/
	 rD3fLvpphfNXOQlJO+tYEL7xCvyu38tq2m4yZKt0mYN+AEaa7C1CtuGKUn6Zh/ns2/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=tS6s3wLx;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=ipMwziid;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E54606A32C
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 16:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74E54606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=tS6s3wLx;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=ipMwziid
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796401340;
	bh=VCAA7vrJQTAVoWX2/Qg+dKj3T3jiG8DeQ9B6FBjiYNo=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=tS6s3wLxdOB/IrxSkVuMJmTLgBOVhBjWVhBBTr9F58mGCzNvkD8Pp9Rn5TgB12PI+
	 e4n0YmI4nnJeK2aZfzTRMbDnegdYhjaHjbRe0/s6Ch0gLWJqI7C6EJGioMUxq+hHpO
	 zBMCePm0NCPcpCWnoFwx3G1FCWpTlJT8SAdiTE9hlQ4llxnJTAImX9FFc4uI4uEHxD
	 J7OkeZOMK1SmfcKYTHf18sLxL4envR1PhC8mDLDbToTtVkJP1yWyWOOHLhD7BZjFpD
	 YTzHIWoXsZUzUdBlvPUmIw4aGGjM3wV0FGi5R+EOt/5nfKXk65+N4AxYvdSAXiMENy
	 r0jsfbE9qAVTQ==
Received: from kr1-hmac-real-1 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id ecT3QbIGTUq1ChzaNXtiXg
  for <damon@lists.linux.dev>;
  Fri, 04 Dec 2026 16:22:20 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796401340; bh=VCAA7vrJQTAVoWX2/Qg+dKj3T3jiG8DeQ9B6FBjiYNo=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=ipMwziidU5XLQvIFioxtiPmD6Vp7InoE25bN78sb2HYKxWpAsreIheWqXUkNREskA
	 Q6F3KYQntxr89vNXy0I5ly/K782awAbSVJuPPTAla7taw0otwAh/HrdcFYC9AfxZsX
	 YNmkpr0pCYRKkXv846MTPsRClgtMAuiyObKfeCR53zb6KCdtZF8d5hkUZzZdjmVqDG
	 ST5pcH0q8ZHYGXdmY/J/nfWzYGp+WSUVvrHjQZXi0nhzJ2B75/jT3KLzJTovCw90OE
	 m7lnUGHeHgiAPsm90VRMH9pyR3StExKwgLT2EL3oXg5qg8lU/pCpe+7pjxSJnLDKKV
	 xxJanc1qpTyuQ==
X-Session-ID: 4Mp2W57WQIeeL+xkbUJv-g
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
Date: Sat, 05 Dec 2026 01:22:20 +0900
X-Works-Smtp-Source: gdbrKqMlFqJZ+HmmFAv/+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id 4Mp2W57WQIeeL+xkbUJv-g
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 16:22:20 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Quanmin Yan <yanquanmin1@huawei.com>, Aveline Noir <jm5905938@gmail.com>,
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev,
 damon@lists.linux.dev, linux-mm@kvack.org
Subject:
 Re: [PATCH v2 0/4] mm/damon/paddr: prevent address wrap in action walks
In-Reply-To: <20261204151755.582087-1-sj@kernel.org>
References: <20261204151755.582087-1-sj@kernel.org>
Message-ID: <179640027323.1616253.15840107925779563493@skku.edu>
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

Hi SJ,

> Please mention this is not just one more time iteration, but could be
> indefinite times repeat.
>
> I now think the optimization is better to be made together with this
> series.

For v3, I plan to:

- hoist each converted end before its loop in all four patches;
- saturate both PAGE_SIZE and folio-size advances at that end;
- restore the impact text, including the indefinite repeat, in the cover
  letter and each patch;
- correct each patch's Fixes tag and keep its stable Cc; and
- fold the endpoint optimization into the fixes.

I will post v3 after you and the other recipients have had time to
object to this plan.

Thanks,
Kyuwon
