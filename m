Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827088;
	b=0fexccMAp+4uofZEHEKDqjHWf+LET1iwe7Tdkt69Vi9vWGzwC9FZ8pjNglmBOc1YQQFu
	 s1TqLG23Kj6Vj0WdZEBQ5k5fwxXt5MlayOze8jPe/3+FBEOGBMrXsvBNicq5RPyXH8gtk
	 2cdT9jdLL0/SyiYc4m6mTNyfF1vPS586OJSNiwgjRRlZ8M91SwqUN2b6AUj6oD+XzU+F/
	 ecCzM4lvpehAHGb83IclcpW++1r9Np/XqXjz+BNYOwGJWc6vZlo9yZFyDlfcbXde380p6
	 RUuBtg8jIQjVuPV/lg8Xi9SbtFLFDxnGYCW2wMRRQyXtDc6TKngOF6qBvO9BsmBso3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+V7csZKQeQwtIt8GZzDKeqIVLrTtVvy6W+T6O6yXzdY=;
	b=L5be3cgFvRBaXhtel0AnCshNh+GiKWta/brZhW107shtypRDaOcqwWWiSCGd+YnCv9B7
	 P83JxmBHHFbGaTSmSzl7k3WPzkRLc0vPAtQFjB9vNd5r0sibfxAsQb6UYX6Lzgn7ysrW5
	 9zy3kJBFp9Kua+J1//CXUpqmhZ7fz5qbFFATfCJAkFUmnl5U1YhRrd4NrjTmZXuq1p8lz
	 DV6oPmGiuH6BzZe8Bkglwc4G1HoMXL9B+lANC8GGOBHviUQ1SJon02fj8cR57aySp1K++
	 zwcQJmRXEYtHTafnQF9Oa14s42qFnum2/L3esAKF3wdsx7Xzusnx8urF1KOfipkr6+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+8j9KJv;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85151606A31D
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 14:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85151606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+8j9KJv
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so7838655e9.1
        for <damon@lists.linux.dev>; Wed, 09 Dec 2026 06:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827087; x=1797431887; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+V7csZKQeQwtIt8GZzDKeqIVLrTtVvy6W+T6O6yXzdY=;
        b=L+8j9KJvW9OfQiGKuI+uLmgB5UMErveZChipQ3000wA32bpJ0WebC1dvncfhuFZG/M
         4yCMeBRfbZMGwWNScfIyAD/Ys6Bp+l7uCL3wknTrtpgxPcNgxLnVewPltsrASficAtxc
         liuo4ksj4c6G3tjtC4EbTmbhDk3OPT7lSS7q7BvVXZxlYUOeQ41kFDb3w8K1SdAWjxvj
         y7oQ3EDwDbpTYv+Y51I4fDhcnr9rnDug8fP0NVW5a2MJMeeYev5BL4mKh8tmMaj6Ee2s
         wueCDb9OVS9ubJOdzRv3tnqF/zvFE8YREePkgTmPBAOh5j4KS+4osCrSibo5MLOUbhvV
         XeDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827087; x=1797431887;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+V7csZKQeQwtIt8GZzDKeqIVLrTtVvy6W+T6O6yXzdY=;
        b=Dx3k9LDP1TPd4mgW2fk9E1S1l79gKr2kmGlhadcAk+z+2lB0mN0Xg+jmuBWF1wK80e
         ehTOIQHsaicn/0NSS9sepmEewyE0vZ3wc0N3sXwn1GfoZzSUzMCWyPBtXfKIzNGEsd6P
         pewUBKsjndzDkUpjJpl7vHx2M4+YmxtFLjNnV15IbXuaQOYodPwQf0K4gyrTg2A054YK
         wse26bOcHrSJtzg2otVg/po/LY77bleztc0s/FnsIB1bOtSYFOUlg4I9h908RxtosMEF
         RLbRLaM535Bi6XKzR8/LOR1cNYnkXvgQyjVZ3knpQr7ZGENj7U2p+VuMRcHccsq/23Ew
         pEDA==
X-Forwarded-Encrypted: i=1; AL+hErEpOna3M0Rj5pU3qOJYOz1fDj34AEJJABS0YFXrQHqxnAmELmgViMSGG7PgBE+fosCKHnOGWg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8ZTbPDZdV/ZPonzyaVWGys0a+2rNF+xJZOWyHExcCSlJuRAwQl
	IZgibYZ6T6LbeGvXIw0K0jVurWl36m927Jq8bDXIbYfMzxkPeeaJFllXqYFWDHtb
X-Gm-Gg: AZFdTZdOvHnmH38MpSv6JvANwyN93/LAhxL8h4N+arq/xVCpYspSRTN8DJmz577pi3X
	iU4IKp65GExSpF/jNRpAC/v6bqWurwYNvRHxqRSML7H3P3W8t843ubO1oDlLaNcWI7olGH7WCbi
	E1WOahbyTfxwEjZ7yhNoRPPKXAopcCMZQwsjaFwoZEzxvoUWVkOiY+FbOK8hvm3TvzluN2ydLHW
	DfusyFdqilmZGOkD68UytMv/VWxNI8pvN7HwoGMODYU8126QoeQvmdm225dAXdJoxFtg+ILgeeK
	xE9Gy3kxANJFNb0pNuAsDmIFNTJHcAGn/Gj2ABUGHZWGXq2lElFTYmkFx5aov+sdxUaFuWedRg5
	/f/HCfn1U2UKJz+ZMHEgVsONs8gbI9OB8uZ6OgRqMEHLJooS4OYRdwr9+ZMGkOpXbq2Lw+SsFvd
	XAZVnxSTm7wGxZzGenUe8eBnn2zjhCLuxSDs9zgp/xeLq6rtPrdfD24YZjyc0tKpBEWPQEgRPWq
	9jiV8F9SYdWdToaDv4PgZb8K0VxkwAz9yDkD8TdzeIz6b2XpU97RS9Th/ySmdDEABj7IcIffVkn
	bgezH4s53SxtaMF1tEWLNehE64xttxrbCYweJAE8O+o=
X-Received: by 2002:a05:600c:474e:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bc0ed0c5f6mr54983285e9.11.1796827086681;
        Wed, 09 Dec 2026 06:38:06 -0800 (PST)
Received: from [192.168.1.85] ([2001:818:ea89:7900:b672:72b5:959d:7309])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11cf9aa0sm42319675e9.9.2026.12.09.06.38.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:38:05 -0800 (PST)
From: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Date: Wed, 09 Dec 2026 14:37:44 +0000
Subject: [PATCH] mm/damon/core: fix typo and grammar in
 damos_apply_target() comment
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-damon-typos-v1-1-af6579947c78@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNL3ZTE3Pw83ZLKgvxiXTNjU4vE1OSUFEsjcyWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgCvm+VfbwAAAA==
X-Change-ID: 20261209-damon-typos-6358aecdd927
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-mm@kvack.org, Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796827085; l=1895;
 i=bxrrosbusiness@gmail.com; s=20261208; h=from:subject:message-id;
 bh=qlRsAG9FK/D8wT4ro5+uwJGnI5M6pVVVhHJFN5tNqXE=;
 b=l/1eW5gZQoix0vK6KVX/eMeOZtdfQ2BF5+RtZGV5bhmoeQDwYD9vvzzv5ByUDtVeGDnLzIWgb
 666vs1M38HeAZ67ad8Z8hq9WFBJtJB8Oo+zTChpWxXp6R/T837yN/Nn
X-Developer-Key: i=bxrrosbusiness@gmail.com; a=ed25519;
 pk=KM1QkBkYvA3nQnry8mB1NdkNa6LYq1rcCFck9zuD41M=

The comment in damos_apply_target() that follows the
damon_do_apply_schemes() call misspells the function name as
"damon_do_apply_scheems()". Fix the spelling.

The same comment also reads "and not violating", which does not match
the preceding "doesn't lose". Reword it to "and doesn't violate".

No functional change.

Signed-off-by: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
---
This is a comment-only change, based on damon/for-next
(1ae6517ac9f7).

The "scheems" typo in this comment was already pointed out by sashiko in
its review of the RFC v5.1 of the original series, and SJ replied that
it would be fixed in the next spin:
https://lore.kernel.org/damon/20260411180333.79709-1-sj@kernel.org/

The merged commit 2423bb5fbe81 still has the typo, so I am sending the
fix.  While reading the comment I also noticed the "and not violating"
wording and fixed it in the same patch.
---
 mm/damon/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 948029ec65cd..090f18cf9961 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2984,10 +2984,10 @@ static void damos_apply_target(struct damon_ctx *c, struct damon_target *t,
 
 		damon_do_apply_schemes(c, t, r);
 		/*
-		 * damon_do_apply_scheems() could split the region for the
+		 * damon_do_apply_schemes() could split the region for the
 		 * quota.  Keeping the new slices is an overhead.  Merge back
 		 * the slices into the previous region if it doesn't lose any
-		 * information and not violating the max_region_sz.
+		 * information and doesn't violate the max_region_sz.
 		 */
 		if (damon_first_region(t) == r)
 			continue;

---
base-commit: 1ae6517ac9f77b72f0ba72ac4850a2f707c9e1c6
change-id: 20261209-damon-typos-6358aecdd927

Best regards,
--  
Guilherme Pinto Barros <bxrrosbusiness@gmail.com>

