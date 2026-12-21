Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846330;
	b=E/tuahFSwZ2e8ELs0ZuHzrKl5XCuOxnJxTFD97L9zTMj7EIr+Nt9MMJ0hHwgrpSOKJMc
	 bfaRQhDtbvJ2YxT7Y4Lk6JlCk/gurGzon55R7EQmj0Jie1lZSr+t2apieOwd8mGMX+mHx
	 rb2Oy5QWuU6zckZ8+3odYUToxsWRapjPINSLw7SMG8yKW6WlWDL66v+xIs7x/TMdk9NnI
	 zizAlEjzcfSNUb6Zvd4O7fQd9R/SzUgLKpmaiJ3VJx27GVQlP1wGpb1REroS5DiQH0Gyj
	 9p/cYtSW5RbWr6zDTfpHtXc+HxUPrhfOtjszFJ5VxwmokPnEqSaeFmahBZbLIOQe+Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EOreGvhTyxz5/u+/2rEVSeqBcXd8YIKajUn7f8UH8VM=;
	b=q0gRYZ4hCPRM1q/v7T/REu/Qk7owYKGOpWtfmkwmXFjgHAGpmT9vMK8QJbsJa3PC+aLJ
	 KWs/WGPAOlusdYm0djyqGKk9TrGlKzRKZUW+Jy2woVCxveP4WmOKBkt7T2m3h3IOy3eoU
	 O2Mcp7TQwGXMSnQUnOEWGbBRbqyrSzBusFRT2RGge7YzMxGVf9fkHB5dzaosaOie5nN5c
	 UY6TSdV180YepyAgXj+h1hJX6tfYSe0FTFfjFPugE6Yj14LiOgCKfdjJUDaR1NDU30Ugo
	 y3sFXwv/yjmn4WeRUBEoUREF89wzfFMgBaM4jPHPq6zjzqKLSB83ycSfS3BuExhms6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AhkgXb6X;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2E3606A31A
	for <damon@lists.linux.dev>; Mon, 21 Dec 2026 09:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C2E3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AhkgXb6X
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f743644693so3343415ad.3
        for <damon@lists.linux.dev>; Mon, 21 Dec 2026 01:45:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846330; x=1798451130; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EOreGvhTyxz5/u+/2rEVSeqBcXd8YIKajUn7f8UH8VM=;
        b=AhkgXb6XOm7LJBhZRrKAAex3xhsy6kRaNU69q84Xl34/JH2jkuHD4IqUluj7bFxJea
         Nc6dT/vlqiPL1EMuD+sDkjowRNn4eRRjTHI3r21ft8gXgdgbEUz5bMuUpcO2YuBBxD7Z
         f71aVbVAFDoA5BSbaXwhHXc6BbdxUXSX42skKqIgLzgUOWS6eLjcOAUJa4z7VbjKgliD
         ngBwTjIvbg/tjBy1RFqQIwqhb2EfW1OSKsTxHl5bE9HYHQ/+DJSWzP8O81E29huFyBsW
         1c+ic+HWnd182FQGcjp0llwPXLsHMNVUMll5Qg3T00V9PvRW6Q0FgXJCImt4W5CL88DO
         acsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846330; x=1798451130;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EOreGvhTyxz5/u+/2rEVSeqBcXd8YIKajUn7f8UH8VM=;
        b=zbuOsD5znqo8PwjREl8YLYAD9KWFIjAp0geizucAK8Ncwq0TMl3DEeuY2S0ziAc1OQ
         EhOx6G9lMypIz/9ugYsnyxxKkx0hqP0csg6brsG4husGh8mxsqy0tiTejLMEuUjlFG4c
         j2Lu3qNNCAMtUjgPyTUb5oIZy9uzHVTmyuFvQ6v12sx/uksol8McQ9ah4Prj8qaggbPl
         8fgVR39QNPalIs1KF8cmiq8ZRnPpOyquTVh4ckX9fODgr5QM8sfw7K97uzBcF80RXawn
         CHZkw9NV8xbWGi4KBBgoQ2QS/waKOEjn5FtgzB5aYvZ/7yiMagg6o6KrNZYBVz92mJ+i
         dn0Q==
X-Forwarded-Encrypted: i=1; AL+hErHL7lruRLuN+VdTNs3qzizxnWuDajtm9TeF78JpR7urLE8+xvmNRQrRtM2SVJVR9TB85IGrRA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEf+YLnslYuo16nrhMdetS6+nPpTocLEDs8kw4Umaoc/yUNQ+A1
	qWCGOzGX80+7hTuuTDAJ4zP32fHRgkv/YoROPeMWTsd9fASdM/2hIBH0
X-Gm-Gg: AZFdTZeIthFSgP4Gjz0sbaCQyLdKBtDkBJhB4zVTIV4Of9lRKKTdKR6kpbRfPPQrL8B
	TI7zirxUGzyEsqURzHPhfeIlufMLFdyYdXBdZuf4g/TcHcW4uHhBx/qi6U59Ict52i1oHmQjibW
	DLT300cR7U1WtGH0Q8qFMFdWnC2GCDzWLKx+vq4GjXglXy2AzfqD0eEjOnmidoppE2yPBLlXoRO
	FKKyxg0ZDs297txTEcNPW00Wa2e0e2ZKFJkj4LnYKSR8e/F/u2a/KWQy6kiBC6XU0y7aj8O476p
	tIJ33xkrIIm6wjh9MqnJhk/MRiuR3Uj6QCD6MFm7N1/uAwBwf1uBYIxS+/rCjbmoYY5hw3D+QC3
	OzYwiV8lLLwHZIvHa8UW7fyfddK0wJgVWUemaRnYOP6vdUkj/g4zrAY+5XNRQKY4Bm/0zsbq06Q
	egsTYaCA4DVxrXVhEaIY6+VtGV9seQr3IRbz/EnC8J/ESMMIOdx2NF5pUW7ZDdttBCdGv6WaBly
	li+vcsyDp+5zQ9rlABiJewhCMQA6xHAz/ESKhzlt87/S4ctBjY9P450MHaY8AU3UNMS6dy4Vzfe
	gXV+aL9p2fqXcimyw5TycdwSzPlPX+u9I9wjRYS3bcFou/H0g0OUK3DuPn/JQ+UXjqz+Wl99y8I
	JZ1tuYt8=
X-Received: by 2002:a17:902:f548:b0:2df:9057:8bf4 with SMTP id d9443c01a7336-2f58cccd57emr58401465ad.43.1797846329858;
        Mon, 21 Dec 2026 01:45:29 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.13])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212744sm41914865ad.22.2026.12.21.01.45.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 01:45:29 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Aveline Noir <jm5905938@gmail.com>
Cc: akpm@linux-foundation.org,
	axelrasmussen@google.com,
	baohua@kernel.org,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	bgeffon@google.com,
	damon@lists.linux.dev,
	david@kernel.org,
	hannes@cmpxchg.org,
	heftig@archlinux.org,
	kasong@tencent.com,
	liam@infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	mhocko@kernel.org,
	mhocko@suse.com,
	oleksandr@natalenko.name,
	qi.zheng@linux.dev,
	ridong.chen@linux.dev,
	rppt@kernel.org,
	ryncsn@gmail.com,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	shakeel.butt@linux.dev,
	sj@kernel.org,
	steven@liquorix.net,
	suleiman@google.com,
	vbabka@kernel.org,
	weixugc@google.com,
	yuanchu@google.com,
	yuzhao@google.com
Subject: Re: [PATCH v3] mm/mglru: clear the idle flag on folio accesses
Date: Mon, 21 Dec 2026 17:45:04 +0800
Message-ID: <20261221094511.51383-2-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
References: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.

Reviewed-by: Lian Wang <lianux.mm@gmail.com>
