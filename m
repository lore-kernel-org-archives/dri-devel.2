Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E0D0606A33D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eUhtAL/A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78B64113A26;
	Fri, 18 Dec 2026 19:19:19 +0000 (UTC)
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com
 [209.85.160.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D889113A1D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:19:00 +0000 (UTC)
Received: by mail-qt1-f176.google.com with SMTP id
 d75a77b69052e-53644b28706so26281341cf.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:19:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621539; cv=none;
 d=google.com; s=arc-20260327;
 b=bPCE7tjuunULWvPVfv9tigDynhgX1RjSWH4kPBJd8dvUE16Yfjgjy36HMHu3hYCPe9
 UImTVPIyOONDPtvtI67/eAUjFQE/LD1VJgm2nKcleK7JX0Pf70CAcz/RSV01GHzC0hox
 Ai9PVOQjMG1nxQh5DxMWcqJxMSoGq6cITrTUzJ4uecJucMGdK3jTATmGikvIyg5HfEN6
 itdEQrjD6sAqekziYLxB3VvvuFVDBpQiGIQlx5ixMQt3UOScHBu9OTp8Er8Z/trExCKr
 RmS4eepcjP//ydmb6grmtUHmkHmOYyT8onRlrlvWMOPb/X+yP+KOquJ+FcrdSKgG9Hjn
 AqOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=C2EfSFRIkyIBgTq6MecFLGVCSoQiFhQi0rWhJJhPuJI=;
 fh=Zb1mtsE5nSDmxUYcRoIQhHHucQulj1cJp2fwnUt2dJU=;
 b=SkTCOpy4/pCXSPeJh3tPozZI+lpLwAf6cCk6mzIdHhskOHIF5w1wvpt8D3FTkGR317
 F82gm4ITj6r5OtFAF3IS+IQBAf3QOLJp4lGv2sEI42DKl7YKSlQZY51+ORSNvvlo+1vb
 ufEksBGKODvuFvHi8MUO+vPLkedlcEyaRua/EMvIO+7N3OZwuO4l70CzM61/PApvpPKE
 KC+TQ2Lt8JF135OfPgRY5rBV+UL4y7kx/NdN7V62Tm4hOJlIlxRuAiwonrKYPyFW3gIM
 2ZnV5rPtaGuz9EkzidypI3xR2HdzsFNDy9nhJu1LPIt+LSUPfCN0SnpVnD1YlBBaO4kA
 a4WQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621539; x=1798226339;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=C2EfSFRIkyIBgTq6MecFLGVCSoQiFhQi0rWhJJhPuJI=;
 b=eUhtAL/AOu0iHTb6razhGWI983NQTs7gsIm4Rp659CFqn0jhREycuFJzNWFiScgpMG
 gxTKyKEhnKFpLuJwsB/Qy3JtxwyuEnXTL3mg4HLeFSLSyj+mcGeSSpAQQDZErr9b3S8B
 JJFpy3sLfSCe76wfriKGaL0xP5FDEbCQUCtSLOA9zNjpZv3TcFA/YZBuNqEN9zbsvqXW
 udjAS8dwuwnGjPye/0FatOGtL5DjIV9q1WRM03ed9ptk5N5kWWIex8eQ6XVNCHeI4KP6
 R1Px6pdRVQwP58YzdoKx4tcGl7WQ070A793qjw3D6aALaHiEA4fDzF0WkrtTP3hCf6Mj
 nraA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621539; x=1798226339;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=C2EfSFRIkyIBgTq6MecFLGVCSoQiFhQi0rWhJJhPuJI=;
 b=uegZPn9+DZyBfIzoau269NtBUIQ/WqiAgRkYBufqoz4A0knpKehIt8dKrUhgtirm+s
 ZbDi+ls+5FpVBUHcfDjOoUrX99MbHYTvewIP4utC1lk6JSTcR5Y1ZfO7NjHqvFaluev8
 l/gb/06SWcI27QmLfY9tJCL3XQSW8U9pduXstVPkOkY7YDqJIeHvI3agC0TNiH7Gdyui
 c+hY8qVR39i/jZ9Vzg+7MYaL2EKOJsIH2XXsmDmfwhC7JdacKdTnr6v8AAP6ilOQWZG7
 ueq3twHBZkfZGTb+L5i5esv3TSGopiAeJaTL9xNqHWQ4IfsXX553+dQGBTkZzaSdc1s8
 mfUw==
X-Forwarded-Encrypted: i=1;
 AL+hErEGgNOMj6NJEpYhMNLDY0Dmih596K+NaoxcdmIZdsdCH+A2lmF2kRLTPpF3X9Vc1OElrGmeiUKMbps=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHj+gpZpHwnsWnDMywr1aAaOY9NoJVLGRoa76lPfh6SoxsFc1Xo
 O7ZJrf+Op6ARli9UVFcpEVCv0eNMAtZv+HMw77OY+sJbKCHL5D0whI5b9Xw8CUAsZMXDQDYKgBS
 NjdVBS9UdOlKwWgZCFsJ94Hl5XGGAjUzvGm7RXHM7
X-Gm-Gg: AZFdTZd2HIz98nid84JI072hq4T0xzlC3LrLCRKlP/oto92v11MY0d6yyTFlED7DUyT
 tkZ3V/LU8/aYu+uVneqldfxYhL0QRhbNrtuZl+VnwAB0PR+aXrEpxoyHFVX0qktmJI4TjY5xzDT
 EdofdnPtQED+ejvrSvHjOBSs81KQhiMItCC/qHQD6GGM0TmfLor8Ac05x2HqseVLwgmwI124rFu
 DNCPrrNDoT9kCCAT8PCglnRQa/B1vNZe+XQS0P5QHK1FdROEzbmRGp6EG1QDNTw8noibqK0qc70
 MesYpM2Z8CH88MePta+2nuAwvbfjlVnaC0AwtLhV12sqcOSl2iU4gJI/xumqCMgNRzYuBjk9RTS
 eX+2leN/3wnVS1QA8SbKaj4AS7qTiGkfbB2JjvfbR1xLjcHqJfiMDTacny98yio4VRGvHiiL0wV
 iTKV30WrAKSA==
X-Received: by 2002:a05:622a:5448:b0:560:513b:454e with SMTP id
 d75a77b69052e-560513b48a6mr103046031cf.5.1797621538865; Fri, 18 Dec 2026
 11:18:58 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:58 -0800
In-Reply-To: <20261218-vkms-all-config-v8-42-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-42-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:18:58 -0800
X-Gm-Features: Aa3M54peKigPpTfkHMEe7tb8qsbQKG7uey2T6uZ3R6jgfsGtR3E-8oxkStwRekU
Message-ID: <CAC0gqY7Ds86a6KEbz8zK0k7Bjtn=U_X_RitA-D8cpoOZfznYcQ@mail.gmail.com>
Subject: Re: [PATCH v8 42/42] drm/vkms: Add ConfigFS interface for connector
 parent and port_id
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

On Fri, Dec 18, 2026 at 19:28:31 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Fixes: bc4d0b3bfa75d35d1588cce1378e32ed416a0211 ("drm/vkms: Introduce configfs for dynamic connector creation")

As on patches 02, 12, and 40, please drop this intra-series Fixes tag
after Signed-off-by.

> +	Creating a link that forms a parent cycle (A becoming the
> +	parent of B while B is already the parent of A) is accepted,
> +	but such a cycle is rejected when the device is enabled,
> +	during configuration validation (-EINVAL).

This contradicts `connector_parent_connector_allow_link()` below, which
calls `vkms_config_connector_parent_cycle()` and rejects self-links and
parent cycles immediately with `-EINVAL` (the comment in patch 41's
`vkms_config_destroy_connector()` says the same). Please update the ABI
doc (and patch 41's comment) to reflect the link-time `-EINVAL` check.

One more edge case: `allow_link` and `port_id_store` return `-EBUSY` while
a connector is enabled, whereas ConfigFS `drop_link()` returns `void` and
detaches `parent` on live connectors. After that, the live DRM `PATH`
property still points at the old root ID while `valid_connector_parents()`
allows disabling or removing the parent. Documenting that `drop_link()`
limitation in `configfs-vkms` (or updating/clearing `PATH` on detach) would
keep userspace expectations clear.

Thanks,
Mark
