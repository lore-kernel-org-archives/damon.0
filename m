Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872815;
	b=gSMoCClbyzmmlaUmGOmDPggmCS8KHP4Z21c+ksJSD67bJKT+9KKSCCjzBOBMYNMgkjho
	 nD6/5TaZYfnMvT0ff+9oBXkL9Kj+eGv0iZQkKiin0U4/oraa8WTnJs1lgCENea4diic1K
	 YC4gsdomhKqPT/tP5PU4OjZoUzkKRkMgIGtUgGPEuOJl5kwmhhLuOGuRYRvF34g8aS3x4
	 uRjjXc2txvC3arpSByKOWXq8u5FJ4j8Hm1f0y9m87vDM2JuecK7pTnXPJcofZwWV2lsTJ
	 ZyY6OIgoWAsE10yPGwzgze2F1LmyC/hEN0QbhK2ih82m4jYsqaEk+Od2TqvztWe3I9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872815;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=e5j4CsagoX4eBskOd7tldpATLdEmqg4X+k9jAC/OnAk=;
	b=QslaIGGJdgI9GmZ/5F3eOmWElpncBdOPlcwf0JyV+EyO2P0XXnfSBUrKakSHd6KoRwKw
	 FfMDmX+f0+yMC0EwKRf9azi3PpWX5g3EoOW00rIqOguqCbTXmarGs/qe5O2AiEaqddYe/
	 QitEFvoPTb3REQfpd7Cb7zviMOHtSk14mSXUBSiaLXt7wcovhthg8IfmdlRHvFkumoY70
	 7nC9hFrNIKf5cJMRC2ki0Nnl+ZT7ZTSXdXF1XXA2ZxYxnoVJWdHnBFrG4tQzUtHBkDVtN
	 ptilJAcV7loUeW5MGDGbpBIU1bY3BO+p8Alu612RaBMe+7eQqxLxMbyTUSX7oY8sx0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxoGrG58;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DCC606A31A;
	Thu, 10 Dec 2026 03:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxoGrG58
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD1001F0092B;
	Thu, 10 Dec 2026 03:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872815;
	bh=e5j4CsagoX4eBskOd7tldpATLdEmqg4X+k9jAC/OnAk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oxoGrG58dsiogioRrdjwptSvJrekwAbkVryM3N8zsVZU0V6YCmVWW2GgegpWGkDFW
	 vDje4/klP6qnT8S9xTfItbNJrN0jQE4NxNxovri2fC5fri4vlRaKlKY/aOGvpxCviK
	 /nfa9gKhxJi5ihR4NsFCawhm7SD3ze9T4yFj2NVbJl/4HI5getl+CXKpYutEla+/ky
	 MG8YaaDhYIKu6E0feF8kDSQSXfCnP47IuRKleolWhdc/9KgtomXiLEFMPr/vl04zZn
	 +kzZVlWe6na9uAyhzRdiw5oeHx/IpK1f4gAZzvlFLF5PpHpU8Gk4lU1uylGPsb6yJ3
	 ZBIu0DH7aHVaA==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>
Subject: Re: [PATCH v3 0/2] selftests/damon: handle early access_memory exit
Date: Wed,  9 Dec 2026 19:20:06 -0800
Message-ID: <20261210032007.95586-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210021206.112209-1-lienze@kylinos.cn>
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

Hello Enze,

'get_maintainer.pl --nogit --nogit-fallback' suggests Cc-ing Andrew, but seems
you forgot doing that.  I Cc-ed him.  Please Cc all recipients who
'get_maitnainer.pl --nogit --nogit-fallback' is recommending, from the next
time.

On Thu, 10 Dec 2026 10:12:04 +0800 Enze Li <lienze@kylinos.cn> wrote:

> Hi,
> 
> Both tests start access_memory and read DAMON data while it runs.

I think it is better to explicitly list the tes names, E.g.,

   Both wss_estimation and damos_apply_interval tests ...

> If
> the child exits early, they end up reading data that was never filled
> in and die with a Python exception.
> 
> The v1 made them fail with the child's return code.  However, SJ
> pointed out that an early exit of the target does not mean DAMON is
> broken, so skip instead.

The above paragraph would better to be put at the end of the message.  It is
not appropriate for git history in my opinion.

> 
> Two patches, one per test, since the checks differ: wss_estimation runs
> access_memory with 'repeat', so counting the collected snapshots is enough
> there; damos_apply_interval expects the child to finish, so it checks
> whether the scheme stats were filled instead.

Other than the above trivial things, look good to me.

I will add this series to damon.git for-next tree [1] after 7.5-rc1 release,
after fixing the above nits on my own.  So, no action from your side is needed
for now.  Let me know if anything is wrong or missed.

[1] https://origin.kernel.org/doc/html/next/mm/damon/maintainer-profile.html#key-cycle-dates


Thanks,
SJ

[...]
