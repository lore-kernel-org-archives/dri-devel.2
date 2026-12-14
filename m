Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCDB4606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 23:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TGXnDIu4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 47B4810FB2F;
	Mon, 14 Dec 2026 23:38:28 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97B9710ECC9
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 23:38:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797291500;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Up9FEye0FR+JC5beX3gi7iicPZS/VxiPM3Og9+4ifq4=;
 b=TGXnDIu4fd3bZPutj3ETspmbiA7rnjl5dodUiZS4kgJM63b7489eBNeR7COnNyS/Yk2oex
 T+qsj99FwvI/XMZAJNU9FLbvnOuy492o+7FoZa4UdjLm1pAOI7EC70v1vx81oT6TmryTtP
 xRZwk03mVX8b0JfVUIl7H1OuddnqJuY=
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-573-K1WIfCfZMhixVWwLYqU3Yg-1; Mon, 14 Dec 2026 23:38:19 +0000
X-MC-Unique: K1WIfCfZMhixVWwLYqU3Yg-1
X-Mimecast-MFC-AGG-ID: K1WIfCfZMhixVWwLYqU3Yg_1797291498
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-38a3ad5fcb9so88735eec.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:38:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797291498; x=1797896298;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Up9FEye0FR+JC5beX3gi7iicPZS/VxiPM3Og9+4ifq4=;
 b=uJqqHx3AzVh63olLNu1vUGuEvbgRxzEk4ocJq7+P2PFcN3c0gHL0LvvkNZ1jmLBWRA
 y+Y9dge/4EVBZBJs1oa8CYSDUTTtKOfNilN5MtU5Den7CHGYRcQTTfpFAzTYS4MS6yGY
 YmS65XGfgq4nnUkBqBL3sCHcrj5lFaElcXKpAuxAqLh4vglmW3iZAOEv/U/nDiTr+JCP
 CWj6S804Eb7ZrtFox6RMN9Kyi/JjwqubEeRk1bbKiT6GvHirqrifS/i/zS1/v2d5A4wf
 fpCgGdsoJZf3GlWv85f+u90r4tiD/QwfHc5GAxGIeKL35TwrQN5JXmjsxvHRPhgikgxv
 pCGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEmgeyy43es9Z6WXn/2txtL6qYRT2qiTVhYfijVV/bEQryV1tVHOTEw3iF5G+DRD5IaLyPY4+kDP2g=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGJ0pGAg84ji1Bm199ZajCPFCI+PveZlVG4bfTTAJwpkRy4kzWH
 k22EXfzyxIKcyt2Z1nrS7SOZITVsoAnxAUnKbZzwW77Of5+4tcFIMffcpfgEItfEKQsqsD9WIF9
 H7VkqmkfPTswMjDpI90oyfzclaOgg7JYU6FNlAugRBcByvliMAZaAhWvpFwLVXjpOvmGrEQ==
X-Gm-Gg: AZFdTZdAoN2Pk1eBQOu4XHBefMjEvWrbLv7ObMtsPuNscwJ2d/f69S3cBn4RtfkVrhY
 /m8kuAZdSQU8lCj3bhtZmlbq8tbQm7xmF3tkvGlBWTSH7DFPaq7DdJKy5x+v7ErbSzgG9kTGnuK
 GAiJvWXzfKwmBFZwKRwKv5pbn6DO1KLW0EN1uedKU4aVSkXbY1lFMY92VIAPNkAjTRgMFZ8F4aZ
 6u9WzR4sFYb7MTYsttz3swikaf5jtjqcQoK3IS1W37O1Y3nWxWvbx3d6/jK8S1oCFhdmmTRY3YS
 zxt0orhrk0O49QJuqKDPfAh1Xmx1OLg5/KWd1SqkC6S8vJHqtjICOknqhh7ByzFHjAtWSzZMazQ
 FWlbsRV+thl6p09LxrVcwg1w8Q7Uv5uwMQcS0oACS4+VuJZ6UgSHS
X-Received: by 2002:a05:7301:618f:20b0:38a:3d57:ac0 with SMTP id
 5a478bee46e88-38a3d57141bmr758299eec.0.1797291497616; 
 Mon, 14 Dec 2026 15:38:17 -0800 (PST)
X-Received: by 2002:a05:7301:618f:20b0:38a:3d57:ac0 with SMTP id
 5a478bee46e88-38a3d57141bmr758275eec.0.1797291497113; 
 Mon, 14 Dec 2026 15:38:17 -0800 (PST)
Received: from rh-jkangas-kernel ([24.20.139.33])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419f7929sm276972eec.11.2026.12.14.15.38.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 15:38:16 -0800 (PST)
Date: Mon, 14 Dec 2026 15:38:14 -0800
From: Jared Kangas <jkangas@redhat.com>
To: Icenowy Zheng <uwu@icenowy.me>
Cc: Lucas Stach <l.stach@pengutronix.de>,
 Russell King <linux+etnaviv@armlinux.org.uk>,
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Michael Walle <michael@walle.cc>, etnaviv@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, stable@vger.kernel.org
Subject: Re: [PATCH] drm/etnaviv: set the 32-bit coherent DMA mask later
Message-ID: <ayB95mKVnhX4ZmiV@rh-jkangas-kernel>
References: <20261210-upstream-etnaviv-dma-mask-v1-1-82eb9e1ad8a7@redhat.com>
 <7f60677a680b6189e2256253feb0db5b6b904b28.camel@icenowy.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <7f60677a680b6189e2256253feb0db5b6b904b28.camel@icenowy.me>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 5AQ9QPY7ita5nwsB22Yux9upAlLuGzxdm2Xwx9Kv3SY_1797291498
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 07:21:52PM +0800, Icenowy Zheng wrote:
> [snip]
> 
> In fact I think the problem is that PRIME is naturally against the design
> of SWIOTLB: The former is for zero-copy buffer sharing, but the latter is
> creating a staging buffer and explicitly handle the copy from/to it. Even
> if the SWIOTLB is big enough, the data will just not reach the other device
> because they stay at SWIOTLB bounce buffer.
> 

My understanding of the subsystems at play is a little shallow, but I
think that makes sense. Are you saying that a successful bounce would
still cause issues because the bounce buffer wouldn't be synced with the
original buffer?

> DRM PRIME should have some facility to ban SWIOTLB usage to prevent such
> kind of error.
> 
> BTW my previous case is more weird: I have etnaviv importing imagination's
> GEM buffers for compositing then with the 2D accelerator (because 2D
> performance of PowerVR Rogue is not good even with closed source drivers).
> 
> In your specific case, I think the memory is allocated by imx-lcdif, which
> has a 36-bit DMA mask -- do you have >3GiB DDR memory?
> 

Yeah, the board has 4 GiB memory. Some logs I have on hand from U-Boot:

    => bdinfo
    [...]
    DRAM bank   = 0x0000000000000000
    -> start    = 0x0000000040000000
    -> size     = 0x00000000c0000000
    DRAM bank   = 0x0000000000000001
    -> start    = 0x0000000100000000
    -> size     = 0x0000000040000000

It sounds like you've already guessed that the upper bank is the root of
the problem :)

I had some difficulties tracing the exact sequence, but I believe what
happens in my specific case is that Mesa allocates the buffer through
imx-lcdif's DRM_IOCTL_MODE_CREATE_DUMB ioctl, then later passes the GEM
FD to etnaviv. Because imx-lcdif has 36-bit DMA/coherent masks, etnaviv
works fine when it's configured with a 40-bit DMA mask, but if
of_dma_configure() overwrites the mask to 32 bits, DMA transfers start
to bounce.

Thanks,
Jared
