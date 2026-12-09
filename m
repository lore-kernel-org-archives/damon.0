Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804272;
	b=cxmtSn2SL+NyfX+IIlijfjz9chS3oCyIWzAqrWov7UcKXc1enlm2B7E8wNKYiIA56Ug/
	 fCkNh+IlSBmICmjVskNk5xAKM8vjE4NSEP+4mHFAuqVZifz3Te4ZDypQZfMmz83jX5ugX
	 fGh9l4jJJ+6AEIkEmry0LhfrOF843sDCjCVBkTxRzlGlSrLjMem9sHjNsuggShPcpTqy0
	 82iuSriaVO3Hd3CZWVQXv+dTAB1/atC0hlG1VYdqrx5iRkZIX5QwA2wv4uUYXd4tD/j5I
	 Y3xJNDB5qY2Cq4hR/qIXl/xicRbfozUFav49BGLBhcvZYBdg1unIulclPJSZ+4HfvRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=Wob9zTiMmuQu4cR55eGD0KHN0fR1OdkF7yy7gSrwYmY=;
	b=CAzaH+8O20bouyBG5lsAg8kha1Koi1ywoOZhXrtd1Kpwsa4fnoBcQ26VxykmMegyHeMN
	 AvElqXOxwsxrYCPY3bIgAxGtZ3N/msW7gIFjzQ9Hca3v8vNfx2/zmuN9ErspACsukILOa
	 fBKrCxwyd6W6iWhp98N6XF5Q0LtAZVu0XuLPByZALDaflx+9qYo6Vr2mYeWOAT55379XY
	 h5V1dV6A7oBs/gtWwvX59G8Y9TUnNWAoL9wD9/9bfyHKajZIl/wUS6N41U7W+EOastJr+
	 lZu5bRywEYIIF3byZmXn28WkeV3TZ3FwrUg4JGQYJ5+tjjyjaCphmBfkop4Br2buLEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tF5coQzA;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A6F606A32D
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 08:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63A6F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tF5coQzA
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so347212a91.1
        for <damon@lists.linux.dev>; Wed, 09 Dec 2026 00:17:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804272; x=1797409072; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wob9zTiMmuQu4cR55eGD0KHN0fR1OdkF7yy7gSrwYmY=;
        b=tF5coQzARA2VRShol8wqeHNb8oOHcovmHkakeeouaGRiiXHewvWPwrPJddX5TFHRlq
         Bjy8hHWm2w0kecRc6gth8BXGaqCPNHxqGdixXr0LgkvVhkfO/IgEYjwcwICAzS1sc//4
         fJe9Cu1Wkye5Wmamd9vbIUfa0FptpGv4YRhFsbIUJQB9HyW5I8Ck4Ap5YLKmHYLvQ2cx
         bEApr26nGmeV7QjLSiO7up7j4KxqNJspkdLpJ8Wo4HDAQiBkFRicew/IUHyiOqaCYLdu
         jhA3sis8eqKJEGrSAxB98r64GcgOyVIZ2VhZ1gcjT2lkk/iBexf4wE1xCwWbyiuxPwQY
         EtlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804272; x=1797409072;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wob9zTiMmuQu4cR55eGD0KHN0fR1OdkF7yy7gSrwYmY=;
        b=XTzs0Ggb2VCwlh3Qt8mf4w5bRcdm0Y5+Urmfjcb4d5fT0jp4UnOsTC8iKLQvxABrK3
         zAofX2Xs05FAplpw1XoqY0kHIicmk1x6r5NneYzXRE3J2Fm415d41c9trF0gv34YRzlv
         Dd8nt/1IXLAVIWzF5Hm3xZohJrpYEJt45ETtm01dRDIpXFrqUxRVGgmj+de6PEMLkGqv
         4c+XBZFpYIKO0UXLRhDm53CbKvH1Ro7YPppeTAjGu+VGTmCZ59/VzWiLzpcYEX2y27xA
         FHJvj+VSP4n1U3n2u5rGJa7gU1oU4MdjxQCDyJhJRpXxYH6f4dwqLzb5i5nkcX3+dkhi
         x6rw==
X-Forwarded-Encrypted: i=1; AL+hErHRzeCc3nYmBI+j/0vfgUh2m2di9pebbRdmhcPrNOyC8No6eRcSA5BCmSqF44mHmzOoRfwb2w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGyKSJnvSS02Avigwtn8tykLDKpBxAohEPxSTuKtkfs/BdWfDWu
	EQBnWEMPIvunn1FmDRFaHsgFuAiM33pSI3OQkwznakymjHT+9WRFrbf2
X-Gm-Gg: AZFdTZexIRg/318EZImJhewsbjVweXVfmOESM4DkjsSOOmlIHrxjwQaLaqn3Y79vNoZ
	7ombYXvX85ZYrCBTUBTxzgkVKlanBtXuU+p94XVrP3AGV01V8/kg+QtKtO3DRMCMXai1tNVFfjg
	jzUDqgbQbskVbbBFOT3fx1w41XwTnYdQtbYDzNpwgcrq8fQhDvzO46L/EbqLu4TkIi1esOg0stg
	f/6SAnykrRhEXBstJLIibuZmJqvOcH+23OsSbgqbMtCCXr13lZ7cYRYr3nn1AvU6DDJxgWBi00X
	H0oJhVgbMLWcD818cMCMGh48F6mPVrw2/1QuXUipe3SDSnYEwKGN3nsA2vW4Tf5HuoLhU7SCT8S
	Aiv5s899caCN3PrRcbQBA1xa0Veh8bwswy8ltSGg0cddkNvXbiKg/jZ07kkfdGWdegf9Hd5VgUT
	vDq7MZk4Zs46Oz9vFpcxgJ3Y4xGnM/8YebnQd1LBnOUFysqwbcDD2/89tvfzwlV3r9TBYTgySVN
	zKxPeHp1ywLtoNGALpIP2dKcfZ20XVG9bujh77lGZt+vyL9JFSSwIWwKQRYTAZkrtRcZ9TWb7yD
	CYxNENk82WpY1ZiphI9IXNanldgLERD3wpcHbrEB4c0qrVGRsD8Dd+rDv0V+33E=
X-Received: by 2002:a17:90b:52d0:b0:3ad:47ce:3876 with SMTP id 98e67ed59e1d1-3b86f85719cmr2187833a91.61.1796804271710;
        Wed, 09 Dec 2026 00:17:51 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([139.177.225.225])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8846509d0sm1070095a91.14.2026.12.09.00.17.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 00:17:51 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: SJ Park <sj@kernel.org>,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: David Rientjes <rientjes@google.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	Fan Ni <nifan.cxl@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Gregory Price <gourry@gourry.net>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Raghavendra K T <rkodsara@amd.com>,
	Bharata B Rao <bharata@amd.com>,
	Wei Xu <weixugc@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	damon@lists.linux.dev
Subject: Re: [Linux Memory Hotness and Promotion] Notes from December 3, 2026
Date: Wed,  9 Dec 2026 16:17:32 +0800
Message-ID: <20261209081732.5855-1-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209062805.92250-1-sj@kernel.org>
References: <20261209054944.88433-1-ravis.opensrc@gmail.com> <20261209062805.92250-1-sj@kernel.org>
Content-Type: text/plain; charset="us-ascii"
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

Hi SJ and Ravi,

On Tue, Dec 08, 2026 at 10:28:04PM -0800, SJ Park wrote:
> So I'd suggest you to continue prototyping and RFC implementations of the
> extensions for you, without waiting for milestone 2, as needed.

I'll follow the hardware sampling work and help test the CHMU path into
DAMON as the patches evolve.

Thanks to SJ for clarifying the plan, to Ravi for putting the CHMU
reference tree together, and to everyone working on this.

Lian
