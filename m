Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261507;
	b=N6ei4PYUzEMiJdx7n1WBYWM0bi1XsSzyIqXBDl/WwB/5cyZ92O8SeJiHZZF9Isj2s7ab
	 Kkt5WqMeCSTe8wTAD6cB8S+YsXu1fgNnow1seokw35V0Kss58TG1ZKWLOt92CFKptkWbr
	 tj3EcVi754DUtHpPR7Iq5F08z9Cng1j5fZCvEhkrVaztFewWuVDN/kqQb6xnH/jfC7Cip
	 +w8SGeTYFM7y4L7EAfGEs9Gotsh24HJ93vKZWKb6r+w6KlV63OUQYWlOHoOI9FVEJddxW
	 Wt9qo6+XMX+QtpZLyEd0/mnEdoLfCTGhJSIXe57+DYVbyOGgktI6D6PS+mdLwRD/fqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261507;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=W7MdLVDmeeixi9KH9h8LrpgsRbhGm4sFh+oEKseq2CY=;
	b=Hp4JgtuBL7SRehEXI+60K6pUgHSiGL1B+DWmhrK4lQwhB8eMnhVuHGDPa0TMsxXbajNH
	 lqqALlzxQCa7rm4ywomR0z7JLzJORPVOzxw1DTivH+R1GEsfvW8LOPAk88gCLf+4rvPUk
	 vRTzxniX5mWC6KtsXT41eWe7aggsvBCTrhp8QSSIz197xB/20jbVde+88LwJ7gBro7bxj
	 rgxfQf7CqXiivLe2xJ6em6mMLBUDIcnZ7y5mF/nZWtjmHDPw/NVcI7XqAeek3aPRnwssh
	 lFDrlyZz0EYm1+PU8A1okPmkR90K+Enf2NZqbWFZ0zilvgqqpZgIgkQ2NwS9ROyApMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+sjbAKp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31DEA606A32F;
	Mon, 14 Dec 2026 15:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+sjbAKp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 976EF1F01566;
	Mon, 14 Dec 2026 15:18:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261506;
	bh=W7MdLVDmeeixi9KH9h8LrpgsRbhGm4sFh+oEKseq2CY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J+sjbAKpGB4XU5xkENmr7U7fdFFL2wvrJaL3WUA19tr8If51aYHYeeqcTbZc1Qo8S
	 BjiCxEiT6SLw+uOHGzRBq0cNE0U0iqlB4Ehe7w1ZBsn09S1A8KDjLuhw/duciUrBa/
	 ysHchTxQm3o6Td07oLZwaPZBdDO5Is9VzBRBC2XI/Jcvt1+2jGRbOReHnVDx1APd4L
	 a8gZ8L8FOmmQNbagcXvi4ikbb6ZmhYfHz7nh1+ggi/0taAC5dqqG+3mApRoiVSEIKY
	 NEDppxzvRObOFxyQ8ZeeAX9TA0JGlA17xnZ2ocaW6OaB3bRvYjNOfcXtaIf3OZ1r5E
	 snFxmAVdLCGiA==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 0/2] selftests/damon: add support for 32-bit systems
Date: Mon, 14 Dec 2026 07:18:18 -0800
Message-ID: <20261214151819.95903-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <4cf65a09-5e3b-4082-89e4-06549436ac27@kylinos.cn>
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

On Mon, 14 Dec 2026 16:21:52 +0800 Enze Li <lienze@kylinos.cn> wrote:

> Hi SJ,
> 
> On Sat, Dec 12 2026 at 9:06:20 AM -0800, SJ Park wrote:
> > Hello Enze,
> > 
> > On Sat, 12 Dec 2026 16:31:24 +0800 Enze Li <lienze@kylinos.cn> wrote:
> [...]
> > 
> > Looks good overall but I left a few comments for minor things.  Please address
> > those.
> > 
> [...]
> 
> Thank you for the review.  All comments are addressed in v2 [1],
> including the ulong_max conversion and the Fixes tags.

Thank you Enze.  Nevertheless, from the next time, please reply to comments and
share your revision plan before posting the new version.  And wait more time
before posting the new version, so that others can comment if they have any
opinion.


Thanks,
SJ

[...]
