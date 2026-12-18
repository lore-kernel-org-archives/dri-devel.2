Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F95D606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PELKkBA5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A4A2310E7E2;
	Fri, 18 Dec 2026 19:17:35 +0000 (UTC)
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com
 [209.85.160.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 95A6B10E7A7
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:17:06 +0000 (UTC)
Received: by mail-qt1-f171.google.com with SMTP id
 d75a77b69052e-5601f4d41eeso11848811cf.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:17:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621425; cv=none;
 d=google.com; s=arc-20260327;
 b=gbLaXzDtvsLZuMmDv5qypjWOcaNdKTJQkg9R2H6SvEum9AJsUnMh3F46JDDB1/Bqsd
 hTTeC159ucdfo7UxSf85DqaQVZ1eGHW56ws0+xDpGdtGR3W3RTrq9+SG59YURe75MCpf
 naYS7DPvNefMMCo163flpWaDGhdQ4x3yiYOG+/FHxsma0hg2R1V0gTbouhxDEWcDi87y
 oI53kw9fdSRM4fx/xXILib4HHW2yS3xX2ZFDf8naBaAu8ucqAChf15BZyl4J0d+ufUX2
 zy/Sj1Qo1GOvdaLzYrhYC3KrKwjyRX51NEhFUBIXdkaHdOEmWs68CzLiqCWNgAx5dj3H
 qYWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=IH6idzjec8LTFQhO8eEIkSbaQIh0a5UpJLKfbCqhgBg=;
 fh=8awjLt6ZEgQhun1TiMgRTNfJLWY8C2XC8vI5Yu2/Xpw=;
 b=OJqmVOhwBEHyh0EXtrYt1B0++c+jwR1RpHNkE/TFpIyiXyVK2ff+geKOwB8LkzNi4T
 5Bi4P8POjYnwGLavrnlEbIQX23cOJffhErFbpDCB2lumDF1hIvUpvqowXEsXymleX5jT
 3uUX1PbBDw+9jLzEQ7EZ1jY3aDnnYRU4rFN5Qv3vw9hfSJqyISFGtTbvFElCEm1ovZhj
 Nv6mYMrdnJvL4FMzwOfpZe1maShJrGgO0sayME+yGpDvZSn5VIxbw5ATkVj2rHhePRTj
 1ttacb9scpz/ek9acxIcMJB54qiOv+9675qa2vi38tz34WrtBFDiTq/bSoniRb2y+x1A
 H7ww==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621425; x=1798226225;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=IH6idzjec8LTFQhO8eEIkSbaQIh0a5UpJLKfbCqhgBg=;
 b=PELKkBA5zf7oTlhoUmBBmWE1X2Zvz8ULVHoBR1eqNGDi5i99WGyerrSv1h5L0xw33B
 FJiqxf008+g8oEZeq6B+OvA20WtDH5RRCQkeFKrC1JnWASMoT7XgA4uynMQiG5rQES1T
 /WoL+kWgeB+YekrrLgE/0R+S+bwG06zSvMGa7XAtCn/X+ag8VrEgfs5kUhDgQxSYOvIz
 9+OuqncG5J7xEWC91DJM8gGwladtoS4QWd4exd7v6hcYcCrD1IXVoKvX1Q2UBu9rHT+v
 3i//I1EExzLILPzF2gJxM0vVws5IBxCFdobUiRZG22NRjV1MKMAiwebTDwYPUYYnACAo
 kZHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621425; x=1798226225;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=IH6idzjec8LTFQhO8eEIkSbaQIh0a5UpJLKfbCqhgBg=;
 b=s1tDCdcPsf5xuPH8LyNTg0vGVWVlw1l8eun+jkCpEtYYmx3EvAiEwiz1h9S2v8VI2H
 jDXjdOXypRvKpTTpqfGTnop/7aSVOqRrje4+Mc/ng/+mvs6SYMLrcVHKYgOp+oIRVYWT
 Neypq68jKJ8sbL7YD7VLxMZJQmpwWl3AWjfkBmuERGzgFdDLz46YiEjz6s+ZV97hvzv8
 qhQdGQY8e2kAqFQpC4oRdO+HSEiBFPbU/go/MKF7agxbwL73cfuD/EJhGfeGkyiLsFft
 Q4bkA3YHGde6NI2cfby7liSRhPhkVeoPWItEm8vpcan/BC6tyvC+vHkyabKPfkd3iMS0
 qPwA==
X-Forwarded-Encrypted: i=1;
 AL+hErGtT04d6MCzzGhFimTaulG1uI6OyYPVx/cAfpvw9X5r3jS52S+AD7NgHkbYP7xV+AKqFQF9dios4rU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFji0uysnwBY+741/Mg76bzQ9UYi35gV0oS+bSeB0Gqy9h/Sp2D
 tbMYEwJ41iusoCTlcaHWy7IafxCgKRTksZqL61ilL7PK7tsU+Qhq9QXsUzMxSoO/391EkdYb9G0
 18uLXIzbndWxtiukVb2KidUpbyjaBSlGs7IUj8L58
X-Gm-Gg: AZFdTZe75Rd40D6VPPTJPay+kj4OKRdKA+Q/xklpN7zMS36Zp7h5acvRrUcAMSSYZaJ
 M4fP07FsNHj7DzB84m5tSvz1d1gkHjZm3lq0vvmr7a3MW6hjanQ2ePcG8lkQWJIcM8/A482e0Jk
 pzoQIYsiv+zgmhtCpp2y4mE9yM9d5ox9K0P5CD55+VInPRpp14JesAItcpMv69rgRgRUuXHmo+K
 Wkrylr2MHcN2pQ+JMb6N5hX5Ai3EYpd2pTLU1E8PhHZfbLzua2C2sw5/iet//4oaNeHeezepIrG
 +6/G24nIsY4eNsrZuWUPb0RfBsMSN92sOPxFIFudYPdSkusZ9AMWksTQa1MAqxC2x+MlhxJ7bfv
 PYI6hihh01sr6j1nydXTj483XJUBmrXIFvWtq2RSsdPQRucwJ9dVn28GLGFlNdXbqOH2pqT+1eT
 YKzJu9+Ln6bw==
X-Received: by 2002:a05:622a:e4c1:10b0:55f:117d:9988 with SMTP id
 d75a77b69052e-5606691dfedmr12729721cf.16.1797621424981; Fri, 18 Dec 2026
 11:17:04 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:04 -0800
In-Reply-To: <20261218-vkms-all-config-v8-19-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-19-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:17:04 -0800
X-Gm-Features: Aa3M54pD6vcOicJbo3SJ7qOtF7piBEhtFBuWOJFOo4-q9diBOdyyStSZHqBk2JU
Message-ID: <CAC0gqY5vF5vCBtGDaNnaa-QWGtNhK-on+-X_mpVz91WPOfq6uQ@mail.gmail.com>
Subject: Re: [PATCH v8 19/42] drm/vkms: Introduce config for plane color
 encoding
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

On Fri, Dec 18, 2026 at 19:28:08 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +static __nocfi void show_bitfield(struct seq_file *m, uint32_t value, const char *callback(unsigned int))
> ...
> +			show_bitfield(m, vkms_config_plane_get_supported_color_encodings(plane_cfg),
> +				      drm_get_color_encoding_name);

Passing `const char *(enum drm_color_encoding)` as
`const char *(*)(unsigned int)` fails Clang builds with
`-Werror=incompatible-function-pointer-types-strict` and relies on
`__nocfi` to bypass kCFI (`CONFIG_CFI_CLANG`), which Android GKI kernels
enable. Turning `show_bitfield` into a small macro (or 1-line typed
wrappers) removes both `__nocfi` and the indirect call cleanly.

Two other things in this patch:
- vkms_config_valid_plane_color_encoding() does not reject unknown upper
  bits or check `default_color_encoding < DRM_COLOR_ENCODING_MAX` before
  `BIT(...)` (potential shift UB, and vkms_config_show() passes an
  unchecked default to drm_get_color_encoding_name() when supported == 0).
- vkms_plane_init() still ignores the return value of
  drm_plane_create_color_properties().

Thanks,
Mark
