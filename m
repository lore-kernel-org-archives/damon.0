Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237022;
	b=PIND1XLTqrKYOOLVFpBKbJZJp6Qd7+UM+bpnxqWMSjuviar4eJrF9EHHg+IlmmbWS8M2
	 wygS64mvL4fbQIEw48zWSmSF8Ry4YCWNxXzHoylIHhj497jA+Y0oXUR41DFP6fcX+0mAu
	 seRcns8Wto/9YPMFoLewKx7Ze3roJw/Bq78+6goOWlzVKhIMKqtRiY39PC/CIgaRvsiA/
	 UmAiyCxkWxkHYT/RDFQdYailkoXxBSaEEI4yywqxmvk4+Ft9rSTmMjLfFo+5s5FqtWfeC
	 HsULTZcTdcGECTVjByoYB1I6yUouio7PISYQcD+u+HWzsN/saAa0nxbj7cknEES5+tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237022;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h0I4YO/AOnvy55UGROQCUJvcs1MuA3ohuEyQJXxidEs=;
	b=3SktvmH7BudskWOostuQiso6gsFNWGHXsMLg04pCvGqdfCVEPS4XTfDsYvLKNRi/jZAU
	 USiMMvJgraIamaUgNBjZ1ZLfAxndb7irZAXxNSpY+kbQFiBIOquWoob/nCRbDlZb+yQCQ
	 4sZOZIUMbRFgHk271qYteAD3uyOEnc3Kit1EomK3d96iYuZgyKl74Jy54MpxZmY5ipZDR
	 moHpDl3v7AANMXNAhYEK3JPHQ6oKWCpGXbX/ACQqnG1HsAO/xjLiLM1o7gRIgIvQxp2gs
	 2PRIwLaFax5W8K8KlFKEJcVtch7ijFwwfDw1DsmVISWd3wgiFy9rUOz4t431VKfIMCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=anWgaFTn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 601FC606A32E
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 08:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=anWgaFTn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CAAE1F01563;
	Mon, 14 Dec 2026 08:30:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797237022;
	bh=h0I4YO/AOnvy55UGROQCUJvcs1MuA3ohuEyQJXxidEs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=anWgaFTnu4iyinU7qoYITt0SMIPiqKjQpvu4g/sbXu/24q6kqUx5moDPff+AZscIC
	 8p+lWloAPVmCGHGPB8uMggbpzHrObaMJRvEkb1H7nwlmpsC7B9hcEsRbQQ1MicDmUW
	 IpWjpkjFWv5wxm6LQhyaSPBEdZDp5ZbKABtzx1RlpbEzf5m7LhtpgOBFfb5BX4V96G
	 TcgrexoIaftfolXBmchBawI6eJH96RF86qDpT/UGZL+ZZLMUwHTRb7JKdePG5SwIWx
	 AlF59saZAZarQVIGLUZb0Xblj4t3QnpALE8m5UAQ9+5EemAPlp393a+T8sgic/b9V/
	 2lJ2WqdMfyP0w==
Message-ID: <sashiko-outbox-268107@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/5] mm/damon/core: fix 32-bit overflow in monitoring
 calculations
Reply-To: sashiko-reviews@lists.linux.dev
To: liujinlong176@163.com
Cc: damon@lists.linux.dev
In-Reply-To: <20261214081643.3788770-1-liujinlong176@163.com>
References: <20261214081643.3788770-1-liujinlong176@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 08:30:21 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1 and 3-5: no issues found.
- Patch 2 ("mm/damon/core: fix 32-bit overflow in intervals score"): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214081643.3788=
770-1-liujinlong176@163.com
