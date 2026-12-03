Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261993;
	b=ADIXUaf8f1IcmgbCqC47tpdCNx+ga7IXGa60dJ0fjE5ELLWJlS0ryJMX2bqkHbWnvuvn
	 7mXaEpG3Jt6C6oyVxQ7v7wbyknfcIzHuKzo2wxfotqfpG2tEoKVpBN7Wq5R60aCE38JeB
	 rKyZ7QvXn/UMQZs2juXY+LzDGtYyNbJt/oNzuVOjDdpsWTbpbs9cfWIxPtD6CpusT87Kv
	 Th9HtR+gBwPOjOQW3b5N7I7NKUOJbsZaMAzHIVp4BdSlzy5XMMxHhzderXDA8xcF9UUf3
	 7Nmu9KnhgqMzX+mufWL9AG6cF4G5PKxtcUM8GHuTdmwH+3HrdFLMt/OlvfI5vVC4ljg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261993;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rql+MRkLj6JR2XCnzu0eh2BvgeMG5GiMcFy8HdBWxFE=;
	b=1i+eHVRuRbcM7kss+GxlOdngKhnKAkH4leQUpYuef1aCVY8LZ975NLnZe77I/+mLrwkn
	 AsoroenEeIcQNeifuI4VOEIHPwkMRI5RdQC4hZQvxi1EL6EeyLEXUHz7M7x2TDC3DLfmE
	 bxcNjf+IO8BJbd5W3BhqiY+BTrbchuvAHkhfC+FB0JSW877lvL7nJH+NYBWASR3vWVbmH
	 7RsIMkmRrwRap+ANwdwKhJxdON1sZYSq3LdlaGUzkEOdNqnP7ZY+6NRrUEb91/0g2B21d
	 3vkbJejawS2LqgP76sR8PJOKlimt/fGWmi9Y8W0w3ulz5YCYA08O9qRGF2/BwYMDeYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgYLGGHF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB93606A322
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 01:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgYLGGHF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BE8D1F000C1;
	Thu,  3 Dec 2026 01:39:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796261992;
	bh=rql+MRkLj6JR2XCnzu0eh2BvgeMG5GiMcFy8HdBWxFE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PgYLGGHFcxhYr2q4QZ64YdpuWYNXI+yuk53E+xyh7Ramy+M3I/TsopiFOkwxFInLp
	 EnISQD01tS4WIxrREgMUUMU34T9athwKjNgmvQJoJyzE1LQN6l66KVfa962ApcyjoC
	 HoK5F6MLBVNVFDf0NfZ4B2EFwXModRDGQSa6g9F8bkWidETg2ynYlUT4nB2s2Ak0c+
	 OVqdeUIg0/z7WjEKBbzCuD53KBUJJA6VSdx/HLAacmBXh7xGdM8ObAelKybhKUZR+F
	 ny2/o5ixoOkkCpwXDDlg571rEhCtXGsRBELcjo+9brywbhD29FBvbzT7/T+ZjMZNt3
	 ueheBrGaNDE1A==
From: SJ Park <sj@kernel.org>
To: Aveline Noir <jm5905938@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [RFC PATCH v3 2/2] mm/damon/ops-common: use probe hits weighted sum in damon_hot_score()
Date: Wed,  2 Dec 2026 17:39:44 -0800
Message-ID: <20261203013945.1143848-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179623279152.18.12629425945716322074.b4-reply@b4>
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

On Thu, 03 Dec 2026 04:33:11 +1100 Aveline Noir <jm5905938@gmail.com> wrote:

> Hi SJ,
> 
> On Tue, 01 Dec 2026 18:28:31 -0800 SJ Park wrote:
> 
> > +	return mult_frac(num, DAMON_MAX_SUBSCORE, denom);
> 
> The remainder times 100 in mult_frac() is still computed in 32 bits,
> so it can overflow.

You're right.  But it is hard to imagine if this will be a common and real
problem.  Do you have specific use case that this can be a real problem?


Thanks,
SJ

[...]
