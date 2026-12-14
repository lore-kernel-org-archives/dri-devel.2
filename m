Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DCA606A32F
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UWPCzqF2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E223010E11B;
	Mon, 14 Dec 2026 10:07:35 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6249F10F445
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 10:07:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797242848;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=qfkuBKZiH8I1ZieAyFjBxY3+nkkMIxao++bAs/JtIfg=;
 b=UWPCzqF2UShJiAC199RA+EdU9hAiNgiH8ZfPAU34dIjUKaMBPRmuPrDKG8YL/vlZBm6urR
 ex/Aw8GQHD9Pw/xyIB2s0A4E9qgCHnMvwL1x/W7upm2U57k1jM3ktDCRxsqp3DSax4tIMj
 tj9bigLqJSMhyfnQ/bUZIu7de+dc/7U=
X-MC-Rep: binary re single
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-636-XkSH8CTyPBeZ_ekByNmObQ-1; Mon, 14 Dec 2026 10:07:26 +0000
X-MC-Unique: XkSH8CTyPBeZ_ekByNmObQ-1
X-Mimecast-MFC-AGG-ID: XkSH8CTyPBeZ_ekByNmObQ_1797242845
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4bc0743d26bso28032985e9.3
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 02:07:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797242845; x=1797847645;
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=qfkuBKZiH8I1ZieAyFjBxY3+nkkMIxao++bAs/JtIfg=;
 b=IfOK0/VSask3eI12ykcEdVyzMExM1VgqLpS9H7K3XW9wa+6nQ+k8xoxtbn+A56Xoq4
 cSvkk+TquIBbv7qaqnnQ+sf4tqMZpS4AFPNFihWwbcOh6kjTr6/A1l3Wq/Uq6M2uuvVt
 mZnpAV/Of1K5tP8iJAmYNqDhbhDfYRaaSzf5N3BZxJH7OMGEhkq+DiFwpOtsGKxP6Qxr
 vLAZjXz2WaRYRqpZBK5HW+5mMA0kx7eQcqM9hP7jtIkmsNXCmhB4jVSnr9b5C5L/er3Z
 3CMcFBMsbAjq1Bd1AzlOVjFP5V1vKqzSNFicQyz2UL4+qoCzrBex/YwsifXmLgnp6ay8
 Qf+A==
X-Forwarded-Encrypted: i=1;
 AL+hErEAnDXOem0wEjAJc4WnrHUSARPqVW6eqGRwWmAoChBKrPvpaNkPbWT1jvBmQf7WNLp+qpLlPFQARBY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/OIrWGF2wmv76V42knxBHeTAklAHkkbGzi7YaFVFz+mhwaHCeq
 bET5BfezYEkESZFeEmnCOm2fgDfkNsq853apb3xCYMeNuW9xdmqbTau5XIU/hc+7wYxX2fzarjx
 i2HGggvyIwyu4sK/0NgsK+39vSJiZ3APIO+KAGTsynoLSs15UffTSvs2Ctgy6UTpFBf8sEQ==
X-Gm-Gg: AZFdTZcRlyOiJWh027u7r31jDEi+huzK9ikXRU9svI01adKRM+o8CPf46BTN+dyNELv
 eGoAZ4Z7Zt/QDjE9ACuavw8yElfAAB7X1cQlzFxVFYPuAnXvMXZZmwzzYREkU9hj//CORBqdR4A
 0O81vSrbYQ9SBmM30fjWY4R5sEZ6LBEg2F/Nk6YKmoy28XE1eViNrdXM6In0cYDFQVRg7puAYSy
 JwHvRj9WAa3UfsffmXR1WYBjHOvC7V0rhmlnQyfqzds/xHbMnLsXuZo82K6JRFWOyrPW5gWMJeL
 Z1zU9t3a4yiXNDzvsgA1sd0iLJX2ztaP6MgwdGHRXb0tF0C264nM95SPz05ySwU8PoBRx8sarYb
 GEFWqeR2rn6627+dGFnF6pytaEp8xIfVKu+8Y7FcdkP7pl35hff6QdhfprUtkW2mEp+ogT6BFU6
 5WKxkO86iBoTgmRD2VzEupmcYvpjYr95AeyfPIaLg=
X-Received: by 2002:a05:600d:118:b0:4bc:3a74:5ccc with SMTP id
 5b1f17b1804b1-4bc3a745e5bmr53722305e9.14.1797242844952; 
 Mon, 14 Dec 2026 02:07:24 -0800 (PST)
X-Received: by 2002:a05:600d:118:b0:4bc:3a74:5ccc with SMTP id
 5b1f17b1804b1-4bc3a745e5bmr53721665e9.14.1797242844300; 
 Mon, 14 Dec 2026 02:07:24 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8681acd0sm33289535e9.14.2026.12.14.02.07.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 02:07:23 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: "Thakkar, Devarsh" <devarsht@ti.com>, Maxime Ripard <mripard@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Thomas Zimmermann
 <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Menon,
 Nishanth" <nm@ti.com>, "Raghavendra, Vignesh" <vigneshr@ti.com>, Tero
 Kristo <kristo@kernel.org>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "devicetree@vger.kernel.org"
 <devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>, LiangCheng Wang
 <zaq14760@gmail.com>, "SAHU, JEEVAN KUMAR" <j-sahu@ti.com>, "Hegde,
 Yogesh" <y-hegde@ti.com>, "Sadik, Shaik Mahammed" <s-sadik@ti.com>,
 "Bajjuri, Praneeth" <praneeth@ti.com>
Subject: Re: [PATCH v3 00/14] Add DRM driver for Solomon SSD16xx e-paper
 display controllers
In-Reply-To: <ff738606-0ca7-44d9-8389-43bafd624b9e@ti.com>
References: <20261019213726.4145532-1-devarsht@ti.com>
 <xlv1o6bweu88.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
 <avMWcdpHuf8CX41p@houat> <ff738606-0ca7-44d9-8389-43bafd624b9e@ti.com>
Date: Mon, 14 Dec 2026 11:07:22 +0100
Message-ID: <xlv15wwwp44l.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: BumYdItYhA2M-L1Vp-MLuVIGabRz39r-wV7x7ymjhsE_1797242845
X-Mimecast-Originator: redhat.com
Content-Type: text/plain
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

"Thakkar, Devarsh" <devarsht@ti.com> writes:

Hello Devarsh,

> Hi Maxime, Javier,
>
> On 11/10/2026 6:35 PM, Maxime Ripard wrote:
>> On Tue, Nov 10, 2026 at 01:39:19PM +0100, Javier Martinez Canillas wrote:
>>> Devarsh Thakkar <devarsht@ti.com> writes:
>>>
>>> Hello Devarsh,
>
> [...]
>
>>>
>>> [...]
>>>
>>>>   drm/solomon: ssd16xx: Expose refresh mode as plane property
>>>>   drm/solomon: ssd16xx: Expose color mode as plane property
>>>>   drm/solomon: ssd16xx: Expose session management as plane properties
>>>
>>> There is a fundmental issue with these 3 patches. They are adding custom
>>> device-specific plane properties, but the KMS/DRM subsystem requires all
>>> KMS properties to be generic and standardized:
>>>
>>> https://docs.kernel.org/gpu/drm-kms.html#requirements
>> 
>> And with an established open-source project using it.
>> 
>
> Thanks for the review, and agreed on the requirements. I will drop
> the three property patches from v4 and use fixed per-panel defaults,
> so v4 adds no new uAPI.
>

Thanks, I think that would be better to get things moving and allow
the rest of the patches to land.

> I would also like your guidance on how to make these properties generic,
> in particular on the open-source user-space requirement.
>
> To my knowledge, no display server or compositor targets e-paper today.
> Users write standalone applications that drive the panel through KMS,
> and ours are being built on LVGL [1], an MIT-licensed embedded GUI
> library. I see that its upstream DRM backend already uses atomic commits
> and sets plane and CRTC properties, so supporting a generic e-paper
> property there should be feasible.
>
>   1. Would support in the upstream LVGL DRM backend be an acceptable
>      open-source user?
>
>   2. Would a generic e-paper refresh mode property, created by a
>      core helper and decoded by the core, be acceptable in principle?
>      I would start with the refresh mode alone.
>
>   3. Would a CRTC property be the right object? A refresh drives
>      the whole panel with one waveform after the planes are composed,
>      so with more than one plane a per-plane mode could conflict
>      within one commit? Though in general i have seen single plane
> epaper panels only.
>
> Some background: I should have mentioned in the commit messages that
> we brought up this topic at this year's Display Next Hackfest too, where
> I presented on e-paper refresh modes and how parts of them could be
> generalized in a common helper.
>
> Similar to drm_crtc_create_scaling_filter_property(), we can create
> a helper the driver passes a default and the modes its panel supports,
>
>         drm_crtc_create_epaper_refresh_property(crtc,
>                         DRM_EPAPER_REFRESH_PARTIAL,  /* default */
>                         BIT(DRM_EPAPER_REFRESH_PARTIAL) |
>                         BIT(DRM_EPAPER_REFRESH_FULL) |
>                         BIT(DRM_EPAPER_REFRESH_FAST));
>
> and the core creates an "epaper_refresh" enum property limited to
> those modes, and decodes it into the CRTC state, as it does for
> the scaling filter property today.
>
> I have since written up an update of those slides in [2]. It goes
> through each v3 property and its use cases, and covers which ones we
> think can be generic and which should stay driver internal at least for
> now. To summarize, for now the generic candidates are as below:
>
>   - refresh mode per update (partial / full / fast); the driver
>     declares the subset its panel supports
>   - refresh mode for the first frame of a new DRM master
>   - clearing the panel when a new master opens, when it closes
>     (including a crash), and on CRTC disable. A bistable panel
>     otherwise keeps the last image.
>
> These depend on the application rather than the panel. For example,
> a boarding-pass kiosk must erase the passenger's details on exit,
> while a conference badge should keep the name shown.
>
> I see similar choices exist outside SSD16xx, so in future if new epaper
> drivers are added they may benefit with these generic properties too.
>
> For e.g., The Waveshare reference drivers have separate full / fast /
> partial update calls [3], and NXP's downstream EPDC driver takes a
> waveform and a partial / full mode with each update [4]. The out-of-tree
> rockchip_ebc driver uses partial updates for each frame and a global
> refresh otherwise, and the PineNote tree adds a private ioctl to request
> one global refresh [5].
>
> Could you please share your opinion on this ?
>
> Once the direction is clear, I will work on the generic properties as
> a separate RFC, so that they do not block the driver.
>

I think that Maxime or the other DRM maintainers can have a more
authoritative answer than me on how to allow the KMS properties
to be accepted.

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
