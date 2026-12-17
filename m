Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527093;
	b=EZavW0rZnTghB0oMbES25XO7TaB7CW0goWaWDSJM+OaD456yqYNwocUQ3ljFjwyYlbIG
	 9+ekkCc+V51ud9EER6yXkjnOYcekIk7m9qAvugYJtDZyRwyuFXP7W13QD1IJrbB8sWuLK
	 OmJanHgDcQMZtLilsMIcVNqkbSVktd728y0NH6eIg6x4PLBi07B8AZ2buTj8vDXNhbr+r
	 MsShKBOjHIhA0RKb4m0JSBMW7/tDX9ugsOkvEf0k1Hxp+TS6mfweERwCrgP19/LHehAFE
	 FlUlrMgWGGzJLPg1AS/SAGzATXZQxNILOSYw97LsiMuy2UMg347A4MAyzdSfJtNIHaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527093;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LEEYwS6EiHkVasS3Jse4brsIZXKpT9+7EkvlzLy+238=;
	b=gnTI1d+FbjF5/H76tR6RybrsBEX2fyXQt0Yvfw5vHcBTWcIi91G+ZE5/5n9btSFnFmEl
	 QXyv/D59nlRCNWjuWEc94hG8CvYyxj2CYgbJQTTBgK8hDP/v3BNJRXaN0UnEJRShbR/wr
	 dh4ivzDfmvs9wtYJYJVq6GDEVuNYPNziRWfhi1RD02s/V/0yKcsxdiEIumrzRprCUPGeN
	 5rmtrqweBknBSwIhq+M/ulSIQxm6Df5cnIhZa0b6+u18ztGZoZdFMmwNI41+stmgfduPc
	 ZNGuLIMMNZqzal7e+Kk3mtpzXAoGDrEccdYEdvfcfTRExNpN6ONIjeAfnJ03QugrQXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMlWpnkw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC5D606A699;
	Thu, 17 Dec 2026 17:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMlWpnkw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4F621F000D9;
	Thu, 17 Dec 2026 17:04:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527093;
	bh=LEEYwS6EiHkVasS3Jse4brsIZXKpT9+7EkvlzLy+238=;
	h=From:To:Cc:Subject:Date;
	b=ZMlWpnkwxFGXYVuR6IipNyLUpDqAUF+7X/GDTBqaujkzHrhVNg7ckwklBQcQKEWKF
	 3nUOO9W3J4ZSkMqj1Zp3uZPXSbe1o7HqO30P6j3ZP1DWLmi0helg4OJK/BfTXJHtuQ
	 iHNNPAgIY+4afyRGKHnAI6qqamgj7W541UUseNn0vd1mI1lQcImXUg8q3hUxO45nA+
	 Cc5p7vdsPooFA4x/jK7UahINsssMNUczru/F0shrvOUHbl8J2v9QPAZfsbzUUibqai
	 oQWk2DgrckdqnOUnQ2g7C4XGFG8894LH9D4bRTraaC8j+97h3Y54prCSw0VafpMWBa
	 qWVRXeSaVqvBg==
From: SJ Park <sj@kernel.org>
To: damon@lists.linux.dev
Cc: SJ Park <sj@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: DAMON Beer/Coffee/Tea chat reminder for the week of 2026-12-21
Date: Thu, 17 Dec 2026 09:04:40 -0800
Message-ID: <20261217170440.178298-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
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

Hello,


This is yet another reminder of upcoming DAMON Beer/Coffee/Tea chats
(https://docs.google.com/document/d/1v43Kcj3ly4CYqmAkMaZzLiM2GEnWfgdGbZAH3mi2vpM/edit?usp=sharing)
for the week of 2026-12-21.

As usual, we have two time slots for meetings in the week.  Next six time slots
are as below.

2026-12-21 (Mon) 18:00 PT (not yet reserved)
2026-12-22 (Tue) 09:30 PT (not yet reserved)
2027-01-04 (Mon) 18:00 PT (not yet reserved)
2027-01-05 (Tue) 09:30 PT (not yet reserved)
2027-01-18 (Mon) 18:00 PT (not yet reserved)
2027-01-19 (Tue) 09:30 PT (not yet reserved)

Please reach out to me (sj@kernel.org or whatever) to reserve the
not-yet-reserved time slots for your topics.  The reservation is made in a
First-Come First-Served way, and I will send a Google Meet link to
reservation-confirmed attendees.

Please note that other time slots are also available on demands.

Shared Calendar
---------------

You can get the schedule via this shared Google Calendar:
https://calendar.google.com/calendar/u/0?cid=ZDIwOTA4YTMxNjc2MDQ3NTIyMmUzYTM5ZmQyM2U4NDA0ZGIwZjBiYmJlZGQxNDM0MmY4ZTRjOTE0NjdhZDRiY0Bncm91cC5jYWxlbmRhci5nb29nbGUuY29t


Thanks,
SJ
