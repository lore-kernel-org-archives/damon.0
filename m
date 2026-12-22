Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797920244;
	b=5JYceC7e0fYUjgqaywoIdXtAJpkNLN8E06RCsXqHuLA0i3qfkL0qh2WTO7i1KVNDQXL8
	 O6XUYd8RqYqBSY9kkbHmGjIstoz+3FeXOMCacTo8jr4esmZGvuBFWxosMCKgepeYMnEXx
	 o+uaHnYoBRvlqESQ3Rm8mo74JPJkmmpiPqlZWnPRhYfCxTns2wOV7PuyveO6hd7sKTfNa
	 2chVuQ3oizEyfggO77mTHpxVAO+Ohu9cdA9lrl6TGrxVJyKxc1t3QOq3jE6RgL/kdJ908
	 bK9fTEthTCT0CG0FvTNjmX7zJZK6L/RzObQt6qn7RrQZgNeP4hjPrc3wlhlMCe3vmFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SZtMc0g4HORNRdlrKJcjGIIhj18wSbzP78hBqwJBVHw=;
	b=hpFRHVzcQfUnaOjvpGpHqi4ndTYY2AJTZUisB3hv2kqU28e6tlbFeo4UBnv8a8WxoEz6
	 8AWT/xLtdglAR6M6r55Y+eSh0TWLzLRBxDZhIJ5xNGavBwB8ivl593Bxbe86mqFARc7dh
	 /6NuDc3Ao99PerU9lJiwLB62twLZgo/KteRq0nfHx0WQtytc9MHaEzAHQaOftj444buR9
	 H844t6MUeYarkj9Dw9uHqRgS3zoIHCwuS7eGlYehhhqjaRi2Ub+EzpTfRbcX9fR1wzVG6
	 8rt44rEXtHfJpA6+K0HmJVVp2x6d0cDJKrJwUh6s9a4+gyS9DE6FDMDyAVTpa8ECUfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GW+OIRX+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D09606A333
	for <damon@lists.linux.dev>; Tue, 22 Dec 2026 06:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46D09606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GW+OIRX+
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-862990b7bbbso207178a34.0
        for <damon@lists.linux.dev>; Mon, 21 Dec 2026 22:17:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797920243; cv=none;
        d=google.com; s=arc-20260327;
        b=g/pp1taP1GeP8QHge4utnL0zBHOhbyavzzQuMMJCaS3nha7EYTGw5kVwrMezv1/Xgy
         KMD9xy06u8cOB3ZyOvbQaQ1fcwCRAs2OOcK+kyYJVveLjjCxMZUkVT9hHg7hYNHWotpN
         DIPyCO6Bl4w4YgOLc2sNaTCPKn1XvYbS7DWCupUWsKdIWBStNX9NVxhNNDGn7rv6XIMo
         Xg2Yvn3pbWrU+TM+zEezMUj0LKi0Mc+2my2OBYDXDEjQ59h97S5SwvBdln6G6/M4+ccB
         BMXxlVAIhwpG2jBuH7hyrvYEKBysNUYVMO7gccYdSSLP7nDsAM2frC0BpNI7GT4fZVCF
         rmlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SZtMc0g4HORNRdlrKJcjGIIhj18wSbzP78hBqwJBVHw=;
        fh=HwcxJW67xjqvziEOHBlHsBi/mmtjKFVkny6fcrVB/Sg=;
        b=XTwXeE5G1COR61zex3q99g3Qdf6jis1gJxPFvqFM4D/be1Q0itL0k1wuR2QqtKqC5Z
         vqwJmiVfYXM4UqHX9EwLJWLQwqgXWu0kbuawpORvHeoImhta/TywWwTRL0PAaZ6J4/7R
         ZeVr7glci6d+fVAMi3GW40uifK49wgo8B94V8ich6Z9baqNB1p8+OCyIMeq4zC7VifaP
         fwvJRoGENADr/foR2T0ZdNSmvuCbQTgxTAexSFJVNxXcoYjuaK7qPWh5ke4V4SYmJFPY
         R+mHJzI+94ZzdHckv5irs8hAsvZg1k9YXcdKAs14BryxtqLE58NKg+EBNpBky7u/Q+eF
         OIGA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797920243; x=1798525043; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SZtMc0g4HORNRdlrKJcjGIIhj18wSbzP78hBqwJBVHw=;
        b=GW+OIRX+qQQkbtIYSg7vO+694w29PSzA0D2vhRYJm/batar+HjFc8FiISrmgzc0bH3
         1rkl+/s2VeQLmKSRPqgUyNiecL5Kg8AwyQCziuDc2go/sbeEReFJKvp9MHzWcwTfu4nl
         yGlYaU1UWv6G7YhZUA0ATyVLDmTL3TDvNM3DHUp7BafsfHiSMyL8AlJn4y+SHaYmNzIk
         Boqe5mrjAaz/EAZ3n2iezW5hvPw5x8jNzwju01VtGTCu1+ZdxZ0lzdCyHnTlEs2GJudE
         lkHBMucKOUC4NTiJRMkgIDNIFbnqggB56kEXDNS+Mddi5ro64kDI91AUugRa2W88tI/Y
         U7Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797920243; x=1798525043;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SZtMc0g4HORNRdlrKJcjGIIhj18wSbzP78hBqwJBVHw=;
        b=jlRAf+lCrLiK3Cf0hBzDrQDfbwLeSKgAJv0g5wWh75Kcisuj29uD84rHFxazSPAJYk
         K9ithzmDqkYPGeiO0iTR31uS6l3EV1aaSCg0evxIA3dRrs/npynA1bLL7R7Zuh9TCT/S
         zH8fMOczeqKjn7LfRfw+E8W59Mr7uBFr575ngkwr2Hc04+McnIhlZffDXkOgJ6BplOeb
         GXpRhYcr+mpMpPxl6hZQL1sZDHoTRXEZ55uoiagDiHoqF40kJfst1rPz4S+quGH0ccOa
         Awin9lpOfpfW7dlLILXk+KuX70eWXXZYzUpev6KWwShnq48wSCkISmEMgfbOlZBHzi4i
         wEyg==
X-Forwarded-Encrypted: i=1; AL+hErFPw+FiS3lxAnqQ8q+T/dlu/nqx6ztjtOMJoGhiNTOllfxhkdmg9vfXv6vUJxgIqCyb2vw7Ww==@lists.linux.dev
X-Gm-Message-State: AB4q+uGRQ06AeKbTUbC3/NufS+W8FHoPpO8wCvCY0V/dearKpSPNoiqb
	BkcLoUmBbojk2RFrW5hLzXAGzLqjJRoWAcZJx6Yb3+kKFomzJO2A6yCLbm7SsgByTU07T4BjQXM
	4t0rHm7YKQo4naoNe7HBEtZv3FuZJOuk=
X-Gm-Gg: AZFdTZd9yOjo686hPd1+FEsqwfT3+19PyrrvTYv3f1HzYj5iBadmnW12SyE76mNXibW
	Yn86OobUVqAdzf0zzejz9QS9fNnRzT8/UZG58lKie9dgInDwWn/PF9VlUdjcaf8rAanhykdEwQ5
	natkLrwbdvkc0Ti40ceROzfXHoNHI5eiERU+kSwjFdrdRMuutFIhMNi3xx0NAk2w0XUx6+wGXew
	5oVv+yjyWib22/C9ywyUlauo0oe6JCFaZc12FjnQRMNrvMmrq+i/z02zyUDl2ETdKcGVJgR2e8y
	zx2HpIvA29Rk/U5YkUVIoo18+czl9NQtRkQW5wXoiZZ/5MIQP5daSpxGACokZnBD5qKfcbE0b7c
	iwjeJC2zMAtvLkAH4SzuZwun7NkjWpUxkRYGRq0cl7cDvU2DhAw4SLFTamKIfmp8y1kexmNMesI
	FshIGUsDMbLvRn6NHtSGtcxmcduWMKuKqQ3HXBApOklKg6dJeP
X-Received: by 2002:a05:6808:1b0a:b0:57e:e1fd:f9e0 with SMTP id
 5614622812f47-5899e4ba965mr970131b6e.41.1797920242984; Mon, 21 Dec 2026
 22:17:22 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com> <c72a2803-6123-4a31-a46b-5476dd557073@kernel.org>
In-Reply-To: <c72a2803-6123-4a31-a46b-5476dd557073@kernel.org>
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 22 Dec 2026 17:17:12 +1100
X-Gm-Features: Aa3M54okEFy8rCwko3f_TTBfpyQT5FjIiuqc2uuLuFSpMM8w3cX_FPrNDXZaT3k
Message-ID: <CANOyQmF1SE5-JCf+D83=dp+8xhsaG6VVSQ_=o6_Q6jpX3xJUUA@mail.gmail.com>
Subject: Re: [PATCH v3] mm/mglru: clear the idle flag on folio accesses
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Barry Song <baohua@kernel.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, damon@lists.linux.dev, 
	Johannes Weiner <hannes@cmpxchg.org>, 
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, Kairui Song <kasong@tencent.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Oleksandr Natalenko <oleksandr@natalenko.name>, Qi Zheng <qi.zheng@linux.dev>, 
	Ridong Chen <ridong.chen@linux.dev>, Mike Rapoport <rppt@kernel.org>, Kairui Song <ryncsn@gmail.com>, 
	sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
	Shakeel Butt <shakeel.butt@linux.dev>, SJ Park <sj@kernel.org>, 
	Steven Barrett <steven@liquorix.net>, Suleiman Souhlal <suleiman@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Yu Zhao <yuzhao@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 5:23=E2=80=AFAM David Hildenbrand (Arm)
<david@kernel.org> wrote:

> Is this urgent? If not, it shall be ignored [1].
 Feel free to do that. Happy holiday :)
