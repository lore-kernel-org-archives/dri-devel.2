Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E623606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:15:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ak+RvY3e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A57A1138BD;
	Fri, 18 Dec 2026 19:15:36 +0000 (UTC)
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com
 [209.85.160.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1DE4C1138BD
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:15:29 +0000 (UTC)
Received: by mail-qt1-f170.google.com with SMTP id
 d75a77b69052e-560203069c7so28356491cf.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:15:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621328; cv=none;
 d=google.com; s=arc-20260327;
 b=AkW1oZCAJjLhOU9XGLw1VKG6s6z6UAheV1D8nsUl9czPV7gZ2ggLzXoCbC80Ddmkhm
 PLWlQUNe1WB1HRBE+zVV/YmueCN1FfM06Lub3r12QCs6vbC8HRLWQtnTyPNLXnNuxuul
 56/CQndjhVDm3RCzeT2MREFemKhYx7jHl4b5xqx9omqNsgCLc35WkHSkxtWMcpJWixoc
 Ba1ZKKkL4dlMRDDJL5keXEaDM8FyqEAUbyF40QrIlRmh6qqOsD3exotfqj75YLoPYIHn
 WwV+BUokO/4nPdyOy1RnUwlfEz9JN1G+t9TmjzgKQAvF21klayIbrgUnVLrNFzPkIC3D
 vUnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=iRpDkm4nwgC0Pa6qRTGSBT/zsmYqA4RgIgl6q7XGCKU=;
 fh=g4s2srFGRvaJFQ+frRGa9Dg70gv3P65wpzr4kcc2u1k=;
 b=pAPkAkmvYa0XQVZklkoQxunjQ9U7wrprC8st/+ddQQJoVuSQdZK4j67uMN+9I2ywkk
 bCna3677oJdxOEcz58JKtu7qpMmwsL1Amr26axqg+mEVDKuRYbWDUiSqAQFKLT/YyYQ1
 83gto0uPK8h+uykZMKmZmSmeiYMd44Q5wuub2QMZfAT9R0ppm07QKACoU27tLzHimY0m
 K4aj+yDfUpkTFEIxoBXF5yvW28RodCBpvg/sMYqL35CEXilBE0f6raQOXKnxut8czlkz
 ZrnLWlpyGiJ5yqeD1K8TwH5XB6SqtlkPKWWkxnmJ0TW2BP3M0rZpABYDO+6I7apCizr3
 TbeA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621328; x=1798226128;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=iRpDkm4nwgC0Pa6qRTGSBT/zsmYqA4RgIgl6q7XGCKU=;
 b=Ak+RvY3e73C46YSBZF3u9qsZGGnk1wNsxishWy/ziDmveIBbO1MK52SqSeEHT50BW5
 wKoPnmHInlxNZ4xpYttvR2AxuAuLBr2lZ5kJhMgDHHVGkQeOiR8XO2IzoBZ5Cyv0cK0b
 gKEKa8BVKaU0XUelvR0PrqsQ7DxfPJqFhq+4q/uU5kHr//sceH01cSO2ZrY603H5Xr1G
 KbaDhQeLcDAZDJ3qCNLEsxiFTTX8qiiEhCVmXDsujyytB7AQFcAyV/dKjqvoQJ8rgQyv
 j3dNluIYw87Fo2z1xET6+c71Yc1EUubY8h9cLMSBqEfouYzIxnnDKr3TtO3CAM+SNMyT
 XGBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621328; x=1798226128;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=iRpDkm4nwgC0Pa6qRTGSBT/zsmYqA4RgIgl6q7XGCKU=;
 b=E+RmK5AqMePZdDG1MBBKA3y2jcPR1SrKwTb4H6dlRanLzdkO6YzxFVLJ4vlColktvU
 7X9RJjHc7oANVWLl2AN92tH+oTVVV3SxDnI0hy01WoiFmMoaRBny+rhAWdkxJNdeXT/x
 WJR4S4OP3Ol4NvwlARIJ4OBSGHZtYhtwxXty7wvIDFfP1JuUMkTWJ4GBeA42oUSI+pL3
 k0lsejcCBc9O9q0k7nIOA2UgAONg0Xt3pXDfQVqM/u9N6WaVtvRdi5XtXe/+Am6doqyL
 YIhF5HrrneRMgIbGbnfHx02HbQmzojmKRIqpW0cLLfxP0Z9aOOuicWS1fL0y+5ckqL4B
 9gFw==
X-Forwarded-Encrypted: i=1;
 AL+hErGXDeIAkLdq4Oz7jJTGNjC7G1/Df9ezadb4XY51O5CQ4WUASBZFwYURTq+DnP/tuRwI29nYI5w4mAk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHH/EJBh+Pm4erVzhe7NwE2JaOcty7P4l/6r/ewcM4hZfOdkaCe
 XDn0k9w1VklatJf+EOZwgvd7ChpgLEYXc1Tf6NPixgMO2P+5msn0A5V3T08HPtDCLdOTQX2Xh4I
 gxmC7T3EonfwmKbe8cc4pZWq/Tm5x2SyaTdZToor7
X-Gm-Gg: AZFdTZft7xmZOvoLvVM2/AMHOva5gWPJGfz4Px910m8S/+CwzR/cT9yJLiwFA4ojIdq
 TeGCUM/eL1TqlMh4b/PBrS+P3oQIYOUhwrtUbwebB+cH+Eb1Cl6iBOQOQutVdEIOhrK9DEw556w
 aajpkKot+jRh8Z8AgzmPuOLTaj2UPAX+Jl1O9AUGMOsqVhJswN9EZEgFZGBb1ZEl9ECXCAFrz1g
 BUw4tSpyEJQG5SNiSepr8bJ1VpIu2N0UjerhgapnwZCnaGVOcv3GIEJ9cd/stL6e0/ObHmLOSqh
 CefMKWeolvSmedyymZZWinq+mFbNW5P1Y5TZIOpafXHO2BkJKpq4OnC/LzJvOCVEPmx8N2x34Cb
 O3RkYO4ZTqbJINHYT5eGzpkoIDSci0PhmSM9E+wRIpPWSik2JscUCUAbpnWWt+RbgwLhaRCsfAG
 d2Io5SkSZ3Ng==
X-Received: by 2002:a05:622a:558b:b0:55d:3669:e04e with SMTP id
 d75a77b69052e-56050a1204amr115333821cf.22.1797621327162; Fri, 18 Dec 2026
 11:15:27 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:15:26 -0800
In-Reply-To: <20261218-vkms-all-config-v8-4-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-4-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:15:26 -0800
X-Gm-Features: Aa3M54qhOmTg8RmFXqFxAJ4MSDYNNBt4kGuAqWJ5WSZ8_Q0pn__t6LKwwvT74AE
Message-ID: <CAC0gqY5_Ah4YU3V9QjsHVQt8Z9Df7bvKpJewPJmQ_Byd_4xNCQ@mail.gmail.com>
Subject: Re: [PATCH v8 04/42] drm/blend: Get a rotation name from its bitfield
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>,
 =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>,
 Nick Desaulniers <ndesaulniers@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Kory Maincent <kory.maincent@bootlin.com>, 
 sebastian.wick@redhat.com, victoria@system76.com, 
 thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Louis,

On Fri, Dec 18, 2026 at 19:27:53 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +#define DRM_ROTATION_FMT "%s%s%s%s%s%s(0x%08x)"
> ...
> +#define DRM_ROTATION_FMT_ARGS(rot) \
> +	((rot) & DRM_MODE_ROTATE_0)   ? "rotate-0 "   : "", \
> +	((rot) & DRM_MODE_ROTATE_90)  ? "rotate-90 "  : "", \
> +	((rot) & DRM_MODE_ROTATE_180) ? "rotate-180 " : "", \
> +	((rot) & DRM_MODE_ROTATE_270) ? "rotate-270 " : "", \
> +	((rot) & DRM_MODE_REFLECT_X)  ? "reflect-x "  : "", \
> +	((rot) & DRM_MODE_REFLECT_Y)  ? "reflect-y "  : "", \
> +	(rot)

Could we cast the final argument to `(unsigned int)(rot)`? Otherwise
callers passing a u64 (like drm_object_property_get_default_value()) or an
unsigned long will trigger a -Wformat warning against `0x%08x`.

Note checkpatch also flags DRM_ROTATION_FMT_ARGS as a complex macro
needing parentheses, though since it expands to printf arguments here that
is a false positive.

Thanks,
Mark
