Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576099;
	b=t486Mug6AyaNx3zSTt6miMfIdlIff9srDadcXnGx1ySUkClacVvFpXVRfX9gJ9yC+bdf
	 px3IvxzitTIX1jdhM8LXltLeaEnUmLfEIF0+lsra2pE8R685dTolC+43ZmQMZDuTTJzU3
	 GZmQo9azxxzIPB2VNcEUZDPH3a7B8EA7IXAOzZ578EQVq3fFSK/GogivFJxKgud/3kEKi
	 oB6ZT8oZeEch1209ADNVxTx0Z0Dc1iFrg+4IyD7jQKYfUrKDOkAeUteRDaLMYYiSjQbnY
	 VZ3vuKiksCoJRf4JBY155wQ5dmlsrRBLRVpkopTIZJfjaUacI+Lxg4Jc98jdAPo4dEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dKRW6fPU/ckwc5Ky30bp430Pscaek7OZMZ4r+3lHUe4=;
	b=JUWZEcFQ7bllwdf3RUrXcNcn1Uz7gOFmC9WcbWgJwAfnB6foUY5teuk4G/qiS7zCN8bR
	 Vzpud+nyFWuRcTijgwdU2jU/gSVBDW9bJN6nLp013lqKDUU9Zxc8UY2xRAR29YugGCdJq
	 7szpOdzVTQBD4HfmR6gNCF2ZM1SMsfxQWzrUKaJ0eqjpVsIjTxBRV9V9geA1royseKppn
	 YuxGcEGP/jVaYN5NsYagC/bOttFIlpGGqSa5NfS4R6OHZ6TWe5ZRle1GhZidoDmaqx/Wp
	 sD8NxYDa9O0p1DJVfLy1jaCssxYJOEwZoAvM0BIvHbS+yq+6cHA/6bbcowEmVNeZwVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y31RIcd3;
	arc=none smtp.remote-ip=74.125.224.137
Received: from mail-yx2-f9.google.com (mail-yx2-f9.google.com [74.125.224.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A35E0606A32F
	for <damon@lists.linux.dev>; Fri, 18 Dec 2026 06:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A35E0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y31RIcd3
Received: by mail-yx2-f9.google.com with SMTP id 00721157ae682-8b4d009162bso3795337b3.1
        for <damon@lists.linux.dev>; Thu, 17 Dec 2026 22:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576098; x=1798180898; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dKRW6fPU/ckwc5Ky30bp430Pscaek7OZMZ4r+3lHUe4=;
        b=y31RIcd3xow5Vz5eBe/i87AuP+BVquhSdiiTGAmFuNNwKfXJD/ImrjwxYapN41ktD0
         DEsVy9Cly/xcVH6O6VrdN7QaZvaMMAA0H7QbFcZ08vwKnj5NiPGvwQpRC6ld3MVPplMr
         1fmlgVOMeYNyOY8464OTNl5C7Bg655QtILM/MMwK0cCHP+cEGDw/54Nqe4JiljWJ8mO+
         RfrXsrcMdGgpsJELviFYwZoaJ0czBBQrqsUebEMN8DPOZR8YnLwl0m0e2NNaVP+oBOwP
         ienC8sMKdOwvPI9QhCKCpkoZL/aL5hPkWfNAQtnmproI7nqMRNANqKOQ2Si+rKI1/VmN
         CitQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576098; x=1798180898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dKRW6fPU/ckwc5Ky30bp430Pscaek7OZMZ4r+3lHUe4=;
        b=OV3MFRz+SBhVET7XzcJQfjNlFvSLfN2FW93FSHYhSYVlD/QIc+YWt23KJL0MEYHGGu
         6K9zBQEOXjgChxhMiLn1FcHeb6DkL37zGq8t77wrLMQrWTIPcvCGYXwtm0rxWJtvARS/
         43qBzuQGX5/qjoXQK0qvcAU3ti/9omRcsOg1xN/8hrn53fdDqvRJylSkTyLf5GIi7jIL
         pi8gh6s6zXNGo+CZ9T1ObAFUdpCGiWcw0TlwZifORwUcHwfHwloVmuH1Pk5SB2iR32ok
         lmEGFz3bnrljb7akzW+PG71UKFtT2dgsiT/4tjVUm9M3uElUL3XiRg7C7fsPrA8tfGu2
         LALg==
X-Forwarded-Encrypted: i=1; AL+hErGHEE5UQpZNPTXfBU7NlWdwzdw00DNloz+xLok8TKv6uYuXWnAgDwKt94xqP+CeyRC1UOzbpA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFbhA7JKIpMeTdkBgLQb4yXVCOF7Lq9+0IOjR/+sLPEuIAJaKOc
	yV9HzuDvOkorFiTf9HVU/FJEYaVszn3fwravGo9RNeKeB7l6e1i0a54=
X-Gm-Gg: AZFdTZegDIpFsyZoeTOUJl0fz8bHLhQj/K4nRaaC7ki4yiq5xENMVZCeDIctCZcRuvp
	RViT+e2/+2dTLk1VzVazRDjhCx2Qrt/f5yYzb84XK/KXPG/wYnOe8I8W4YZIkBggLpr13IQpflt
	fYHJIHb9dEDpstr/U1ApGdcY+6D9qaCGaXroynr1svGO/pX/o6v1C9rcByuyqY1aoE7BGZFb+bQ
	vdps5L1v48C1VOY5qwaAjnUELL53eYAm1qTYHBHywWRgu3clrUTT0mekhWho9wqLIntdDoKJgYz
	e3RmH1NwD3uLQKExijnFxplUlv5oETMQV6yhmPBq2KL6BHpaaPY9wEPfMZc+o/HX1V5Q/oJ2lzm
	QCc36/2ude+JTXEDkFSiWpy3BgWEpMvW6/ti/vfdHg3UdsJHyB3akAkFhYuScAtjTvdxqq6mZa4
	2ZwR7kmFrh8UNSh2kHQKkaHgjK63Edd2p2igJ/QoA9T5Bj+bg5lKUgy1SUi6vCcL5CQzopMSVYp
	9vaPYOkQlvZRw6a7fI6OKUfy8b4FIA/XSkaMtVFSXwB9PwSbjtRXLrH18Z8ygaDmb9B/xJnDs1s
	92Yn5Sd3Oh7UvGSaWaKQlpA0NTYyHNBwyJ2GNU86DtCVRqON34yayU5GNqXXiMzMbZg3uJG9OKw
	F/GDZefD2uiZa/h2LMGNL+AWx4jELVYMTkAk9+e0=
X-Received: by 2002:a05:690c:e650:20b0:8b4:f787:a127 with SMTP id 00721157ae682-8b7d8a327c8mr13716797b3.69.1797576097668;
        Thu, 17 Dec 2026 22:41:37 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:3035:1ebf:d76a:711f])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7d04d8515sm24967807b3.4.2026.12.17.22.41.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:41:36 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 1/4] mm/damon: expose busy report submission count
Date: Thu, 17 Dec 2026 22:41:35 -0800
Message-ID: <20261218064135.52649-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218020213.182489-1-sj@kernel.org>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com> <20261217205845.42772-2-ravis.opensrc@gmail.com> <20261218020213.182489-1-sj@kernel.org>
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

The intention was to see how often submissions are rejected with
-EBUSY due to queue lock contention from the new in-kernel
producer path, as a debug source while tuning that path.

That said, user-space producers already see -EBUSY, and in-kernel
producers can track their own busy count, so a dedicated ABI is
not needed. I will drop this patch in v2.

Thanks,
Ravi
