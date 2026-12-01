Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796096049;
	b=KY2NS8ydsvc7c2KHM3ACjUUOrWSQs6KOvZDbPTKRbAT4prvDqgzv1aoHRPCaJfZYwgnW
	 sGJ9WTP14wlujKu4YQM1lQff2reVZp+j7WPm7VoF+bONMKI2t/oNtF1qjGGAAf2h5mO6s
	 TVw/9lOQjoUgwYIfhOjVAvY/v3UA0AzlA0Z0byIjFcV2wE1JTPdLpBSU0mTA8tEET6RqY
	 aApsEIFC1+pC8IJq5QEaANTQpqSrRwpCmKgenzRjvG15a1w4MVZHkjH4yAkpdXoIZTxTR
	 PWaJFMBc/N5FEZ5unc5QCVdmCtAZnrMD9rrJMhp2IdFhXx1ufFrRRQPhNm8wRDcffrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796096049;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=okXnzWJ9zpfcSbHsqvYIZNN/OoIBAU2Sw7s4A4kjlAk=;
	b=GFG8UzrDBksu6qXxfj03j9P/ntbmGugX/il4wwG+CUhpdCufg8NTfUbSbmwJqBubHq6e
	 BweL3sw5RAMXvWUec+xoyvF656IwnY8LuZBk79hzFlvSdOpndpeGg6YmWdFHIG6o8+6m5
	 308ElPpfK4qEb2ZxfNMgJKX0Ef2RtatkE795uR5YDVqnLkc0z9DMsduFPLFWIuq9latS6
	 PmO+5kuFqM8D9niqxHWoUNyQTZrdaJz8BddtXa9tIS7vuuezTky6OglD6EZfG8XZlIa0O
	 z8Fjhv/WmJW8wn2Gw2O4KhQgWW6yoPq9ai+VeczpOcUgStgnIZ05oWIQardyqUivKwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VeElEjTk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14359606A32E
	for <damon@lists.linux.dev>; Tue,  1 Dec 2026 03:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VeElEjTk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91FF31F00898;
	Tue,  1 Dec 2026 03:34:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796096048;
	bh=okXnzWJ9zpfcSbHsqvYIZNN/OoIBAU2Sw7s4A4kjlAk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VeElEjTkRX4DUxizMlE5nDFwYO2zgxQ0vTm8e9v+tIjdOf97v6RQHSmXqN76KQA1u
	 QbH4P/Vy0S6Ts/GyxdlqPhMel0ToFcaaZZm/LJwDCrI5Cmu4196dz21W/KmFzfHkjv
	 V5ilVVS0FMVDtkUSezudOSQJ0fDREfbX4XWi7O2KPRTBpfrGkL5c01EjtXvEo1mWeJ
	 uTWzB8kpozqJh/9n+/VfJ3yUpdsmBt7h6YtgfIg6ZksLdkmvo3AgMGrpD+RXR4XnN5
	 Begn5f7WKObL790h6FC8r7oJzEOUA3DlvZflnw/4AI7qp3aJkzyuvZZHUFev+Ii7Fz
	 vZE6/fMHYYtcw==
Message-ID: <sashiko-outbox-242447@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 0/2] mm/damon: improve DAMOS quota region
 prioritization in attr-only mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: damon@lists.linux.dev
In-Reply-To: <20261201032655.123822-1-sj@kernel.org>
References: <20261201032655.123822-1-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 03:34:08 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("mm/damon/ops-common: use probe hits weighted sum for..."): 1
  potential issue (1 High)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201032655.1238=
22-1-sj@kernel.org
