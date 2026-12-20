Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795438;
	b=oXQbccReId4l3QxbfdB6G/Jib8YUpGge2P0ynKLek3jrAkMBMkv7KRxbr9qjwnXi9NcH
	 GVHf36iibG9VURYacHkUo5ahC3Kdyn65jW4g7dwf98oKXtTF76agBERsGXe92IjsWLZhg
	 C5unrzwQLddfVBNGx5HTgRbNjylgCRodDzE7uNcVs2XJSBePLMoEnXl2WYJJZbDvy81UP
	 at7xNKVe2mzKlJCoTS7+TexNZhXglz2yNBTVFuuV2kzZvqVParUaUjdIXzW3SnZUA0go8
	 4KWz66QP7pz6sKsphc5lxBKPf5gklslIOHOG5n3doCS33xLgyiqkvkRIvi9P6CWuy8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=prn4s8p16iAGBev9Ue49eaNXoKppQMfQDw4FJPV3f8A=;
	b=ghDdft1QJuJUR+mSi5UQqwFwSG6RVSsLzX5H2Jywk0mNst9yC0FRFq8EqqGhOE0nouGU
	 c3Fuhp0n5QwGizu0XHbLB61sBe/hg+47pm1fsKoisiaSXe/pWRCSdN7KZcN50Q4bfESJ8
	 yaCVvnjiWODMcM/XOXFC/JUTOVGNAwcmzRr65diZA8rwrSWURQq0y8ErJ8PmZdO+L4JHR
	 RknHoK24SKCqSo0kUYXzcJp4hnJmdlwnKZn77mSlccydDVGP/L8Y/pqkBLThbMKgPNxq3
	 vnjpmC5+WG44E7BWPkg8yx+QQvX9aFLmxYoJRe4D8S906MLh95PRACMYryNcZLd/FEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=twwWIXxK;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47EA606A31A
	for <damon@lists.linux.dev>; Sun, 20 Dec 2026 19:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C47EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=twwWIXxK
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-681d79e0330so444233d50.0
        for <damon@lists.linux.dev>; Sun, 20 Dec 2026 11:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795437; x=1798400237; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=prn4s8p16iAGBev9Ue49eaNXoKppQMfQDw4FJPV3f8A=;
        b=twwWIXxK9iN1lSdsfeY1FaSgQDXWiLECrurOxb71Bxg5Mc265yR9YqFenfpqi/uL6c
         VoT1tW4SkON5xfndoH+znadDALjbDXuw+vfttegCeaXdgtYTVdkuSIqrD27VoblpsIHW
         /5aUx2ImBiJpLk7S8PmikG0Z5r+WZnzHPQbMfUwirtYoW9TKZnso5LyZQ1U0iHJZuEZZ
         bzQMhSiT8kYVDOFu7C1UQh83gOC+oyx8V9o4MNIujq8fbT/O6Z3vcDKNTB76S7ulWw8w
         s/wWnhuzChITLx3cauYxVjbpYl0ss336VKUxZk6ZCl1ENDbVV3WmqnG67u+39/SR3dTm
         k6Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795437; x=1798400237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=prn4s8p16iAGBev9Ue49eaNXoKppQMfQDw4FJPV3f8A=;
        b=XqqzWH0M1kYBE83y6X177JBya0YxoBY667WcQDPjMcfm37vB0pOO7EnWDTEu7SFwQI
         YWNuH0dp1JIJW1r6/RVQUQ65n0cQZKuONxW3ZKLAWh+FlEs6kGr6aKLurO5iBLr91YCA
         SV0LVRNI8IPqrqxoH3THZafvwHey/G7jJHH+paTW/31/7F3VggbBuACl0+W7r5PQWNZo
         P++/iOLpW+9hlDl4SrBtfuCN9sM3JUpXfv4CruCKSnQlP0k/DuCKhzILDZ0yLkBgzYlM
         GX2dkcUfBQmp8VqOv38a+zENq//pyha+BXw8tyfDj8YrXMJzFLjzCWUVWsdzlhHWkVhH
         Y2Jw==
X-Gm-Message-State: AB4q+uEL6MsCGNUWLL9m9xZsTObsXBa4In2D2ICaxwI1derehjqyAlaw
	ZmuuCfvhgnQBkAoFqLhLusmN62VlsTNDpDKITl1YRfCIoD7KM7w1B2Q=
X-Gm-Gg: AZFdTZdgZ6Eo6uta1NT7qzx6FhvJNWJvnG/VMzLlMvh3DhpxB7Mt+7FNl+ldJfdk6ok
	kpX8WNr8lwpvGTADqKvrpab7NMcF14IdX8AlIozyNkL3d+LVKjKjmL72gnJTxIaqlLx++FyzzVS
	zpzoE9YLZwBD3WciGl/e62FCZPgKAt185gkGiTeviOMAjfKNz1XmBRGih4/DjynX97JM0ipTl7Z
	MqJ6mb/THWBFWd42bTV+0aWfaqzq8/Bd5dPreF5erMWcQgHeyZuZ362zDReiTqVYmc/5PCiQtYJ
	2LvCRqNPvTwcoELk3+6xXJyUgRQNAZ9PnOQ9MdYoPnhGbz/VhQ77V5iXFZMAIBIOWpN3fTOzNwi
	viVXmKpnXyTmLGXwKG6m1Ji1sWQApAT6nN9mYMekDhkF4gjh0dAAdhovLt/lAG9OrsujEj+U1y3
	gR+hQJfc/gbGsd52pjWB4i+bgfgvBs/WOMpjD2h4d1/bX9PH5YQ8JIfIG5Ty+mykTaKaGr5S8IB
	7H27U0R1B1EF1rpsgo+NuHB3jQ75+kFQK5SD9YQriPMnmsbWs+cuLew6r4hKZPPy8U4t32Ck8B5
	Wuk4/PNuMkJ/U7BD4FFeVhseVrtBLEEx0pdzjKnNNIEhyRdO7MqSjlWbjy4I6JX/vWj+yOpUGaA
	Aw7b7kNAS7Vzz4jttvao6/pap4vD4aW8H0WqtY3Nm
X-Received: by 2002:a05:690e:1090:10b0:680:490a:482 with SMTP id 956f58d0204a3-681d996a607mr907438d50.7.1797795436916;
        Sun, 20 Dec 2026 11:37:16 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e6d0e23fsm1226029d50.14.2026.12.20.11.37.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:16 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH v3 0/2] mm/damon: factor report queue helpers and tests
Date: Sun, 20 Dec 2026 11:37:11 -0800
Message-ID: <20261220193713.65239-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217205845.42772-1-ravis.opensrc@gmail.com>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com>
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

This series factors the report queue helpers behind an
explicit queue argument. KUnit tests can then exercise a
private queue without disturbing live producers.

A v2 was prepared but not posted, so the changes below
are listed from v1:
- Drop the nr_dropped ABI. User-space producers receive
  -EBUSY and can count failed submissions themselves.
- Drop empty and inverted range rejection. Input
  validation remains the producer's responsibility.
- Rename the helpers to damon_submit_report_to() and
  damon_report_exist_in(), as suggested in review.
- Trim the KUnit tests to queue behavior, including the
  held-lock -EBUSY case, and use plain tabs.

This series is based on damon/next. It should be applied
before the hardware-sampled producer RFC, which extends
these explicit-queue helpers with producer matching and
replaces damon_report_exist() with
damon_report_exist_for_producer().

Ravi Jonnalagadda (2):
  mm/damon: factor report queue helpers behind an explicit queue
    argument
  mm/damon: add KUnit tests for report queue behavior

 mm/damon/core.c             | 48 ++++++++++++++++++++++---------------
 mm/damon/tests/core-kunit.h | 44 ++++++++++++++++++++++++++++++++++
 2 files changed, 73 insertions(+), 19 deletions(-)

