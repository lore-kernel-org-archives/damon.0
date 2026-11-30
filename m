Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795998453;
	b=DOcnNkfCm8pxSpSV3qe0DudWq0Jz1lirHU0BArxpYGRvRVlGSn4u7jon8gqHipIlg9ai
	 Y2boVXBCG3RoAzd69Gb5/Ameu5ORLkFLUd4DDZBOlOA+Qkp04nrchW6CtNMdxjMxNWYWz
	 m7WtmGBnT5IJg360qB/IJ3fpSYjX9JXlUtys0Xep4VcBKcNO7YWcIKYzIx49Bkx4M0O7S
	 BYjqFW9wPUlYqyLQc+YL6JU53o6qMZNvFFvyHbqoEZtvmd7feTwvZFGfvZcLeXsAEPexW
	 l4N9km461fVQu3RIOnnYuge/qJijE0KtH+c/DBz1kUAnDK0UdtxjSmgpySvjczIlBog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998453;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ezVx9WHrIP3TeGvih2bAYqGR5Rnw/hkJhU/plw4IDN8=;
	b=F8L5NTDnKdm5zyjj5UA2S+6Lk18oX45lO4VFfQo36s2yx2cuvhcDlIy7WHdLtMAWquT4
	 XjdOc07fQTaNdOCTCaQZ+Z6koTa1RijhGX6BfHhQDJRu4C9vpCJYZlUZLjaFMHloaxeUC
	 ybNd8JCXiWgEYCw4R8+4rA5IrYxOJPVtfdFa+x/A1KmbRk7RrP36jioaCTfGWXn1dmnlZ
	 2pVeOz3W/UlLdwG9OvfJtxOeSXoNpoGuTK5AeVu+9JhnvABgicyYyvyYphu/5DZNaDCsj
	 I9yEOEGIHUd2wFkWZV08lJEjziY8NoyAHm5+tkYkMilC/cz/u2gcp/Lm6bEi1EVurlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZfF4jWr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E24C606A31C
	for <damon@lists.linux.dev>; Mon, 30 Nov 2026 00:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZfF4jWr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12C6A1F00896;
	Mon, 30 Nov 2026 00:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795998453;
	bh=ezVx9WHrIP3TeGvih2bAYqGR5Rnw/hkJhU/plw4IDN8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SZfF4jWrfzfj/7fSR9iCHe62gBeFlOHE1fWIZwtpclBTBAntR74xqDeUDwndNCtQt
	 lp9j5RoEEH7KbVAo4vUnZ4pZSDhTRfloUag+jNIbYK42SNf2a/PabLQfD6M+U4eTW3
	 ilcGETHg1HwX09tle5prdhdywGI0ajCEyw5SdaGc+VSGomMqppFsXQKdUvoCj4R50o
	 u5j8bLz/uRa3SKZcBzJGIN69su7LjNbYF5/IWTgg9ijfUeLHyc5HBSRSfRLEbwa9By
	 oP3gi18NYpxzBZJFWqd8/MLtbn08gmBDEoGyX+U/XWye+YzNm+hymX8TCpZMSnQGoL
	 DEdCQbyGIFoAQ==
Message-ID: <sashiko-outbox-240159@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 0/2] mm/damon: improve DAMOS quota region
 prioritization in attr-only mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: damon@lists.linux.dev
In-Reply-To: <20261130001530.173703-1-sj@kernel.org>
References: <20261130001530.173703-1-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 00:27:32 +0000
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
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130001530.1737=
03-1-sj@kernel.org
