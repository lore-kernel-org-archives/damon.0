Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401191;
	b=EAOMxw048A6+U4GK/jW+5ibTb6lqLpUp6HI602Fc5Cfcc9RSNHCTarXQ/KxzbRxkcyCh
	 w6Zy1tLi81kYh8Tnt4Uu8s1JcLNPXFcDL8KF4bG/Enjy4TvSEDF6MbyZk/H2aol7pisI/
	 olhkLG4BdEOagIsD4Dqh5PhHRl8khFN/hzn35ypkPdU4SaHhmYB9MKkzTdgMLRrKb5VOf
	 qDkVXPtvFhasd6didq6TdTW7GF+SRSPhukwjXBQqoq7Aa9qjSYbxywQGEMK6AytqE2Mig
	 Jl/+eM8cMEw/ZhlxOpKz41/B+5CO0VgYuE9Khq9HGhmM2vjl+Qn/YlW2mZg7pR/7MXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401191;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:Date:
	 X-Works-Smtp-Source:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=IbQHwFmr5535OS28agbfVTNoJSNj25qZfvobtkOX/Eo=;
	b=eH8wNRY0E0G0vFrrdzoKHK4GMvH0PJ56jglPl2jYfL1Ssnz4ZKrkp9Z/Gl+GBlcCMZGP
	 9NCkroGk2KBGqJdK2jSqSQ3IYKbGOOEKEWg5S+Us/4OtObkiMIxzLZuVYG6KiAwtFuB4Z
	 f1jxapw7uEDKUKV4dLiqOqNSDbGYdQ65IQGIFGWN4/Uj1w/2mgF6QLIEDOffguYw3JnDl
	 J1uLrfQhINAlM0Bi2hCEeQTJeCnqZBgzmbQzJyI09CK5rg8YadgXpWfrCsmas9M/UnSKr
	 ZURv2SPi/7/K4iqBsUC+li3boz0nZsr02x3WCLnXCXsSCKRg/ILsISlRrmWdKSJwEPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b="O/9qWOpZ";
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=DniQjmux;
	arc=none smtp.remote-ip=125.209.209.51
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4668606A330
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 16:19:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4668606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=O/9qWOpZ;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=DniQjmux
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796401187;
	bh=rDabPJ1MVdg7e/D9kL2Y+sooe6gXBtK+dh5F0DAAyYA=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=O/9qWOpZmxJ8pefgKKcsXdLO3yoR0sWEXXo8eBdrP9bxE/XiqYGbsktzn6FVLx9qX
	 nGLloYf7KUT3EzbJzwIULzFOQRdSBRUy3kQx2xPgC3FzLV/VjypT5LzS4GMiybVXpE
	 YPzLOSROerxbwVCxfySeokIUYX6QRSzxz0Tme50WBZPGo/Vh8zThzs8xz1wW4B2aL1
	 tkyv9lvUk/j3pBi3gKOjUO/qhVaq8n4xFc5yrtJh0UNKClTYsy/ZMWYTOjQQioMQF8
	 cC2qyAmHgVr5BLR5d/nF4pZ6MGMV4qJAzAt1D2yYXaGxw3m9CURFQkwfOP1HdkuNn+
	 64oPuZvTUt29g==
Received: from kr1-hmac-real-1 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id XEop11cIRbiUanEe4qWu-g
  for <damon@lists.linux.dev>;
  Fri, 04 Dec 2026 16:19:47 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796401187; bh=rDabPJ1MVdg7e/D9kL2Y+sooe6gXBtK+dh5F0DAAyYA=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=DniQjmuxs8u2mFngNrmPREhzFOkygoN1yhZdDCTD7rgW0ZlKcXcH+kGz9GL0DrBHa
	 GjS/S9fVfYgQ35Y5/9lExrdhGH0IdQ4qivw5+casxcik0EdrtflPalELJL4Jxc5QYl
	 MUNHA0Ne0eB6Bi590no+y9bg3Guq6O8WLADYXucecAXgayr47mxoi6gv33nUb+zV0o
	 LysGuyat60SipBlvlb+HAffS20CuZCigQZdfNPHx7A4MBWKHylkt8W4cG82fqNTDcX
	 bKE2xltCty7sWhsFpqCh31EgKRmFJ2BGb3IU3n1xu8xDLnrWOwkf3rhTlT4PoR0/4D
	 7AjXZbP9BhTAg==
X-Session-ID: NZnd3k4TQgmiBNH7R4-ECQ
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
Date: Sat, 05 Dec 2026 01:19:47 +0900
X-Works-Smtp-Source: grnrKqMlFqJZ+HmXaAb/+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id NZnd3k4TQgmiBNH7R4-ECQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 16:19:47 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Quanmin Yan <yanquanmin1@huawei.com>, Aveline Noir <jm5905938@gmail.com>,
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev,
 damon@lists.linux.dev, linux-mm@kvack.org
Subject:
 Re: [PATCH v2 1/4] mm/damon/paddr: prevent address wrap in pageout walks
In-Reply-To: <20261204144750.581395-1-sj@kernel.org>
References: <20261204144750.581395-1-sj@kernel.org>
Message-ID: <179640027309.1616249.12163670586345074790@skku.edu>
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

> Please add a user impact description.  Also, walking the almost the
> entire physical address space is already bad.  But I think the worst
> scenario is that this could be even an infinite loop.  Am I correct?

Yes.  With addr_unit=65535, for example, the region units convert as
follows:

  281479271743488 * 65535 = 0xffffffffffff0000
  281479271743489 * 65535 = 0xffffffffffffffff

The cursor starts page-aligned and remains page-aligned because both
PAGE_SIZE and folio-size advances are page multiples.  It can never
reach the end in the final partial page.  The final-page advance wraps
to zero, so the same walk repeats indefinitely.  Other wrapping ends
cause one additional near-full walk and then stop.

This keeps kdamond busy, and a state=off write blocks in damon_stop().
I will restore your impact wording with the indefinite case included.

Here is a minimal root-only test.  It needs a kernel with DAMON sysfs,
paddr, pageout, and addr_unit support.

cd /sys/kernel/mm/damon/admin/kdamonds
echo 1 > nr_kdamonds
echo 1 > 0/contexts/nr_contexts
cd 0/contexts/0
echo paddr > operations
echo 65535 > addr_unit
echo 1 > targets/nr_targets
echo 1 > targets/0/regions/nr_regions
# one unit: [0xffffffffffff0000, 0xffffffffffffffff) in bytes
echo 281479271743488 > targets/0/regions/0/start
echo 281479271743489 > targets/0/regions/0/end
echo 1 > schemes/nr_schemes
echo pageout > schemes/0/action
echo 18446744073709551615 > schemes/0/access_pattern/sz/max
echo 4294967295 > schemes/0/access_pattern/nr_accesses/max
echo 4294967295 > schemes/0/access_pattern/age/max
echo on > ../../state
sleep 2
echo off > ../../state  # never returns

Without the fix, the last write never returns.  With the change I
describe below applied, it returns right away.

> In this case, calculatiing 'end' before the loop and reusing makes
> more sense.  Let's do that as a part of this patch.

Agreed.  I will calculate end once before each loop and reuse it for the
loop condition and the saturated advances.

Thanks,
Kyuwon
