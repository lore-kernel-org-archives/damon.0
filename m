Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397483;
	b=5o8+PTH6MYK8KORJjLq9obDtHGYIYWxbh2a1nGDiDPtvsZvTWg2Rb9Fpj7Qlq8uXI/7V
	 y14CMftR0HkXZ/9xbl4BRElvn4md94oKxhWBb0Zx2VMe9XELNHKTClhMNw7aZ3C+9eJxV
	 U16hxTX/6W4Qy7uugXz1oucIl+xWNEV4OQlmrJtEykPHf4qki+W4uT+eheQY9RLZxY0AC
	 arB69hLMBNo4tcmv9iOR+n1lbT0cPuPpPLBn85V7Qu9TH3z1BF/6qYk080WfyXkTYVPB5
	 f1hd+1nWfX7FgrkLc5UWPiLhrg3o3yvNd6nIdMiQNLalp7YD38ltI91LU58M+pAxwqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397483;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HlhXqHVGzNe5LDUhHCWCQKHswjvCWPjcXTbIIkEg9DY=;
	b=uggPvWthOInsCBtQOrm/EvwAC5fowSJ/H9wRCz7BLgj5SAucBS8fy1yYjDlaTq5U390i
	 G8Bhj7P048jONNgOEJqccl2tYStMPDASnuQW2k3Rc9mYQjsNlVWUVsKDXcm26QaU3X9gv
	 Ot2vo3cT7cFJcnhwSwv/Kr18WbiQ77DsRFUV2VCmmRoLxxzJAvD41Z2Cd19W/ah1Av8z6
	 oeSeSZEPWgTQrsVRnPcaZC1whgiV8psdm3hdsLb6dbtjIDQ0R2d8Dk5eVepwKKwmfdR1T
	 z194knshjfX7k7IYkcB49z56UsHp/v+GiVaTo6OFxWL9aHirbU22zMG1vA4m9Lyu6nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wa6uWG5Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4E0606A322;
	Fri,  4 Dec 2026 15:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wa6uWG5Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93DE51F00897;
	Fri,  4 Dec 2026 15:18:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397482;
	bh=HlhXqHVGzNe5LDUhHCWCQKHswjvCWPjcXTbIIkEg9DY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wa6uWG5QPQTJfQdqRq3g0qe/Edwd3pCoyZ0tFdWvsSc5sHADEYXMspe4YMMjW7zhN
	 K1NCj/c64RBilE7XoYyPPymj4l+odzItJlOUUq5p9N8zqpst4nKMPvZ9wwUsKuUWno
	 KhKMmMpArVWMqoxVsZ5SLFO1Gn69sbTd/sHdy3lzHm/+tVmyc7pIdAmb4rxJRVxsEJ
	 59KH6zw3u61d/HNeU/f4IM7mMgAEoKaJGb2CW7uFae/Nx6PBx+w7437inW2Sf6ahcu
	 q1GjNqrNTMu8YoPLgpH6Yfx75f+rpCFGeMJN+s2+wfRTHLJIoPQe5UKjvwZViPFfQU
	 Q+Co8DtejQfSw==
From: SJ Park <sj@kernel.org>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2 0/4] mm/damon/paddr: prevent address wrap in action walks
Date: Fri,  4 Dec 2026 07:17:54 -0800
Message-ID: <20261204151755.582087-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179636379461.1106205.17118044826561378975@skku.edu>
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

Hello Kyuwon,


Thank you for revisioning.  But, from the next time, please don't post a new
version of a patch without ensuring the discussions on the previous version is
completed.  Please reply to all comments unless it is clearly there is nothing
to reply, and share your next version posting plan.  Then wait a sufficient
time to ensure no person object to the plan.

On Fri,  4 Dec 2026 15:36:55 +0900 Kyuwon Cho <kyuwon.cho@skku.edu> wrote:

> The four physical-address DAMOS action walks can wrap their cursor near
> PHYS_ADDR_MAX and then scan almost the entire physical address space.

Please mention this is not just one more time iteration, but could be
indefinite times repeat.

> Split the fixes by introducing commit so each can be backported
> independently. Each patch open-codes the saturating advance requested by
> SJ Park and carries its own Fixes and stable tags.
> 
> The conversion-hoisting optimization from v1 is posted separately and is
> not marked for stable.

I now think the optimization is better to be made together with this series.  I
left details about that and more comments to patch 1.  Most of the comments
also be applied to other patches of this series.  Please read and reply.


Thanks,
SJ

[...]
