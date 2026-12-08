Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26085606A334
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jzI1oe9t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BD3B10E538;
	Tue,  8 Dec 2026 17:45:09 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1475610E538
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 17:45:03 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so71798f8f.3
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 09:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796751901; x=1797356701;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=MzO4joZBNVrfePju3qBgJOaASGbrGjQKerXmcyL57qU=;
 b=jzI1oe9tQbJau1fCtYjkSUMaJIzRQ4FCbul8o2zqvCUCkBfkVGt7OiZ3c46PkNjxQ0
 Xd7xrHeB2G4wh3unY6L9amA0z6Lq6ZVvBtF9LeP+hG0JXLKNTYmE96gCLzUfT4RL/QAs
 RBmsxocz7IVF00gCgvUFJUxl8nqaYOvzindR2iQxGmWrh4xDfiaxSMVekpysjg5nkeAY
 rdxqW2PbVOYGTg7GeCiofwIrniHypq+cDyBbjQ8Gwl2+n4Hb0KC9uelNNpSkahw7db52
 cnw9y0BPtyqnpQ2bwWIFGGFuaIhU6fYaXZyZ2i7VPEcBea+lVVEDLjIKaNOKhehNkFTD
 WSmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796751901; x=1797356701;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MzO4joZBNVrfePju3qBgJOaASGbrGjQKerXmcyL57qU=;
 b=vNOMYM279kd5Xi1gJXB4GlLHpvxD5WhqJ1fqj9c04thvaa4wE1c3yrE+4TI5q2J15W
 xcjUBsW3KANu4VIA9Wp3bqPC9QelHLAJxp+0t6IIWkk4IchRArCwsp8viQbU9r+shGwA
 irMIzSyoAP7zIL9He39uJ305UhGwxxj33Rg6eo5e5uhCdtbauHGdEyejzP8NARWPRKbG
 T/48BCWuDfJKZZ4kYr0oToQSQgjv/ghMzjcFw7L23JnCuAfH5kBCuiz8UeMlzsROTEmq
 HBowBaqE+UCjH2n5/TkVko5JObWJkTsnxQMvl0xkX4KOODWcL8Iz4XfB46OfAyfT72Xj
 0Sug==
X-Gm-Message-State: AB4q+uE0Gb+0f05GwUrAF62suCHoqb9ITmXN+uKZXUsHqetvvQwSRC4M
 TyyKESG1TmgTMgchu5pK/AYoTYE+JctRD2shlWIqodssk82jqVN1vl4V+I9NcCyHGrw=
X-Gm-Gg: AZFdTZfZPTBHR94VsTRsTGfsCFu83HwSuS5AN/wRj1OI0ux7W9rZxWWx3z5XqkP+8ms
 zDcJKqBzY/Emyqt5MjRV9pORivtBX0umuPrqWyuS2E1EXWLkANA/nxuYpkjAGzImGpJiebTx4Ga
 HQdBmtb913F0+sbBYm6kwsuZE+Hg/f5E9xvmolX1rQrlm1FTKheRz4eXLUbKHwJDV+2RS+qXo8e
 aFKdStJ4SaiAY+ADt6oybctE/IVYyqPTqrF5QdHA+Y1Qvd+0S14nmFB0o4TPK21U42M8BJC+/uj
 86m2fJx0K700yNseOhdMY1XxLSFs1KKSH9aAjw45aIPH40EFWNpLVgOliK4HtpZXAnK659fRLwQ
 bXk9mct5O3dptRYZ2Hpm/MPQdk9ACB2C5IIIhMDvKevkIGYrtXg1v2I5ewX1FqHHAYf11kIb70C
 Iq8jerDaxs78O5/r+upG4B46JDobU1PG+GmJ0OtUcearhSr9yrIbtu5LHXPoIm8W2P2v95VW3+m
 5e2xfJDXjkGos5I2DrmjgXn/lZVAskb24dPsgHnyiruTIyJLZs0Ve9zgCDYVT5e3tuVi0tXalP9
 a6kpiHoDP+07ghRJJ3PEYc11+D4lZiwqk2ZkU7U87ra9LbjAA2L94cp9xgT+XLZbv0hnJbaU1cJ
 d1YDHVA==
X-Received: by 2002:a05:6000:2304:b0:4a7:518f:bebc with SMTP id
 ffacd0b85a97d-4e04940b60cmr137705f8f.25.1796751901428; 
 Tue, 08 Dec 2026 09:45:01 -0800 (PST)
Received: from ?IPV6:2a01:e0a:e50:3860::642d:5bda?
 ([2a01:e0a:e50:3860::642d:5bda]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e023ca73ffsm506549f8f.7.2026.12.08.09.45.00
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 09:45:01 -0800 (PST)
Message-ID: <c048b835-83d5-44db-be18-16910caf7c1c@baylibre.com>
Date: Tue, 8 Dec 2026 18:45:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 01/11] drm/meson: honor framebuffer offsets for the
 primary plane
To: Neil Armstrong <neil.armstrong@linaro.org>, sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
 <20261207-meson-g12a-osd2-v5-1-b51b88720aa7@baylibre.com>
 <sashiko-outbox-254617@kernel.org>
 <f316cd1b-8968-4a92-ae7f-0c7880d8b4ff@linaro.org>
Content-Language: fr
From: Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <f316cd1b-8968-4a92-ae7f-0c7880d8b4ff@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le 08/12/2026 à 17:28, neil.armstrong@linaro.org a écrit :
> On 12/7/26 18:32, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Low] drm/meson: undocumented core drm_gem_fb_prepare() API bundled in
>>    driver fix
>> -- 
>>
>> commit d0c351326ae12c7b8da333d5bb09b1cc23ae438d
>> Author: Guillaume La Roque <glaroque@baylibre.com>
>>
>> drm/meson: honor framebuffer offsets for the primary plane
>>
>> This commit adds framebuffer offset handling and alignment checks for 
>> the
>> Meson primary plane, validates AFBC buffer bounds before registering the
>> framebuffer, and programs the superblock-aligned height on G12A.
>>
>>> diff --git a/drivers/gpu/drm/drm_gem_framebuffer_helper.c 
>>> b/drivers/gpu/drm/drm_gem_framebuffer_helper.c
>>> index 88808e972cc15..4468de3a94604 100644
>>> --- a/drivers/gpu/drm/drm_gem_framebuffer_helper.c
>>> +++ b/drivers/gpu/drm/drm_gem_framebuffer_helper.c
>>
>> [ ... ]
>>
>>> -int drm_gem_fb_init_with_funcs(struct drm_device *dev,
>>> -                   struct drm_framebuffer *fb,
>>> -                   struct drm_file *file,
>>> -                   const struct drm_format_info *info,
>>> -                   const struct drm_mode_fb_cmd2 *mode_cmd,
>>> -                   const struct drm_framebuffer_funcs *funcs)
>>> +int drm_gem_fb_prepare(struct drm_device *dev, struct 
>>> drm_framebuffer *fb,
>>> +               struct drm_file *file, const struct drm_format_info 
>>> *info,
>>> +               const struct drm_mode_fb_cmd2 *mode_cmd)
>>
>> [ ... ]
>>
>>> +EXPORT_SYMBOL_GPL(drm_gem_fb_prepare);
>>
>> [Severity: Low]
>> Should the DRM core helper changes be split into a separate prerequisite
>> commit?
>>
>> This patch is titled as a drm/meson fix with Fixes: bbbe775ec5b5 
>> ("drm: Add
>> support for Amlogic Meson Graphic Controller"), yet it exports the new
>> drm_gem_fb_prepare() helper and changes drm_gem_fb_afbc_init() 
>> preconditions
>> without mentioning either in the changelog.
>>
>> Bundling a new exported DRM core API into a driver fix reduces core 
>> review
>> visibility and complicates stable backports.
>>
>> Also, meson_fb_create() checks afbc->offset + afbc->afbc_size locally 
>> rather
>> than handling afbc_fb->offset in drm_gem_fb_afbc_init().  A prerequisite
>> drm/gem-fb-helper commit could add drm_gem_fb_prepare() and that 
>> offset check,
>> keeping the drm/meson fix self-contained.
>>
>
> Send a followup patchset introducing a common helper.

i already work on a new patchset to fix last sashiko review

Guillaume

>
> Neil


