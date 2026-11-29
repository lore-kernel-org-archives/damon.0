Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795979666;
	b=TBh9jzB/XvKo91ea1F1ya+6Rz263OsROPIYyOtTFUvkZDVXRKvOfIZs37WUHd7DygD/C
	 WPUr/UqKtROk/GXtaMyrhvOMfQXbN1+hoyp7VTfe9tJ0cT6c2Wx5nXY2pJBt80FK7VXX+
	 Ge2f3giLp/CcFemc/r3DxQdtUhWvxWktWswqd4HMdmiHG6pyAaLcdzWUtC7Uj2F+YIP5L
	 25jM/ll0sweYB1u0MSLMnahymOM4/8oTh7cgj1sFvvGs3fF+kT8wV1eAoARdJCtrePB6p
	 cK23cz3EZxGNshQt2DE4UZ5SQ6LJqV1E1OdldKvL5njncfmA8qdGR++oZMiVNYdXKwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795979666;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qUZ1Sh0+x+PxUSd04DpLnU3Boe55h78UdXb2EcapTys=;
	b=OXOiEd8O0FjcOeagiMgN5Qwk3LxaBTuXavUBYexNrSKLgIVkKDwpXcel9BGrHj9283Be
	 aufSeKfqHOTJgrFrX3dmW+tHyAWkviZExsvia7qVQBt8BGB3bv0eoEHQ71bJvpFo16FZQ
	 CCeybF2pxxqPG2VWdtBUgyK+uA+2Bup3Z9Huw1jhbhB+b0zbRS6aYAB1tPaE8TMBEWK8E
	 0en6XcT3D2cZqKUgGZqqdA1nJzQjgEPYrIreR/qJCeeqmYn8emGgo72zCL8uWjzpZ9mpG
	 IgmsyI2JRDwRsEGRWwkhDhcQ0bUtk+Sm+3CYoMILcIT1YWUZgMriYiYKK8NFbSd1ZUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sh7AAFxd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD1EB606A330;
	Sun, 29 Nov 2026 19:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sh7AAFxd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DF171F0089B;
	Sun, 29 Nov 2026 19:14:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795979666;
	bh=qUZ1Sh0+x+PxUSd04DpLnU3Boe55h78UdXb2EcapTys=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Sh7AAFxdNjDgjxar0h97X7KYRvuvhCITq8vonfdTExqYMf4G/281t3XvSJLpsz6uS
	 /rmx0Q+jFej4bckDv37brPpPe2WJogGsfKDB/1OWStXFtlGTj8cTk0+PgwjNKPXnpe
	 gzQMJfW2iTPAS5kMUstcldPgTyjTlkwBSUtfQ2ONFnoOn0Q1VdexjQrQjGmD5NhIbH
	 3zCIH29w5CqGwlmJZb/z/XmyMwVNUt1mF+iguYCNSri0jHQ5ZWiAgLRZDcZbgQowlD
	 yxmQUu/w7WlU4lVkRlOKCI+HOWOog2IitouPFC/ZNAntrGU82PjH3tLqiA785pI3PP
	 CmeN8866W/pRw==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	damon@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 5/7] selftests/damon/damos_apply_interval: remove unused variables
Date: Sun, 29 Nov 2026 11:14:13 -0800
Message-ID: <20261129191416.92575-6-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129191416.92575-1-sj@kernel.org>
References: <20261129191416.92575-1-sj@kernel.org>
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

wss_collected and nr_quota_exceeds in damos_apply_interval.py are
assigned to but never used.  Remove.

The issue is found using flake8.

Signed-off-by: SJ Park <sj@kernel.org>
---
 tools/testing/selftests/damon/damos_apply_interval.py | 2 --
 1 file changed, 2 deletions(-)

diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tools/testing/selftests/damon/damos_apply_interval.py
index 0bf7768b2006..0ad110be0fb9 100755
--- a/tools/testing/selftests/damon/damos_apply_interval.py
+++ b/tools/testing/selftests/damon/damos_apply_interval.py
@@ -42,8 +42,6 @@ def main():
         print('kdamond start failed: %s' % err)
         exit(1)
 
-    wss_collected = []
-    nr_quota_exceeds = 0
     while proc.poll() == None:
         time.sleep(0.1)
         err = kdamonds.kdamonds[0].update_schemes_stats()
-- 
2.47.3
