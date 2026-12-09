Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F15606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 14:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKeRf+wv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 222481122D5;
	Wed,  9 Dec 2026 14:31:00 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB3791122D5
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 14:30:53 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bc0b273d2dso7044435e9.3
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 06:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796826652; x=1797431452; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=KEwNJE4HDrqa0utbGQB+u7KKX+esIebk9HY9tMdkrus=;
 b=TKeRf+wv+p8HkzwXgndQs1/2Fby5He+VWRz2eUawuCFDnqEmIEDbBD0saYbR2lgUQ5
 Atnjde2HTxZatCp3YeV94YvscTMkkshGquNq0tjn+xHPIvyxIeaulpG+Gq/nckVXcv/o
 UfHLQyRvDFNsKUD/PwLdfqg17yO7LvRaGoLWdoB5LmsLg3yyOEgK/PCgOEzS5sRfYiCG
 y9qHxi3OfG4FbKH++nau+pNeCbJHpCvhgSH9azKKMneEwWVJHClkNb033WKB0xIyBxUE
 NfWIeM6jduDQ7wFzt+j+IbBrCwUu5Xr592Rc1fYXMjGdEwp8QV5cr+LUvDLMjTu/JmL1
 mjTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796826652; x=1797431452;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=KEwNJE4HDrqa0utbGQB+u7KKX+esIebk9HY9tMdkrus=;
 b=rSF11NdAqivDW8WWQCxmZBlX5zHZPDDSJUlHRvAoHKtrXtxLLz65E020R9bTmhsMu0
 /wClOK51pc6Ra1l33HeQiFYjTIb+3n+jpvT2WjQlMf26zacrXjLVQJ+6LdJk9GsSyjq0
 yoqlrW96nVACG1PsH7wMIXh+NS5pHrGjdaKeDhPtSwBOAnC/tPZ4sJ9iPLvD89OO2KIa
 HeGq6a5s+lHzm2HIqsz3pl8Xms3ryYG6FIJTdrPAjvbAZeSv3MFgQ1XjJ8M1Ab+OMu+b
 mvIBf3zq82m0kJogWIamny+oMOIc0Ai0E8fmOUq9hViKw3Oob+0aKz+KIK6qa7hzKR1a
 EnBQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGeQmlTImg0dJuiCBrw+fpsMJfEvBaJhHkPACREI4IzkSM3er0rI7uswgZcAyDlpcjFH2LJEVCmmrA=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/1Rs46HwDGpSf9w3p+kMAGGem9oSTX7KqRj5urwfZgoOjf0QmJ
 nsFppQQhVxGhAwiLxcVkperBpKZUkDwtsHO6YNhgwoAieQYSXlv2sJ2Y
X-Gm-Gg: AZFdTZco82LMIHNgKYiKfJwi+Rd9DC3kF5MZXdkqQRn6r7PkvhxZR+zObS0+7Vecns9
 D4ajnSlmOXhF3huWA66ZSeJAiuAT6soDeeo7qo1pNDRFoI845KFv/5BdTA9tns04ViDjKwjlUWG
 X0YqKIhsSTAGaXvbXTiXLcCKCdpayxms6lUtOuSRFSCiNTrt1k1fqkKZhIUsgwbDE4lubqzltn1
 RTnSQ9F98dXF5BDCvf6oXTnt857GZDX/zzz7VsRp1wdFRyndDlSQQD4uiXnORBvkTI4aFQ73hVW
 kr5V04FGo5GayPbE7kvNHeQ44YrhT1eR6QQ/Ah2Gda5Jxchm684wP3qaOAT3diaEdGeF0fPFqIG
 bRfZMdQ9vZ/QZSPvddPvH5kaCI2eHlysyL+7JBJbzipUZY8I9aQk/XwrVDCOwIsbNGtcDSqckmy
 eRoEO9oSbhnMrnwKNGjoC7d3b0s6PapoT5+T+XvMgrtDTzXpUErZlHcHKvhgcOYKsodCfKABlqt
 CGKkpGFYgthbuJaamUZOoygRzuRp//m+K2rJ7bbe2ra9hhl5BmYY/cRjxhWU/OlegYrXqxIRHLz
 6888Vnq+t2LIUEKth4PBVJE0Knw13+8=
X-Received: by 2002:a05:600c:678b:b0:4bb:6f41:399f with SMTP id
 5b1f17b1804b1-4bc0ed52b31mr58273715e9.24.1796826651961; 
 Wed, 09 Dec 2026 06:30:51 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0ed116e1sm41699545e9.1.2026.12.09.06.30.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 06:30:51 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: sashiko-reviews@lists.linux.dev,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/vkms: init vblank after modeset
Date: Wed,  9 Dec 2026 15:30:45 +0100
Message-ID: <axll4-4dobqhO52H@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <075c22a1-a794-480f-9bbd-7c7e24b939cb@suse.de>
References: <20261209090712.478143-1-oaroraetimis@gmail.com>
 <sashiko-outbox-258397@kernel.org>
 <075c22a1-a794-480f-9bbd-7c7e24b939cb@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,
> > Thank you for your contribution! Sashiko AI review found 3 potential
> > issues to consider:
> > - [High] drm/vkms: vkms_modeset_init() before drm_vblank_init() skips
> >    vblank reset
> 
> This can be fixed by moving drm_mode_config_reset() from [1] to right behind
> drm_vblank_init().  And keeping the _reset() independent from the pipeline
> setup is a good idea in general.
> 
> [1] https://elixir.bootlin.com/linux/v7.3.4/source/drivers/gpu/drm/vkms/vkms_output.c#L118
>
The skipped reset cannot trigger in vkms: drm_dev_register() runs after
drm_vblank_init(), so no userspace can reach DRM_IOCTL_WAIT_VBLANK before
dev->vblank exists; the array is zeroed, and the first
drm_crtc_vblank_on() ends in the same state either way (inmodeset and
refcount both end at 0, offdelay 5000 ms).

I will do the reset/modeset decoupling as a series instead of in this
patch. It is one of several such couplings across vkms.

Thanks,
Oarora Etimis
 GF: Stefan Gaiser, Jochen Jaser, Abhinav Puri, (HRB 36809, AG Nürnberg)
