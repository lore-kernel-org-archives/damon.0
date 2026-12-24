Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145103;
	b=Q6cRPeecRBYASjca6e5pxpA3u6zKWa0iCChQ7Gqp5L7brPNB6Lkfu/4Q+497tR4hBaVm
	 vdwds75j8h/eodnJkr2CAWpn9iPg+kigI1++rLZpS8tV0YDUo58MML1w4De3ipodZDJdq
	 uYwLpAbIsg5qLUPzTyUcbJ1GvrgwNxiJC+xwQVBHvrip1q/MbGRDMR2Mbole5QEpd1WGF
	 xrZczV+IRHls9xAD0BHjRFRPoZmXbivH6HhOJLAotXArG0zlkb0fD4Vj4MHphG+wl2qpW
	 28yYH8/MTU2jSyuudxykHXgUaM6WydaoB5nqHtrPZErZj1JPD+92QFYMpZXs8zNDXSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145103;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=X/hgtD/ii8Hu0R1Y3DCyhCblZYzlf+73TjZ+eiSNUOE=;
	b=jTxjKT9TqsI+d3omoaYXl9e25goxsA0lEBIlshim5nbJ/sDJpvSSQg1y9Am7O6sA65po
	 Y1e8OycN7n0w8r57BHmnZI4LBMhWnucOWrPK3r1dGNOX24fDMJxRJip5uJ4RQgwGO0sRu
	 KwLTdBQtOumo/CqPY0iuQ6/cyNTM4aNfZuIxgChtx7OF6G9b1yauhIAjlb7aZ+d5Orgnz
	 90Ps12MpXOv0cLIY9/ScE+wPeaAso4MarcsyMDXvTPhZsp4s+G2FuMl26ynpu/b3ZJDz/
	 l8mWq2xhpO9hrml/mRXa+A6kFMJf1u66ClYG627Yd1YI2j88pcG65T/126nh8l9YIfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hwpnXN5J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C49D3606A337
	for <damon@lists.linux.dev>; Thu, 24 Dec 2026 20:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hwpnXN5J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5870B1F00936;
	Thu, 24 Dec 2026 20:45:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798145103;
	bh=X/hgtD/ii8Hu0R1Y3DCyhCblZYzlf+73TjZ+eiSNUOE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hwpnXN5JHAcLb3/MFU5P79TDz5EvnQXlFZiTOJnRvl8PJh3hpjsYzRZTt5jYCnUAD
	 /0mYSfGvxqiJPW7RBLAC2wApFbU4Mr7OpRQj2NOvpbbe3lRV3kLdloE2aJZqZFmezQ
	 KRQMbN7UPeRfmqlWMvHsYkW+5Egn75a6AUBt2P773alHFGI5pdv4yo5rO+gLNxsID0
	 fhWwYd20Xp9EBRiBtP4Rv70NPOU44du4G59jcR/s0Bf1zfz+k2Sdx2TvHuIDFY0+So
	 faU4mmh2deEma3vRPr9V3MGYAmmRo+wAI7HtGt+1F27bP/+mAaskWtRfnwwAT6EOZ+
	 flBT3mDBunkwA==
From: SJ Park <sj@kernel.org>
To: Maksym Shcherba <maksym.shcherba@lnu.edu.ua>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev
Subject: Re: [PATCH damo] damo_report_{access,attrs}: avoid duplicate fmt_records() call
Date: Thu, 24 Dec 2026 12:44:55 -0800
Message-ID: <20261224204456.87806-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224195415.10166-1-maksym.shcherba@lnu.edu.ua>
References: 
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

Hello Maksym,

On Thu, 24 Dec 2026 21:54:15 +0200 Maksym Shcherba <maksym.shcherba@lnu.edu.ua> wrote:

> When 'dont_use_pager' is False, pr_records() computes
> 'to_show = fmt_records(...)', ignores it, and calls fmt_records() a
> second time when passing it to _damo_print.pr_with_pager_if_needed().
> 
> Reuse 'to_show' instead of calling fmt_records() twice.
> 
> An AI assistant helped spot the duplicate occurrence in
> damo_report_attrs.py, draft this commit message, and run tests; I
> reviewed and verified the change.

Thank you for this patch.  I will review this after the holiday season [1],
since this doesn't look like urgent.  Let me know if this is urgent.

Otherwise, happy holidays.  Looking forward to your continued Linux kernel
contributions in the next year. :)

[1] https://lore.kernel.org/20261223072347.65676-1-sj@kernel.org


Thanks,
SJ

[...]
