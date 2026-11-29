Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6460D606A31C
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 10:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GrO5QqoI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BFC2D10E614;
	Sun, 29 Nov 2026 10:03:11 +0000 (UTC)
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com
 [209.85.222.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 107FF10E4BF
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 10:03:03 +0000 (UTC)
Received: by mail-qk1-f178.google.com with SMTP id
 af79cd13be357-93f3c616c84so738435585a.1
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 02:03:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795946582; cv=none;
 d=google.com; s=arc-20260327;
 b=V8N1fX/M0J/YGJJl3MoJtZgndRHe2PXVZuWdZceip/A7TcxAy78g1yFpjMWaGUf90N
 D4rckOil+dFU26AgWcU/IGIVFxjyb5j2QXVqSAX6x12IgWYzclVh2OxRnr1O6BUhLKkX
 UOxWhwoqBD6zFzCMzkT99LV7Ix1yzFlUc1Lil/9n3qFQRTF0os35GXJh2kzrw5hTqJ6m
 tgGxy2ad9Dof2yJ2plifA/oUaLYNQ5H3V33LPR7R0MVjHMyyeBUVDQDtSt4PMi0SCDRw
 fOkuczsUhWEnSYMf/Sdgi1vKCS2IgQiKUziZI7CdWA6ZHyC1x+10o9e0Wgda0zD6lTZK
 5sPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
 fh=5vlKZx6winiaPPjIqxFUwux9witeZidnPL/8A40/msU=;
 b=Gu+yExkmFhnQEDGMvE61uivK3bCmi6EviN+xkuF+E2zwyeVf6Azz74wgF/lefdnWXy
 KtlEO9OZjceeFKm4tYrmcTTVKWzF4U2/JJ3Dj2uq59mVf+qJqslcwaE+MPGX3YxWsSvi
 mV82XNXdeD53xalD7mKNixccWOxpN3rgV597EkJccw+pwekjkFxepxSnf76rW9WNeWgg
 /v8IqWzq9ogZHwidwU2urVdPUPCMwpYJSXY7dHAfth2VespZkz+0d5ATzLkeWNHxRfdJ
 iA+WzxfXhRPx3PPMXlTxVsHpDa7Dvx+1n0jLSbQucfr978SX6zBiT6vLj0tzmOK7Y0bk
 YaLw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795946582;
 x=1796551382; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
 b=GrO5QqoIq5MW9wJsuCEMFmviW+BqRkmsLhnUyM12nwC2CaN/qh2xncqXEW6HH5S4Wf
 2fHZaxrZ+CxF86l9MM1iGJS/h7WZp870suugFGe4DCisKKaQK/0Ly34R4fbZ38bapcA+
 cxo7cLKY8wK6SCC/WiYQ04kTfZS1N/xJRMcp0Lob2V6JlasO29EL21yvt70N+oGgufzv
 ZGZDA/73MPFLufSE+CjXK38lUwp7AaAF/FfLDocd/YDz2Y/8ZpbR0+OpJ5eeiLUqp1JH
 TTuWtr3uAs2OjvqPOQjZKw/athmtjtM6Q8zmTiCtn20ty7fZRBFSiJlAXeL2VEwaoBir
 BISQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795946582; x=1796551382;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
 b=ZArI82x60Op625S4XMx7v5jecyjRTqbBjXmcoMM+LdX9yp/KmAskQdSLIhc/QbXAuP
 3sGxr0GDmdDcG46BT6Ix9TrlMp/Oih3bA4v/a99JpOvrCaTiIKwslcjNophYdvF7BFF8
 ifPwsnvvROMgjSoRGGf1lsVWOrMhhUI3nU5PxKqjFxwMVB86mAxOteuQRgXleoj7krkJ
 3aytE8IaY40zJySwfGwUZZwNRDe7EXd/qOg6JGn4P0B3KoL1ZcPX/x17c3+jrkC8RXFo
 Z3eEaOk2o9JXCSUZsc8KeCwnLT3Wy1bLyODsq9hqF0ywBlKLRbF/9+uVqaJF4+pSgJyP
 TxYg==
X-Forwarded-Encrypted: i=1;
 AL+hErG7QXLQDRJAJYzSl8yniSMHdAeKggeklPh3cluHtv8Hdv8ajdT7ArkphcHATkdfkEJxZNknjB/m5hA=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+sE+foDZ4ltEP/B8eixIlND0Niw+FG3eFZH6f+x4B4Kk/cx/fM
 Gehjju0gdXggExuvll/dEHLdDd46QMRiuOhMynLVcnQP03GevIMuF5xH8hkGDR5GZ+bleVJUrsa
 TUaBfGyo+GWLOUD5whyC2r9y2JuSQ+Cb/cOWS4IDs4w==
X-Gm-Gg: AZFdTZelwe5Bhj/9vcQnYnv0up34cL16q/FqX4Z3eqHZl7Pubu1zfDzC6AllVYojG4h
 /CxOp5J28fivFgJ7+WLDzI+y3tDLFFijD1KFWbkESPpW7BzZ5lrfznPpRD4YAtSxWplWZ1AJApz
 9TiHZYStdefADDn3DuVlECO5E44pcGo87AzMlgquGVkFHfk/hT9Itw3U2oMvYODr/Wh1+tHKZni
 XvjYFlmUFG2oa3v3RPQJYGceLUHyvQoCtFTC7hW3fisYR5SgoyrXdf6bUY8zz13khVEDZFSJAMj
 fhfggHkI+fAQjii8KEp1Sc6yX9baiYIzuw5IYwJOLtvuAEIiMt48l/AzE4FH6XUfxFCg0PeMN6l
 hTOzgjNhVtqmVRwvnGN37TWUsXsIGRLxrNNEpbitmdp34drUG5FcBFzhSKxBhCllPjg9c5xW0QC
 6NjE2m435Cbc/KuLk9vaUlPT6265EMJi2P7ggXKAUA
X-Received: by 2002:a05:620a:8387:b0:947:8f04:1c1b with SMTP id
 af79cd13be357-949ba7e4216mr4863537485a.3.1795946582229; Sun, 29 Nov 2026
 02:03:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261023-thames-v3-0-3ab40aa17157@tomeuvizoso.net>
 <20261023-thames-v3-7-3ab40aa17157@tomeuvizoso.net>
 <93a8d4f5-fcbb-4fb1-a601-9503c215dfa6@amd.com>
In-Reply-To: <93a8d4f5-fcbb-4fb1-a601-9503c215dfa6@amd.com>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 11:02:51 +0100
X-Gm-Features: Aa3M54prkYx1d2s0G0ortxXu9zHoF1bc_-aVPDtAWe7JsSStISzOXNWU4ZYeCkk
Message-ID: <CAPsqS2TuMqariZXAHj8tCX7MYjcLEif7J0zQXVZLiYvK7uX3cQ@mail.gmail.com>
Subject: Re: [PATCH v3 07/16] accel/thames: Add IOCTLs for BO creation and
 mapping
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Tomeu Vizoso <tomeu.vizoso@gmail.com>, Nishanth Menon <nm@ti.com>,
 "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>,
 Andrei Aldea <a-aldea@ti.com>, 
 Chirag Shilwant <c-shilwant@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
 Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Sumit Semwal <sumit.semwal@linaro.org>, Robert Nelson <robertcnelson@gmail.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>,
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Suman Anna <s-anna@ti.com>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Oct 26, 2026 at 11:07=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 10/23/26 08:39, Tomeu Vizoso wrote:
> > Creation returns a handle and maps nothing. The client maps a buffer
> > with DRM_IOCTL_THAMES_BO_BIND at a DSP address of its choice, as a
> > Vulkan driver would; the kernel enters the mapping in the page table
> > of every core, because we cannot know upfront which core will run a
> > given job.
> >
> > We use the SHMEM helpers for non-contiguous memory. Contiguous memory
> > comes from the driver's own allocator, which aligns a buffer of 2 MiB o=
r
> > more to 2 MiB so it can be mapped as blocks; only the GEM DMA object
> > and its mmap and vmap helpers are used for it.
>
> How exactly do you do that? IIRC the SHMEM helpers can only do 2MiB alloc=
ations on a best effort basis.

Only contiguous memory was aligned in v3, and that doesn't use the
SHMEM helpers. But I have remeasured the performance impact of
alignment and have decided that any gains are not worth it, so I
dropped the custom allocator and I'm using the GEM DMA helpers in the
soon to be posted v4.

> In other words you don't get a guarantee that this always works and when =
memory is fragmented the 4k fallback must work as well.

Yep, thanks, now that I have dropped the 2MiB alignment and am using
the helpers, we allocate contiguous memory if at all available and
error out if we run out of it.

Regards,

Tomeu
