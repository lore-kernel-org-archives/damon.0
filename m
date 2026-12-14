Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261929;
	b=0yvggVcXy4uFZz5z2gCqt8FGOqDY+f2BWeGdbmb4u7E24xv+uDGdRP4T8szg5gMJexlW
	 YcRtGfL/nx+op8jtPUybiF1zsK+wQfnNJKbOH0qhpE46ZiZAEguaGxP2TBtK1A3XYKVJk
	 1dSJifepR0/U6irUQjJCYilVQecf4kLhC7PULzaA5vqSnpgJ8DjYwccBwG49Ap3xJ6mH1
	 0ouf5VVmjLVEkEWzgutYnJULNmbMi3qu8wLaXNRUbQ40wuFJ0B78NBcXz8B8gqISMRp4w
	 w9KLFSjxkUxVkpKIeJjh/OqWTBEMByHmQYI3m3mpcSciKzw3Y6P2l5x4YROvx9EDNJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261929;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PM7A3b6LcsgWhq3XeCy5cxPpCvFkiTj40Ah6nBF0y+Q=;
	b=K37DIqMf4M5kjUPTZhKB7Zm6yu21fvlYdbUjJv6Qr1pMa+1BSSBPySacQm9M564wX46L
	 AOy23u5w3dyqkthIm3EMHc+DKOudIzmiQJoNPz+e5zNtO7fKfo34IJ9wWkCV5vEa5VztC
	 tNOPIgOJAyc4l8yySLxaRFVjfdRgGrFsGs9TzeuCUBah7PAIndLHk4YkvARVrG0RYoOt6
	 lgXJQcpmOPg287zE+NOR9bSCveXzdeap616PCVw+tI/ytMQWloXc8DN1HnQJxTTF22bIo
	 DOU/hYhj+Mzvv0Y9HDFJ+pPw1/GuJHmoP5ddgnEzbT57t4lkzqZKgFbCAhlyilnwkIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aaVtg+Jz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 894AC606A330;
	Mon, 14 Dec 2026 15:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aaVtg+Jz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4C951F00936;
	Mon, 14 Dec 2026 15:25:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261929;
	bh=PM7A3b6LcsgWhq3XeCy5cxPpCvFkiTj40Ah6nBF0y+Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aaVtg+Jzsz9xGnCI8dF5n6qHJ0YNICtYBsmcjsPHRoU/eMUX4IVzmhOfScnzjqt4W
	 bqXthP6czyPwbpqKzequcIWUc4kOOd9fcTxjNIH9Z5UgoL+JC5VPYKJ2SIGDLAyou4
	 d5nG6x21Phsk0FuWHAcTdbK9j5uvG2vXwEeqTh/aSgwOx88AInUObY+xugGhEH36Cf
	 pWp3JTOVYfSYOTAbeFTgZYkT7W36KEiqFcgar7NLelfg1bZl8yTJ+NyPvONMBqiDw2
	 +qmMuovJK0IeJVRpzXX5oWnPWR9d49i3jsfrJDyHZbkBJ0U173jipTfsN/gEmaLyiW
	 PnA1aCs2EGSpA==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v2 0/2] selftests/damon: add support for 32-bit systems
Date: Mon, 14 Dec 2026 07:25:21 -0800
Message-ID: <20261214152522.97165-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214081531.501398-1-lienze@kylinos.cn>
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

On Mon, 14 Dec 2026 16:15:29 +0800 Enze Li <lienze@kylinos.cn> wrote:

> Hi,
> 
> The 32-bit overflow fix series [1] needs to be validated on a 32-bit
> system.  While reviewing that series and preparing the DAMON selftests
> for that run, I found the tests fail to start at all on 32-bit systems:
> the size and age maximums are written to sysfs as 2**64 - 1, which
> kstrtoul() rejects with -ERANGE.  kdamonds fails to start and the tests
> exit.
> 
> Make the selftests work on 32-bit systems.  Patch 1 sets the default size
> maximum to ULONG_MAX in _damon_sysfs.py; patch 2 reuses it for the age
> maximum in three callers.
> 
> Tested on both 32-bit and 64-bit systems, and all selftests passed.
> 
> Thanks,
> Enze
> 
> Changes in v2 [2]:
> - Use ULONG_MAX, obtained via ctypes.c_ulong(-1).value, instead of deriving
>   the value from the native pointer width, as suggested by SJ.
> - Add Fixes tags to both patches, as SJ suggested.

As I also commented on v2, please share the revision plan first and wait for
additional comments before posting a new version, from the next time.

> 
> [1] https://lore.kernel.org/all/20261211030914.2026084-1-liujinlong176@163.com/
> [2] https://lore.kernel.org/all/20261212083126.596414-1-lienze@kylinos.cn/
> 
> Enze Li (2):
>   selftests/damon/_damon_sysfs: support 32-bit systems for size range
>   selftests/damon: support 32-bit systems for access pattern age

All look good to me.  For the series,

Reviewed-by: SJ Park <sj@kernel.org>

I will add this series to damon.git for-next tree [1] after 7.5-rc1 release.  I
might make minor commit messagee updates if it looks needed.  So, no action
from your side is needed for now.

[1] https://origin.kernel.org/doc/html/next/mm/damon/maintainer-profile.html#key-cycle-dates


Thanks,
SJ

[...]
