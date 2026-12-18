Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB29606A332
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jP/yLGIa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 053C010E7BF;
	Fri, 18 Dec 2026 19:17:00 +0000 (UTC)
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com
 [209.85.222.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD6191139FE
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:16:36 +0000 (UTC)
Received: by mail-qk1-f179.google.com with SMTP id
 af79cd13be357-94bc68130cfso203906985a.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:16:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621396; cv=none;
 d=google.com; s=arc-20260327;
 b=sZftQkR/7LhYgQ8KRsI9+q7gnY0haWjrI+/72otdbRgZTO8D0wPMKL82p5rMz/+uy6
 a1DXtLC8N0BppqIVcjgUORcsZMelVhe/wEpJKm3j5ZyRu1I1F2YIdKV8v2O7fVIsbPVq
 A0UAgmXFyDJp3n53pCd8Zq6SyiqC+u9hn92tDe8xhjYX7kF6wGlIuxgZCGQ0k09e7UDk
 RB16LAiAePxnO4V+jd+aXS8WGcKk/kP3qXC+4G0FcdiDS3PjLGFyEqJm8TLBMKiRDBcf
 2FIkRheAIk8U74IcHL7NVqby1E9bknhpObOyVnpoLnRZIYgoI7KsiGlEEa+IEgWM21Wn
 ke7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=89Znl9/8CMvMiy0f54j+iG3VE0S38eUkKIAsFSjVOgQ=;
 fh=MpCFlbWSfTZnTcqpxvGXtXpX6d3/JIj4lLpp76YoAvY=;
 b=Z4tKj/+gZMMtt8aUOeOUm9/DbeQrW8LDdg7qM00YYVlcgHLNR8h650d8qvpjzmZCNl
 wRG+W82sBLEHxd6xDE5x8pn5qOo0RPZQeBbDdZ20ygOk/y0OBBE2DPWRRNeA+Xr62XYC
 Od8kIujO4FyV0yPSIwQRH2F2mHGoG/jNnuKaKzdEKgV7iYIND75rMjtJIXdSPMp0fWQP
 HgLzV0RE/rdNNRKSCAlrR4a9Dyg8Wrtcpg4OtUlF0vH/S8VKsCwCosu+VGurDFVww7AR
 8K6NE2BUlh9W2jO2Sxc/rwcfyJr+imvzHI1LqKFdTtyNazTgIChqI7PrT8TAqVO3S+e+
 6bdQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621396; x=1798226196;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=89Znl9/8CMvMiy0f54j+iG3VE0S38eUkKIAsFSjVOgQ=;
 b=jP/yLGIaW1yVm9HCe5eSKM9AtBy0zWydhs20gh8BAvadd8WuGEwKKDeoOrmIiW6WmT
 zvuYqrC1xQAdOBV1U4OzCuC+GSpRJy71omKdAwJHRkD9JJKFBoeoCVFkQkxRx3W9P6SU
 IYjbEFae338WHwq83LepsSjvN9txzwdzerubHGBuLEX9J/dyh+w+bq8hIv0XufCIbxHv
 nzKyuVwQ4z27Ij+tSby2wb7IPuUU5Z0kbT2hDtx2vbhj54l8lj5MQJ1iwG1JFIHYrKau
 AXaWUPkTvi0GCAqBu86KG+EJlo6rwlNTztf8MK74jic6rY3snni8u8j9jLWWCF6Mmy5h
 lo1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621396; x=1798226196;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=89Znl9/8CMvMiy0f54j+iG3VE0S38eUkKIAsFSjVOgQ=;
 b=enY2WkN6ikNh2I7UiHghbikSrcmw6jT4yGL8CCMFWX2FeFNJqRV7SBWbFnzrR2Yd5J
 RZGwj+hQTs9IsZLlpsnpU4J9dXuZO3adrQFz5yIXu/x+FEuyFZLNDehSINOxg+hfo9qo
 PUwxuJ8FwDeMvG0ww+d1arXkB2GYukUoPAA4vX2JSHRoo6AoTtu3DVfn8Yh1dIgo3/2F
 9waJq8h2qpFi7VIF7O/LWJ6uvkBcJIJ5F2geu65LNXbCOuXYpq7I4jIRwW3JVDTJACZy
 o+A979OFlK+3mwCtqTWOSzBpnA7mPZ/S7kgaqZVEG6EcYOSsF7MP/r46XEEjgFAmCmuv
 ZlQg==
X-Forwarded-Encrypted: i=1;
 AL+hErE8V3DcFh4jMdK9LFcQH1M/kEG+4VdAqKKWgyZ8XRvQ91tFEJ0jw/XA1Mj6p1YlxkoE+8Juj+rExwU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGAzLCPVoHJkXr9xL5v/L64WziD3VaAKpZhpe0p1YqkLs7DW3sV
 gBSJ+wL0aZgxXKh++hyX2BJkpbTQYN/w5ProMXHVTOSs777T34bGp0OpmTl8BxQ42wUvIMW9ffp
 ORavxCZn8Gvg+AbelbmJU8beYCmH1FhIbHucAIxvx
X-Gm-Gg: AZFdTZcFoLZcs5f52ALNmrIWIULeztRs+7QXqkw1+xkVhpOaKb+FTsXIHmygBFAmzjD
 aVG3+y/MJnqaWbN2AP7JMUN44u6wR7v7/ACU/dq/zEuNMN+QLr1meKZU80MPyXSe19tkObyUkgw
 EJoavZotsFLBYQ6WiaxtPXolUij0fIbE6xQnQaFX4VCpiCGoOMEIA13u0CYmwOJ0vJ4g6YZRh4P
 qqNGz+X+qTqBrzNeeri4f5PjNVY/rsQQIopp58+yzFFSXE4g6xRnFFP2eo070hvar/qtGDmPru6
 pmfHWy8F0Rsh5PVfPVtIG/zQg8ArLxIxA/vw/6DsBCbzsDS3G7IuNc3EqbJOHelJ4BvfV0dzUoJ
 kbO1jod6ROwmDpeOjPsNiNM03U8lul2K4BlUBByiGcRWnqAw6IZRKSNX294J9z4S2UkGqt7EqdV
 cXuaRUWOn42WI=
X-Received: by 2002:a05:620a:a90c:b0:94c:a02e:77c6 with SMTP id
 af79cd13be357-94f11d04dfemr940338985a.32.1797621394789; Fri, 18 Dec 2026
 11:16:34 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:34 -0800
In-Reply-To: <20261218-vkms-all-config-v8-15-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-15-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:16:34 -0800
X-Gm-Features: Aa3M54pXmj8Ol_Y1A48vp9t2dnIjK7LLZ8MG95QWMriJVIWdvbhiz0A6HfgPKZQ
Message-ID: <CAC0gqY6JPYHtDKR_pRS7rq0WWTZ2SguCqEQMkKqBR_i0DiSFSg@mail.gmail.com>
Subject: Re: [PATCH v8 15/42] drm/vkms: Introduce config for plane name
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

On Fri, Dec 18, 2026 at 19:28:04 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +			seq_printf(m, "\tname=%s\n",
> +				   vkms_config_plane_get_name(plane_cfg) ?
> +				   vkms_config_plane_get_name(plane_cfg) : "(null)");
> ...
> +	kfree(plane_cfg->name);
> +	plane_cfg->name = new_name;

vkms_config_show() walks planes under rcu_read_lock() without config->lock,
while vkms_config_plane_set_name() frees the old name immediately with
kfree(). If a plane name changes while debugfs reads it, the reader hits a
use-after-free, and evaluating vkms_config_plane_get_name() twice can also
see non-NULL then NULL. (Under the snapshot design this goes away
completely; with RCU, name needs rcu_replace_pointer()/kfree_rcu and a
single rcu_dereference() load in vkms_config_show().)

Also, could we add a KUnit test covering vkms_config_plane_set_name() and
vkms_config_plane_get_name() (including NULL and replacing an existing
name)?

Nit: `Lenght` typo in vkms_config.h kerneldoc, and calling
vkms_config_plane_set_name(plane_cfg, NULL, 0) in create_plane() on a
zero-initialized struct is redundant.

Thanks,
Mark
