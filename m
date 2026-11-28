Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795906921;
	b=TSjA71FZ9ZDAis8I6Rk6oHu7Znrk7Ta/wyUPg5Ke7m6DxSAvMwPOneq67HFA8yzw3D6c
	 1goWs8W7JK9bFfdAKibN3GJgbquYrJS1f26gY2lCpK1kf4RAHPn6qSku/DYIr6GLwQ4xl
	 ovl0eZm5xmFD8+qvyUXw2xjqwC7y0E3NLf0yu1bcgQxY+O59mMdbBpjqw7gTWvIW2eRuP
	 kGmbJXEijehRiJZ6mGNUl6fyjxEtvCW0sulHsqnEjIrOoXjB3KFN6YrAIkY+XYvw1xmj+
	 F9dsEYe1lxFYP40WlP5gpjDpkMmVex6ITYb2IUz2wFlN5OERI7tkJjUY96rmwfpuZyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795906921;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QmvkBrtrH2O+jjCSf/h2HIykHfHHHBru7ffhr1zPAkI=;
	b=AT6Ego34y77MuGet6R9GSng/p9FpTM8vYBJ8kMWg9C7hboTUPSFMIZ4rtZMTzQjpFe4v
	 yNJRIJO2z3tGiE6eo7cavU/6gKdpzf+zlccrG8DlZUxJX9q2TLuyQgDNX8hVplNuhAG94
	 gtwmUfDpIW7okISp0ySmaEf6jve5bZlpRYF08GO+qyfTkqGB46hW/VGJb64UPKYNSXsEo
	 LKzeQjVodBh0JyUm7H7eZ9s8ps1Ywj0qDGVd4AdeXEh/t1STu1+02tCVfTPC/+NB8f6Tf
	 sqIcK3NagZn1K90aI0i/ad6ncwwDzWiA4mBri8S3rSGxP6ovWTu26lQNYMORqr/JKYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ektxQW6w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E44ED606A31C;
	Sat, 28 Nov 2026 23:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ektxQW6w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A7F61F000C1;
	Sat, 28 Nov 2026 23:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795906920;
	bh=QmvkBrtrH2O+jjCSf/h2HIykHfHHHBru7ffhr1zPAkI=;
	h=From:To:Cc:Subject:Date;
	b=ektxQW6wqh1kMw1f2pfhTwXFz29lixwLnCsw1YBY6dDAl9yyYIHHaNnCIZAoeZE+Q
	 r+F1qQ9vR6IpO7T0AMmGDRyqE8/w0D3YZ8X+3FjEEo8QBTu8SrK1W/5NMDtpDsLmLU
	 QiqaZDKU7/GqWgsr+y34cTsywJpPkeCaSVsFidyCto3Tn7gZOA0Eti6Qtye+4A+tbX
	 TdoHJ8Gd4KfZcs8mPn/bdZhvT4XK6ByjTLopY4e+4TCIp0YWqg5BTZ7A6JnYtCN9+Z
	 ZH4lfzY0zxnQL4GtKjWbFKTA+QUCL4znBuJOjGpgXpsl65YUqQNYCUhObp4GlMuhEl
	 WqThUxk75iTmw==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <davidgow@davidgow.net>,
	damon@lists.linux.dev,
	kunit-dev@googlegroups.com,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [RFC PATCH 0/2] mm/damon/Kconfig: update documentation for features and kunit scopes
Date: Sat, 28 Nov 2026 15:01:50 -0800
Message-ID: <20261128230153.590355-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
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

At the beginning, DAMON was doing only data access monitoring.  DAMON
evolved a lot to do many more works in addition to the access
monitoring.  Kconfig documentation is not updated for the fact.  It also
does not clearly explain the kunit test scopes.

Update the documentation for all features via patch 1.  Clarify the
kunit test scope via patch 2.

SJ Park (2):
  mm/damon/Kconfig: update for features other than access monitoring
  mm/damon/Kconfig: clarify kunit scope of kunit configs

 mm/damon/Kconfig | 33 ++++++++++++++++-----------------
 1 file changed, 16 insertions(+), 17 deletions(-)


base-commit: 23cd682622886800b912219e307cf46a99f69c10
-- 
2.47.3
