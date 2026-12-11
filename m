Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973824;
	b=A6zkDZHJ03l86sVnFaH9/TjWVfA8E2DHTmVFDqiOfvz2gomBl+/LUHmCAJnQljguJ7ky
	 pq+2hdcINWIx+/bjpAeY5nRBi71EEqt2KvjCs6l07KJ1SQ9jZBJmSvQYbsvwR7O7kamqi
	 AYphOnj5Ri02HE1+QN4RVTEuw4ZZWivnGVxsqRvWAc2VFgeS0RggtzcUxiF/mkQRDWd+z
	 C3PX2EKYJf6mhUzm//0wj8hBIMSVuyFKAC3e1b5Lg+fr5T8HCp6Klos6eon2BSQ9aLKIa
	 cDGma+m+ed2FkxthIumSEbcSNmSV3lM84IsxwFUJ6KqAlY0q4233o3lkxiNr44JwPpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rqB7UqBibRupqoSkHr77Io2/X+iFMxLDPEvQgN+0i1c=;
	b=vszxYJtP6nHVwftFLF/63ZbxNNKrtFssk2VDs6GeVIjD7KFRlOT2gFykRlf5bSaaSQVz
	 UyN5m1fLNGweWdGD/qoGvnfr+JDUsI+fjpyzMgLZnAuFyJfhxcCGLF5LsHZoglWYKZPyD
	 +m8a+CxtzpheyOZ/Kj1rg9AHaMX8kxuOClCddO9fpya1zs++OLCjCQGHmuWr9fNBPgRpr
	 bKsEjQVM58xmRcnb5HobTsGqSDWZpacb7q4oc5oGBDIwgP1hVgyj6Pk5/2LxN96MrVkzb
	 oOs2bkVd/WXjltBf5iymhZQ6bZVYwOZdhXHhkNC7dyF/bU/rDq3zlSItWDLuiaoMqsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="C/XJV/Lk";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 499C8606A31D
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 07:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 499C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C/XJV/Lk
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so3001495e9.1
        for <damon@lists.linux.dev>; Thu, 10 Dec 2026 23:23:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973823; x=1797578623; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rqB7UqBibRupqoSkHr77Io2/X+iFMxLDPEvQgN+0i1c=;
        b=C/XJV/Lkph55UypHACMBKEtY1vqZPwTmy3SeKBrviZVjxDsQmLzPLUS1UeN4EoXoGh
         Sbu1n9OBnOHsf33cNBIJzEawz3FfDcYhi+OK0S7b0rYrM3XhShnQL+wzRhYxpG0YrIFD
         z2T8nmPysvVBWQB/1LTRcpNqrHPMu6IeTqJZ0rrGijOj6r7nQ0m8TVVB2PKqQTvS21WP
         DveUpWeTfTkrNO+0Bc0dtisQU0xN9UKi11WgJJfPbeXLJeXRmZRf9P1OVGdXF2/MxQGr
         ffhOkd4Q0p5VXH4wJgKOQA/AKe/PsycfK1qVrHhHfWank8ynY3aCyrTRgtt8hfw8tp3v
         Y/pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973823; x=1797578623;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rqB7UqBibRupqoSkHr77Io2/X+iFMxLDPEvQgN+0i1c=;
        b=tNOR9p/cf7GDzpANcIxZoUd+zMJwrbHH9HyCtinL51g5HmdpQR85XXb09wG7Ebc/gF
         my2yInJd7D9bMPXRiQ2X1nGjh8mS2pNjUGBfHMDhuBP2K2iIuS69Qy3JhHCNTgD5jTld
         W5sL1ghR7aB+0k6mQj4SibK50HMoW4qKSSKR4pNIXsxlhvddzk8UyRvv0WLVD2sBc/Lb
         o2SvXnSKQJseNASowZ6RJwHZKXCaEjM3YWqWDKmBDYB+moMb1ClzwcLQ8Wb7eqph1xvN
         SDf6R4rCULLFoaT/pb34pi/RMNaGfRKL6yU/EzW6Wqz2CbrZWQ2hQf5nhAeJwm1wEUCK
         pliQ==
X-Forwarded-Encrypted: i=1; AL+hErHQRgIPQsBpr16lxwyL8UG/rL5ImU6qPtjPVzET8jytfonS6s9giKQ3kVPXWw8yXaU2RcCySQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/7Utmf9Nm12q4eYk0ip1Kwk7pWgwP1U73sIV/wAT2J46yOYA+N
	KsBWqesE3uGC+Qy2FKJSwWHyzJvYQ4A+WSZWsTms8Wu6a5qgMPpGqoZb
X-Gm-Gg: AZFdTZfxqurRrxLf8W8PUwzkbWkWlPFiqjfbafpNNiVeFAcL1Ws6jgZXLDq5Kqs9PzO
	nVYTCfoDk1hYd+JVkzUvJZa9f016Y4RaKG4cd0y01AC0GtCF+8T3iko1ImOijHtGZcAlvbHl//C
	z+9o0ubn91Y5nfR6ww/KFCbV3x+7E4bf88Q0E5OxX8e2j1abfavO6jRYqiWgwkDFiqRzqER5Ryh
	reznzhTdyckFwb0iujrBebyBew7OvZ0q8BFmP3nBp/VZlUtQUrHctKL4VMzbS6qeQuFVI+OyuQD
	hg2e9jdW+QwksOXRNzdA6T21xuzCz6cwnf/h5rLGp+2O0EKQEuNIy/4KL4XhDO8XgI0aIzt5IFV
	y6texTv7w08cQDbXw1BV5GvPxCnDRR5rytL5ZUORxv7GPpjljBlUmbmy51h9ZxPge2OOMJsRUn4
	/7+Dvyg7qRN9ZD5HIlmp4cWr68AjFoDQvs2dzn5eTC/Sl74vBHrIZ4JzyBgAzSxL0Azve3i6uqU
	im/LIVGWtcKF8Y8I1JfgVfB+rNLJaPQ/eCrN2bzvg+Ot/kmJB1Gum20ylByUsEQI2P3epIB6G1V
	xzUmNleJRm5uEo2fOoqeYVPBDPl0A73IwauJPg80u0OSvB2QRbyDItN89jtHUw==
X-Received: by 2002:a05:600c:4e90:b0:4bc:2463:d83d with SMTP id 5b1f17b1804b1-4bc27a06ebamr29403245e9.15.1796973822672;
        Thu, 10 Dec 2026 23:23:42 -0800 (PST)
Received: from barros-lenovo-ideapadloq.lan ([2001:818:ea89:7900:5e73:4c2e:6c44:5c72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a47e991sm21599075e9.6.2026.12.10.23.23.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:23:42 -0800 (PST)
From: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Krishna Iyer <kiyer@crusoe.ai>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: mm/damon: CPU TLB hides THP accesses (damon-tests THP 'always' case)
Date: Fri, 11 Dec 2026 07:22:48 +0000
Message-ID: <20261211072250.206907-1-bxrrosbusiness@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211014919.93383-1-sj@kernel.org>
References: <20261209192616.314864-1-bxrrosbusiness@gmail.com> <20261210021341.94285-1-sj@kernel.org> <20261210161528.13158-1-bxrrosbusiness@gmail.com> <20261211014919.93383-1-sj@kernel.org>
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

On Thu, 10 Dec 2026 17:49:18 -0800 SJ Park <sj@kernel.org> wrote:

[...]
> So increasing masim's working set size in proportion to the system memory or
> STLB could be one of options to make the tes more reliable.

The STLB is probably the better guide: even on this CPU the reach is
2 GiB on P-cores and 4 GiB on E-cores (per CPUID).

[...]
> Could you elaborate what exactly you are trying to do about it, and why?

For vaddr i would clear the accessed bits as
set_pgidle does, then call flush_tlb_mm() once per target mm per
sampling interval, outside the page table locks.  Like any prep, it
would only run when the user asks for it.

Without a flush, a hot set that fits in the STLB looks idle: THP up
to ~2 GiB here, and 4 KiB too, since x86 ptep_clear_flush_young()
does not flush.

Flushing per region would be costly.  On x86 a 2 MiB flush exceeds
tlb_single_page_flush_ceiling and flushes the whole mm (my first mail
wrongly said "the range").  In a worst-case test (6 threads, 1000
regions, 8 vCPU VM) per-region flushing cost ~10 points of
throughput, and one flush per mm per sample ~2 (n=2).

I have a prototype on damon/next.  With it, 16 MiB of THP goes from
0/20 to 20/20 and 4 MiB of 4 KiB pages from 0/20 to 19.9/20, with
about one flush per sampling interval.

Is this what you had in mind for DAMON_PREP_SET_FLUSH_PGIDLE?  If so,
I can send it as an RFC.

Thanks,
Guilherme
