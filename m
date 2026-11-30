Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052786;
	b=TNrbOxUjzOElvUqfGhs9Z9fG2d3lo7u6YhEqrx/MD1o06EicXPoNBUTAqZHL+XlugXdP
	 eyglelpYXdxxuKzQNfQFpkU7iyb7T8hsUzpyRzuOm4PhkZ6pfAUQxell1DbqYZquXuKXL
	 a5u1ueUkjMQsOI878XNjFZoXLN3PSImvEc1B9MtzO/z+gX8iniRtoV8hVBDvJDx20nw8G
	 fDQBVepzD5np8xPOt/bKC1Kk7Gm/Rilk9J7QJJFoRSx1imh7QZ5sc7aW9S58fCXrM11n/
	 EpBCkaNktTP8mVNh3BwgKfgshM/tasSUgCkFb/dn5gLjJBX2YQ+GSqClMixlfCsfaIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052786;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9NAXIL2xjgNrJ1HGKvIq0+SKScOPuvMaASKiNL0JLBo=;
	b=LEKSeAXWV3ARn8t7B2W67/oAvIPzAyJuLWx2nYy7Vdb9bzjwUcdY37tYJrio3ICi4Hun
	 2AtrW2WXOgxnPH1gPGibSdOuc0ZMhEYJQOh+ioXCMe605jDG4z1vvSLJi8fC0jayLOdjL
	 h0VGZuun3ozW4PUQmKdefDM0HajDvdhzE5wwzRMkmuErQ7ev9UQviuKy1ueozq6WTOCMW
	 mbzW9sFgM373sXQu9S0Cj45EyWVtebaC6d61lH/wpS/F2rogY5pY3GqCqfe5rux9UUPha
	 Gg3uIKNGvv0zZwCH8EBdwaJc7Z37/sgEzZdG4vS2TdBvZv74Z6HLxWXdTHItE1UQ42Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lhgDJIRJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD847606A68A
	for <damon@lists.linux.dev>; Mon, 30 Nov 2026 15:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lhgDJIRJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C7621F0089A;
	Mon, 30 Nov 2026 15:33:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052786;
	bh=9NAXIL2xjgNrJ1HGKvIq0+SKScOPuvMaASKiNL0JLBo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lhgDJIRJcZmdbgtmhmeZz/AeC6Qrg+aZ34xwhU8HXkK5AqlLalpAKegt3VI9Lkl9O
	 cbaIp3fXgaOoivPZwYmwyxrU0SJPCuwR+IwTHIZWIipyUTnatO/C2x/68OZFglLgnd
	 DompBIFPHAzwaKcJp0ntS9oP/bd5xcHrbwNdLjnf4jWk67XcbY7IiPgLx619NfsWxM
	 I/14v1jD3ahi+RMx0BAucIR9e2ZDs6t+KFvELgxbvAVaMbjZ5/Qzwq5fMvFQyYCIOW
	 TkW7hubJYuYfPpuk+F9T/Clk9N9+pXzLKEs7QEZ44VdiKUdSrt6PWl8OUBjC2SRCq5
	 pqg6XD+6s7aYg==
Message-ID: <sashiko-outbox-241503@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 0/3] mm/damon: treat DAMOS core filters as a primary
 target selection method
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: damon@lists.linux.dev
In-Reply-To: <20261130152242.90137-1-sj@kernel.org>
References: <20261130152242.90137-1-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 15:33:05 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("Revert "mm/damon/tests/core-kunit: test the size cha..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130152242.9013=
7-1-sj@kernel.org
