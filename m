Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4279D606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LAn5d2Af
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B931710FC91;
	Tue,  8 Dec 2026 16:03:44 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 792BC10FC91
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 16:03:38 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58cfeso2881f8f.3
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 08:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796745817; x=1797350617;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Ro4pyVWnMcq+9YFrEXlJE61xbTwr6+yKAz12s4MAF34=;
 b=LAn5d2AfPD1GnOusiXIX7TYNG6SgkCEuxJ5o5jaaFCXnIo9bmltdE5K7InqUmRSXRJ
 v+wIvfQQr7/4rg2TxcBWkf54Lu6Yjqvp3l/9HwNBQXswJ6a+ZkZJRrImZPjMIITUEAJ2
 TaadojlzBIn9bSlYGOffXRod/+YXA/FiQoA59swmB2mfNaO4M3X03ZD6hkkkjp/dljty
 siHRXLZvw04mDkXYXXR+Gm0m97EQrFUqFf868SJYyrpvMniNGvWcfPavbhBHg5JrwD6s
 T7LAnDFKXAVhtf4x64Zb7WtDc5CimIQ0hPV2aW2SYqi+P9hEQyakSbcjjTsJiKfOJXm2
 ftOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796745817; x=1797350617;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ro4pyVWnMcq+9YFrEXlJE61xbTwr6+yKAz12s4MAF34=;
 b=YmFAd4+acmuBQ6CInfhb8Msy3l0Mowxcz7dMtNUrlVGgU6QpYN/fsXBkzeOLRpmtD7
 zN55p0Rrg/sTFnGi1vvAL1eEcgHhbFjPgzXEiXbNQTpqT+gIIUeiTcUUVKFxcX2wTssk
 CaFFJDPr0y3tmED8ukB4CjctbHdtJmWiN0VDXqSXHYRpBYsxL6lwugW9l23FjFf1FSut
 K86QCKAeWUcKwKlwRxA9jUugYaP4Hgw9C3Xjv8OXmLUoWDtiC73DKB0tlW1b61IQsei5
 hpM6YmF1KQO4vxfNVoUAgI8wwupOgUOm0irJkbg8rhB1D+AMIUR7rmSv2P8PBNLMkCbR
 FOag==
X-Forwarded-Encrypted: i=1;
 AL+hErF6ZsUEj8E3OMesxGrlzGGYOc50Ug7vvtao8Sf80a2Fs7dRj6y/NEMR7yaFU1r9RFBThvFmjyMb+dE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHT0zjcNo9LVoGHnXi3aRj7aBnehNLnO1TxpDHZorTJgdGv9I5k
 iOaR5bMkfeKNkcwgEvhKouGt4k/Abd/cCAc8CZFqBi+VzaU1qUwirFn+YsoC0IWr+jg=
X-Gm-Gg: AZFdTZdRKRXHUg8C3gP29rfVCpDoadvjre6v/ydeo4Sp+CNm56dCGMeAEar5++84bez
 GRdva2tz9MGQ8gnjMiPx4ecH3+7f5QL6y57Muxy40eQMm++uOwkjMk4dmNjO3KKe4iZ9a+vfsw5
 RgcpdAj+3g5sSvwTLNfXSbBVv5dYDOHwx5V1nSGebfh7sa0JXa5jtswsz5jIrlPe2Qug1U/BOoS
 FKBtWU3YPrOlX6i1t2Ht08L4gjdd5r8mTo0XDNHx5tYnujJzgUrV1W2w7Cb+Jw2LPGZUDwytf1v
 ElT/JwSLM0Vg0QIPbp+xABBsR4usl46niWNV7kGu7rbO8O42r/3nCUprb0eP4FsFulqkIUngHsc
 2c/psDFWDyXingKKiK2L7iAYO9rN2tZf2EL00b9dbiCp7K/iK7EY46vwOoZFwpVfJDl7cb5sSQV
 bjOqwcdzFsaZMHe1RvwijJh/ojx951lyEeg4r3801U9Xin+qV02nZ7qhEi8H3HYmiZLnRogjXxQ
 YWeatZ6i13wXm8wqD2AQwdz4cjjpDCj+WoWy+fGtes9EQ5C0GaV8tp8iaXGcimtojaXpr5W4E9u
 tNAaQQdzCHJF9wf5XVtaxFDP2KZBvjwnDMDxwoinBsz7tfSoYJKy4u1o/scXAnA2twZdNBvssGU
 zG0XNaknCZ09nzj1b7wHDfA==
X-Received: by 2002:a05:6000:298d:10b0:4ce:5dd8:589b with SMTP id
 ffacd0b85a97d-4d1e2b07873mr21123411f8f.2.1796745816927; 
 Tue, 08 Dec 2026 08:03:36 -0800 (PST)
Received: from ?IPV6:2001:8a0:d6cd:9000:86f4:4e71:9fc8:3183?
 ([2001:8a0:d6cd:9000:86f4:4e71:9fc8:3183])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8b6fsm33321346f8f.10.2026.12.08.08.03.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 08:03:36 -0800 (PST)
Message-ID: <35364aa3-0e8b-4318-87dc-77e4251b0e39@baylibre.com>
Date: Tue, 8 Dec 2026 16:03:35 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] accel/rocket: Reject zero-sized BOs in
 rocket_ioctl_create_bo()
To: Hu Xinyao <huxinyao@kylinsec.com.cn>, Tomeu Vizoso
 <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <2287DB0FF71AB8B8+1796018957.205946-1-huxinyao@kylinsec.com.cn>
Content-Language: en-US
From: Daniel Drake <ddrake@baylibre.com>
In-Reply-To: <2287DB0FF71AB8B8+1796018957.205946-1-huxinyao@kylinsec.com.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/11/2026 06:09, Hu Xinyao wrote:
> When args->size is 0, rocket_ioctl_create_bo() passes it to
> drm_gem_shmem_create(), which allocates the GEM object and shmem
> backing file before failing in drm_gem_create_mmap_offset() ->
> drm_vma_offset_add() -> drm_mm_insert_node_in_range() with -ENOSPC
> and tearing the object back down.
> 
> Reject zero-sized buffer objects upfront with -EINVAL, matching other
> DRM and accel drivers such as panfrost and qaic, and avoiding
> unnecessary object allocation and cleanup.
> 
> Fixes: 658ebeac3351 ("accel/rocket: Add IOCTL for BO creation")
> Signed-off-by: Hu Xinyao <huxinyao@kylinsec.com.cn>
> ---
> v2:
>   - Fix commit message to describe the actual -ENOSPC failure path in
>     drm_gem_shmem_create() rather than drm_gem_shmem_get_pages_sgt(),
>     and drop Cc: stable as no kernel crash occurs. (Sashiko)
>   - Found during a GLM-5.4-assisted code audit, verified manually
>     against v7.3.6 and mainline, and compile-tested with -Werror.


Sending this kind of patch as a result of AI "audit" seems like a waste
of tokens and time. But I appreciate you were at least open about that.

Technically AI is correct that there does seem to be a pattern where
accel drivers reject size=0 with -EINVAL, not -ENOSPC, and that is
visible to userspace.

That would be the more appropriate way of justifying this patch, IMO,
rather than suggesting you're trying to avoid a teardown path which is
working just fine.

Daniel

