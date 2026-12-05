Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796432239;
	b=IgRr8sWPYUDANn+8FgQtKCmvBBehlR/fKzdIPA53QlzNZaOn/CzDH9jvRws91e2N2Pf2
	 gK8qbsKzqxV5eMsH/MnHtjSCoBelX3ddDxeodYT6S4tzXSrX8ccHE9727prg2US7dCyHe
	 qPUXsmlbWkf8mVvgxOHtE8BMqQrwNPzlaNx3TBLpD+laQsYjKzqX5mOfUb2pZoVFk3Cr4
	 x9hx3ce+60rNDFWnWZ8Crp2aLaWPe+Kezvv1WFKT8M3PyLxBDon1hvRd0n/9siy40O/Wo
	 83JgatmNgwJ1i+gjjJJJ3SCmb8CSyfQJN9TmUQMNFm7ndSlfGdIFHZVqU8e9+J2+oiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432239;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IhtrnTiGQnODxmez5wzk5pu1ltqnCOjyIywK665zc/8=;
	b=gS8wZ9gXg+cQTSM33SxYBSRU6/cL6C74wx7vFIOV5AsU51Rvqx0P8waOwgLI6gSIUJBH
	 E0U2ZpxGirG8RYhMq3yA2tzWplV9Ii1tP+kesBalRsnblTpjXS1lQAlD1kQO25772cZQ5
	 MQDBTTH2bJ4LgSG5XXdKbkjMXeBIuDxd0bRIRZWro0cGQRZnsHwoTTnD2PwCWsZUvmL7y
	 72wNqx0pAvl8/YFbs3niims5iPR7JCRn8HQef3jF5uVqEsj6RqLm5b9tQcqguwhygNEgQ
	 iAwZeNRAy7UI3GhW4853NSLrl3OQhl6EonpinffXY9F5K4clxIPmzzx1L5s1+tTxmtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ox887vcW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C29606A322;
	Sat,  5 Dec 2026 00:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ox887vcW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B46E1F0092B;
	Sat,  5 Dec 2026 00:57:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796432239;
	bh=IhtrnTiGQnODxmez5wzk5pu1ltqnCOjyIywK665zc/8=;
	h=From:To:Cc:Subject:Date;
	b=ox887vcWCrwuc98lQjPii7stlfunPkCtu3hcFnNd3LGc8uFh0HefVSxlJ4UnDcyx9
	 bhCw7mD3dk8oe2QKVJ3vwDF57ClW3WjolUgHvEg8v+kLFUzWMu/lZKkcMQPjdgVjxP
	 rv0+T1mDyAGAGFr4HyHZfx61Ug6K4sZWSTHQH74p2SdyWvu7XG/lSbPUuuIhCJjgqZ
	 56c+LuFHGfTbhsrqAYz5oqt2KsFKMIfsVxGnRcD8EdxeYtvhpxJayxYWbFTiSMPNiR
	 50jv8BKi0R7LhdbW2SkfISTOv7Uq6/82n2Y+pU5a/Y26/JwDyee/jmbGc2Tl3j4bx2
	 TUNPjaO7ZBC3g==
From: SJ Park <sj@kernel.org>
To: damon@lists.linux.dev
Cc: SJ Park <sj@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: DAMON Beer/Coffee/Tea chat reminder for the week of 2026-12-07
Date: Fri,  4 Dec 2026 16:57:06 -0800
Message-ID: <20261205005707.95416-1-sj@kernel.org>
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
for the week of 2026-12-07.

As usual, we have two time slots for meetings in the week.  Next six time slots
are as below.

2026-12-07 (Mon) 18:00 PT (not yet reserved)
2026-12-08 (Tue) 09:30 PT (not yet reserved)
2026-12-21 (Mon) 18:00 PT (not yet reserved)
2026-12-22 (Tue) 09:30 PT (not yet reserved)
2027-01-04 (Mon) 18:00 PT (not yet reserved)
2027-01-05 (Tue) 09:30 PT (not yet reserved)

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
